# Easy-Post for Tablets — Google Play

The phone listing, **Easy-Post Mobile Companion**
(`com.spencerfields.easypostmobilecompanion`), stays as it is. Tablets are a
second Play app so they can carry a different name.

| | Phone | Tablet |
|---|---|---|
| Play name | Easy-Post Mobile Companion | **Easy-Post for Tablets** |
| Package | `com.spencerfields.easypostmobilecompanion` | `com.spencerfields.easypostfortablets` |
| Flavour | `phone` | `tablet` |
| Devices | phones and tablets | tablets only (`sw600dp`) |
| Layout | modal drawer | permanent sidebar |

CI builds both. The tablet upload is `--optional-app`: until the Console app
exists it prints a notice and stays green.

## Create the Play app (once, owner only)

Play Console has no API for creating an app. Signed in as the developer
account owner:

1. [Play Console](https://play.google.com/console) → **Create app**.
2. App name: **Easy-Post for Tablets**. Default language English (United Kingdom).
   App, not a game. Free.
3. Accept the declarations and create.
4. **Users and permissions** (account level, not inside the app) → the existing
   `play-ci@…` service account → **Add app** → this new app → **Release to
   testing tracks** only, same as the phone app. See PLAY-SETUP.md step 4.

The first signed bundle sets the package name. After that:

```bash
python tool/play_upload.py --check --package com.spencerfields.easypostfortablets
python tool/play_listing.py --tablet --plan
python tool/play_listing.py --tablet --apply
```

App content declarations (content rating, data safety, target audience, ads,
privacy policy) have no API. Use the same answers as PLAY-APP-CONTENT.md;
the privacy policy is still `https://easy-post.spencerfields.com/mobile-privacy.html`.

Production is not a flag on the upload script. Internal testing first, then
a deliberate submit in the Console.

## Build locally

```bash
flutter build appbundle --flavor tablet --release
```

Output: `build/app/outputs/bundle/tabletRelease/app-tablet-release.aab`.
The phone flavour is `--flavor phone`. A build with no flavour fails once
flavours exist.

## iOS

Unchanged. iPad support is still deferred; this flavour is Android only.
