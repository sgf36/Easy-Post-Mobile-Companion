#!/usr/bin/env python3
"""Upload an App Bundle to a Google Play track.

Talks to the Play Developer API directly rather than through fastlane or a
third-party action. The whole protocol is four REST calls around an "edit",
and owning them means no supply-chain surface on the one credential that can
publish this app, and no Ruby toolchain in a Flutter repo.

Auth is a service-account JWT exchanged for an access token, the same shape as
the App Store Connect side. The key never leaves the process.

    python3 tool/play_upload.py --aab build/app/outputs/bundle/phoneRelease/app-phone-release.aab

Credentials come from PLAY_SERVICE_ACCOUNT_JSON — the JSON itself or a path to
it — or, on a workstation, from the OS credential store. See PLAY-SETUP.md.

The default track is `internal`, which reaches named testers and nobody else.
Production is refused outright: a release to the public should be a deliberate
act in the Console, not a flag on a script that also does routine test uploads.

    --check   prove the credential works and can see this app
    --share   Internal app sharing: an install link, with no track and no
              review. The only route to a phone before an app's first release
              has finished publishing.
"""
from __future__ import annotations

import argparse
import json
import os
import sys
import time

import jwt
import requests

PACKAGE = "com.spencerfields.easypostmobilecompanion"
PACKAGE_TABLET = "com.spencerfields.easypostfortablets"
BASE = "https://androidpublisher.googleapis.com/androidpublisher/v3"
UPLOAD = "https://androidpublisher.googleapis.com/upload/androidpublisher/v3"
SCOPE = "https://www.googleapis.com/auth/androidpublisher"
TOKEN_URL = "https://oauth2.googleapis.com/token"

# `production` is deliberately absent. See the module docstring.
TRACKS = ("internal", "alpha", "beta")


def default_key_path() -> str:
    """Where the key lives on a workstation.

    Not the Windows credential store, which is where the rest of this
    workspace's secrets live: CredWrite caps a credential blob at 2560 bytes and
    a service-account key is about 2.4 KB of JSON, which is 4.7 KB once Windows
    encodes it as UTF-16. It fails with WinError 1783, "The stub received bad
    data", which does not sound like a length limit and cost a detour once.

    Not Downloads either — that is where it starts, and it should not stay
    somewhere a browser clears out. Not OneDrive, which would sync a private key
    to a server. LOCALAPPDATA is neither.
    """
    base = os.environ.get("LOCALAPPDATA") or os.path.expanduser("~/.config")
    return os.path.join(base, "easypost", "play-ci.json")


def credentials() -> dict:
    """The key, from the environment or from the workstation copy.

    CI sets the environment variable from the repository secret; by hand, the
    file at default_key_path() is found without being named every time.
    """
    raw = os.environ.get("PLAY_SERVICE_ACCOUNT_JSON", "").strip()
    if not raw and os.path.exists(default_key_path()):
        raw = default_key_path()
    if not raw:
        sys.exit("No credential. Set PLAY_SERVICE_ACCOUNT_JSON, or put the key at "
                 f"{default_key_path()} — see PLAY-SETUP.md")
    if not raw.startswith("{"):
        if not os.path.exists(raw):
            sys.exit(f"PLAY_SERVICE_ACCOUNT_JSON points at {raw}, which does not exist")
        raw = open(raw, encoding="utf-8").read()
    try:
        info = json.loads(raw)
    except json.JSONDecodeError as e:
        sys.exit(f"PLAY_SERVICE_ACCOUNT_JSON is not valid JSON: {e}")
    for field in ("client_email", "private_key", "token_uri"):
        if field not in info:
            sys.exit(f"service account JSON has no {field!r} — is this the right file?")
    return info


def access_token(info: dict) -> str:
    """Self-signed JWT exchanged for a bearer token.

    Google caps the assertion at an hour. Unlike App Store Connect it does not
    object to an `iat` of exactly now, but a minute of backdating costs nothing
    and survives a runner whose clock has drifted.
    """
    now = int(time.time())
    assertion = jwt.encode(
        {
            "iss": info["client_email"],
            "scope": SCOPE,
            "aud": info.get("token_uri", TOKEN_URL),
            "iat": now - 60,
            "exp": now + 3540,
        },
        info["private_key"],
        algorithm="RS256",
    )
    r = requests.post(
        info.get("token_uri", TOKEN_URL),
        data={"grant_type": "urn:ietf:params:oauth:grant-type:jwt-bearer",
              "assertion": assertion},
        timeout=60,
    )
    if r.status_code >= 400:
        sys.exit(f"token exchange failed: {r.status_code}\n{r.text[:1000]}")
    return r.json()["access_token"]


class Play:
    def __init__(self, token: str, package: str):
        self.h = {"Authorization": f"Bearer {token}"}
        self.package = package

    def _check(self, r, what):
        if r.status_code >= 400:
            detail = r.text[:1500]
            # The two that actually happen, named rather than left as a code.
            if r.status_code == 401:
                detail += "\n\nThe service account is not authorised. Grant it "\
                          "access to this app in Play Console > Users and permissions."
            if r.status_code == 404:
                detail += f"\n\nNo app {self.package!r} visible to this service "\
                          "account. Either the app has not been created in Play "\
                          "Console, or the account has no permission on it."
            sys.exit(f"{what} failed: {r.status_code}\n{detail}")
        return r.json() if r.content else {}

    def new_edit(self) -> str:
        r = requests.post(f"{BASE}/applications/{self.package}/edits",
                          headers=self.h, timeout=120)
        return self._check(r, "creating an edit")["id"]

    def try_new_edit(self) -> str | None:
        """Like new_edit, but a missing Play app is None rather than a crash.

        The tablet flavour uploads to a package that does not exist until
        Spencer creates the listing in Play Console. CI must stay green in
        that window.
        """
        r = requests.post(f"{BASE}/applications/{self.package}/edits",
                          headers=self.h, timeout=120)
        if r.status_code == 404:
            return None
        return self._check(r, "creating an edit")["id"]

    def upload_bundle(self, edit: str, path: str) -> int:
        size = os.path.getsize(path)
        print(f"  uploading {os.path.basename(path)} ({size // (1024 * 1024)}MB)")
        with open(path, "rb") as fh:
            r = requests.post(
                f"{UPLOAD}/applications/{self.package}/edits/{edit}/bundles",
                headers={**self.h, "Content-Type": "application/octet-stream"},
                params={"uploadType": "media"}, data=fh, timeout=1800,
            )
        return self._check(r, "uploading the bundle")["versionCode"]

    # Play's per-language cap on release notes. Over it, the text is truncated
    # rather than refused, so a note that reads fine locally arrives cut off
    # mid-sentence on the listing with nothing to say it happened.
    NOTES_LIMIT = 500

    def set_track(self, edit: str, track: str, version_code: int, notes: str | None):
        release = {"versionCodes": [str(version_code)], "status": "completed"}
        if notes:
            notes = notes.strip()
            if len(notes) > self.NOTES_LIMIT:
                sys.exit(f"release notes are {len(notes)} characters, over Play's "
                         f"{self.NOTES_LIMIT} limit — shorten them rather than "
                         "letting Play truncate mid-sentence")
            release["releaseNotes"] = [{"language": "en-GB", "text": notes}]
        r = requests.put(
            f"{BASE}/applications/{self.package}/edits/{edit}/tracks/{track}",
            headers={**self.h, "Content-Type": "application/json"},
            data=json.dumps({"track": track, "releases": [release]}), timeout=120,
        )
        return self._check(r, f"assigning to the {track} track")

    def commit(self, edit: str):
        r = requests.post(f"{BASE}/applications/{self.package}/edits/{edit}:commit",
                          headers=self.h, timeout=300)
        return self._check(r, "committing the edit")

    def delete(self, edit: str):
        requests.delete(f"{BASE}/applications/{self.package}/edits/{edit}",
                        headers=self.h, timeout=60)

    def share(self, path: str) -> dict:
        """Upload to Internal app sharing and return the install link.

        A different mechanism to the tracks above, and the one that works
        before an app has ever been published. A track release on a new app
        goes to "Pending publication" until Google reviews it, and the tester
        opt-in link does not exist until that finishes — so the internal track
        cannot deliver a first build to a phone on the day it is built.
        Internal app sharing has no review and no track: it returns a URL that
        installs the exact bundle.

        Note the path. It is applications/internalappsharing/{package}, not
        applications/{package}/internalappsharing, which is the ordering
        everything else in this API uses and the one worth getting wrong once.
        """
        size = os.path.getsize(path)
        print(f"  uploading {os.path.basename(path)} ({size // (1024 * 1024)}MB) to internal app sharing")
        with open(path, "rb") as fh:
            r = requests.post(
                f"{UPLOAD}/applications/internalappsharing/{self.package}/artifacts/bundle",
                headers={**self.h, "Content-Type": "application/octet-stream"},
                params={"uploadType": "media"}, data=fh, timeout=1800,
            )
        return self._check(r, "internal app sharing upload")


def main() -> int:
    p = argparse.ArgumentParser(description=__doc__,
                                formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("--aab", default="build/app/outputs/bundle/phoneRelease/app-phone-release.aab")
    p.add_argument("--track", default="internal", choices=TRACKS)
    p.add_argument("--notes", default=None, help="release notes for testers")
    p.add_argument("--package", default=PACKAGE,
                   help="Play package name. Default is the phone listing.")
    p.add_argument("--optional-app", action="store_true",
                   help="if this package has no Play Console app yet, exit 0 "
                        "instead of failing — used for the tablet flavour until "
                        "the listing exists")
    p.add_argument("--check", action="store_true",
                   help="authenticate and read the app back, upload nothing")
    p.add_argument("--share", action="store_true",
                   help="upload to Internal app sharing and print an install link, "
                        "bypassing tracks and review")
    args = p.parse_args()

    info = credentials()
    print(f"service account: {info['client_email']}")
    print(f"package: {args.package}")
    play = Play(access_token(info), args.package)

    if args.check:
        # Creating and discarding an edit is the cheapest proof that the
        # credential works AND that it can see this particular app. A token
        # alone proves neither.
        edit = play.try_new_edit() if args.optional_app else play.new_edit()
        if edit is None:
            print("no Play app for this package yet — see PLAY-TABLET.md")
            return 0
        print(f"  edit {edit} created and discarded — access confirmed")
        play.delete(edit)
        return 0

    if not os.path.exists(args.aab):
        sys.exit(f"no bundle at {args.aab}")

    if args.share:
        art = play.share(args.aab)
        print()
        print("Open this on the phone, signed in as a listed tester:")
        print(" ", art.get("downloadUrl"))
        print()
        print("The Play Store app must have internal app sharing switched on:")
        print("  Play Store > profile > Settings > About > tap 'Play Store version' seven times.")
        return 0

    edit = play.try_new_edit() if args.optional_app else play.new_edit()
    if edit is None:
        print("no Play app for this package yet — bundle kept, nothing uploaded.")
        print("Create the app in Play Console (PLAY-TABLET.md) and re-run.")
        return 0
    print(f"edit {edit}")
    try:
        code = play.upload_bundle(edit, args.aab)
        print(f"  versionCode {code}")
        play.set_track(edit, args.track, code, args.notes)
        print(f"  assigned to {args.track}")
        play.commit(edit)
        print(f"committed — versionCode {code} is live on {args.track}")
    except SystemExit:
        # An uncommitted edit expires on its own, but leaving it lying around
        # makes the next run's error list confusing.
        play.delete(edit)
        raise
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
