# Easy-Post for Tablets — Google Play

**CURRENT STATUS (22 Dec 2026):** Desktop-parity tablet console **1.5.1+145**
is **in review** on production (full rollout). Play said “Your changes are now
in review.” Quick checks passed. Internal testing is serving 1.5.1. Play IAP
`production_unlock` is **active**. Listing copy, 7-inch and 10-inch
screenshots, feature graphic, and App availability **Published** are in the
same packet. 1.5.0+144 (Create Shipment crash) is Inactive. Phone listing
unchanged. Reviewer: **Enter review code instead** → `epmc-demo-7f3a9c2e`.
Managed publishing is **off**, so approval publishes.

| | |
|---|---|
| Console | [Easy-Post for Tablets](https://play.google.com/console/u/1/developers/5851342681408037291/app/4975024956679440008/app-dashboard) (app id `4975024956679440008`) |
| Package | `com.spencerfields.easypostfortablets` |
| Availability | **Published** (saved; send with the rest of the review) |
| Phone listing | Easy-Post Mobile Companion, unchanged |

## What this app is

The same job as Easy-Post Desktop, on a tablet:

- EasyPost **test and production API keys** in Android Keystore (never a
  desktop pairing QR, never the mobile proxy)
- **Create Shipment**: addresses, parcel, live rates, buy a label
- Address book, tracking, history, manifests, pickups, refunds, reports, HTS
- Test mode is free. Production (real labels, real money) is gated the same
  way as the Microsoft Store build: a one-time **Play Billing** "Production
  unlock". A pasted Paddle licence is forbidden on Play.

PySide does not run on Android. The tablet flavour of this Flutter repo is the
client. The phone flavour stays the paired companion.

| | Phone | Tablet |
|---|---|---|
| Play name | Easy-Post Mobile Companion | **Easy-Post for Tablets** |
| Package | `com.spencerfields.easypostmobilecompanion` | `com.spencerfields.easypostfortablets` |
| What it is | Companion: pair with Desktop, no label buying | **Desktop console**: own keys, buy labels |
| Layout | modal drawer | permanent sidebar (Desktop's groups) |

## Do not

- Do not ship the pairing/QR companion as this listing.
- Do not paste a Paddle licence into a Play build (Play payments policy;
  same reason the Microsoft Store uses a Store add-on).
- Do not publish the VAT number on the listing.

## Build locally

```bash
flutter build appbundle --flavor tablet --release
```

Output: `build/app/outputs/bundle/tabletRelease/app-tablet-release.aab`.
The phone flavour is `--flavor phone`.
