# Play Console — App content declarations

The answers, and what each one rests on. These are the last thing between the
listing and a first publication; everything else the API could set is set.

Only **Data safety** has an endpoint —
`POST /androidpublisher/v3/applications/{package}/dataSafety`, taking the CSV
that Play Console's own import expects. The rest are Console-only. All of them
are attestations about the product rather than configuration, so the answers
below are worked out from the code and cited, not asserted.

---

## App access — the one that fails a review if it is skipped

**Answer: all functionality is restricted, and credentials must be supplied.**

The app is unusable without pairing. `RootGate` opens on `PairScreen` and no
other screen is reachable, so a reviewer who is handed the binary sees a QR
scanner and nothing else. Play will reject on that alone.

**Tablet listing (`com.spencerfields.easypostfortablets`):** all functionality
is restricted until an EasyPost key is pasted, or the reviewer uses the demo
code. On the setup screen choose **Enter review code instead** and enter
`epmc-demo-7f3a9c2e`. That loads invented shipments only — no live account,
no production postage. Production mode is a Play Billing unlock
(`production_unlock`) and is not required to review the rest of the app.

**Phone listing:** give the reviewer the same route App Review uses:

| | |
|---|---|
| Instruction | Choose **Enter review code instead** on the pairing screen |
| Code | `epmc-demo-7f3a9c2e` |
| Username / password | none — the code is the whole credential |

That redeems against `POST /pair/demo` on the proxy, which is gated on the
`REVIEW_CODE` and `DEMO_EASYPOST_TEST_KEY` secrets and hands back a test-mode
account. No production data is reachable with it.

---

## Ads

**Answer: no, the app contains no ads.** There is no ad SDK in `pubspec.yaml`
and no advertising identifier is read.

## Content rating

Business/productivity questionnaire, and every content question is **no** —
no violence, sexuality, profanity, drugs, gambling, or user-generated content.
The app shows parcel statuses and tariff codes.

Two that are easy to answer wrongly:

- **Does the app let users interact or exchange content?** No. Nothing is shared
  between users; there is no messaging and no user-generated content.
- **Does the app share the user's location?** No. The journey map plots carrier
  scan locations from the tracking record and, once delivered, the parcel's
  address. The device's own location is never
  read, and there is no location permission in the manifest.

Expected outcome: PEGI 3 / ESRB Everyone / IARC equivalent.

## Target audience and content

**Answer: 18 and over.** Not designed for children, no appeal to children, no
child-directed content. The app requires a paid business licence to do anything.

## Government apps, financial features, health

**No** to government apps and health.

**Tablet listing:** **Yes** to in-app purchases. Production postage is a
one-time Play Billing product `production_unlock`. Test mode (and reviewing
the app) does not require it. The purchase does not move postage money — that
still goes through EasyPost on the user's own key.

**Phone listing:** still **No**. The companion has no Play purchase; the
licence is bought on the desktop side.

## Privacy policy

`https://easy-post.spencerfields.com/mobile-privacy.html` — live, and already
set as the App Store privacy policy URL on all 28 localisations.

---

## Data safety — and a discrepancy worth resolving first

**The App Store declaration for this app says no data is collected at all.**
Read against the backend, that looks too strong, and the same reasoning applied
to Play would produce a declaration that is wrong in the same direction.

What the developer's own backend stores, per
`EasyPost-Desktop-App/server/easypost-mobile-proxy/schema.sql`, table `devices`:

| Column | What it is | Play category |
|---|---|---|
| `device_token` | long-lived bearer token identifying the phone | Device or other IDs |
| `push_token` | APNs/FCM registration token | Device or other IDs |
| `license_order`, `license_tier` | the licence purchase this pairing is bound to | arguably Purchase history |
| `platform` | ios / android | Device or other IDs |
| `created_at`, `last_seen` | when it paired, when it last called | App activity |
| `ciphertext`, `iv` | the EasyPost key, encrypted with a key the server does not hold | not readable by the developer |

That is stored, not ephemeral, and it is tied to an identifiable customer
through `license_order`. It is a thin set and none of it is sold or shared, but
"none collected" does not describe it.

**Shipment data is genuinely not collected.** `handleEp` in `worker.js` forwards
the request to EasyPost and returns the response body straight through. Nothing
is written, nothing is logged, and `easypostKey` is nulled immediately after
use. Under Google's rules, data transmitted and processed ephemerally without
being stored is not "collected", so tracking numbers, addresses and parcel
statuses fall outside the declaration.

### Recommended answers

- **Data collected:** Device or other IDs; App activity. Optionally Purchase
  history, if `license_order` is treated as one.
- **Purpose:** App functionality only. Not analytics, not advertising, not
  personalisation.
- **Linked to the user:** yes — `license_order` ties a device to a customer.
- **Used to track the user:** no. Nothing is joined with third-party data and
  nothing leaves the Supplier.
- **Shared with third parties:** no. EasyPost receives the shipment request as
  the service being called, which Google treats as processing on the
  developer's behalf rather than sharing.
- **Encrypted in transit:** yes, HTTPS throughout.
- **Deletion:** yes — unpairing revokes and removes the device row.

### Before submitting either store

The Apple declaration and this one should say the same thing, because the same
backend sits behind both. Either that reasoning is wrong and "none" is right, or
the App Store answers understate what is held and should be revised. Worth
deciding once rather than twice.

### Submitted 2026-08-21 — `204`

Filed by `tool/play_data_safety.py`, which edits Google's own export rather than
authoring a CSV. That matters: the export is 782 rows over 217 questions, with
machine identifiers per data type and per purpose, and `REQUIRED` and
`SINGLE_CHOICE` items among them. A question left out is filed as **false**, not
rejected — so a hand-written CSV does not fail loudly, it declares something
nobody chose.

Seventeen answers were set:

| | |
|---|---|
| Data types | `PSL_DEVICE_ID`, `PSL_PURCHASE_HISTORY`, `PSL_USER_INTERACTION` |
| For each | collected not shared, **not** ephemeral, collection required, purpose App functionality only |
| Deletion | `DATA_DELETION_YES`, with the privacy policy as the delete-data URL |
| Already set in the export | collects personal data, encrypted in transit, no account creation |

No `REQUIRED` question was left blank — the script checks and refuses to submit
otherwise, and refuses too if any answer it holds matches no row in the export,
which is how a renamed identifier would show up.

**There is no way to read the declaration back.** The endpoint is POST-only;
`GET .../dataSafety` is a 404. So the export is the only source of the current
question set, and Google revises the form — export again before amending rather
than reusing an old file.
