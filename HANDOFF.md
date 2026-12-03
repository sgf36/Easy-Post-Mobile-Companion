# Mobile Companion — Desktop Session Handoff

**Branch:** `claude/easypost-outstanding-work-x0x0bu`
**Date:** 2026-12-03
**Source:** cloud session (see conversation history)
**CI:** green on latest push (`837da41`)

---

## Pull first

```bash
cd <Easy-Post-Mobile-Companion repo>
git fetch origin
git merge origin/claude/easypost-outstanding-work-x0x0bu
```

---

## What was done (6 commits, all pushed)

### Commit 1 — `14a7620` — Bump version to 1.4.0

Version in `pubspec.yaml` bumped from 1.3.0 to 1.4.0 for the Manifests tab release.

### Commit 2 — `d606d2f` — Fix flutter analyze lint warnings

Cleaned up `manifests_screen.dart`: removed unnecessary double underscore and an unused local variable.

### Commit 3 — `4c49413` — Depot code expansion + recipient names

**Geocoder** (`lib/services/geocode.dart`):
- Instead of stripping depot abbreviations from queries (losing geocoding precision), expands them into full facility names for POI-style Nominatim lookups
- "LANGLEY" + state="MC" now queries "LANGLEY Mail Centre" first, falling back to just the city
- Covers Royal Mail (MC, DO, EO, RDC, NDC, SC, DC, PFC, HUB, DEPOT, HWDC, NRC), USPS (P&DC, P&DF, S&DC), and Canada Post (LCD, RPO, STN, CMC)

**Tracker model** (`lib/models/tracker.dart`):
- `locationLabel` expands depot codes for display: "Langley Mail Centre" instead of bare "Langley"

**Tracking + History tabs** (`lib/screens/home_shell.dart`, `lib/screens/trackers_screen.dart`):
- List rows now show recipient name from `to_address` alongside the destination city ("Riverbend Studio · Bristol, GB")

**Tests** (`test/geocode_test.dart`):
- New tests for depot code expansion, bare depot codes returning empty, and `locationLabel` facility name rendering

### Commit 4 — `95b6a4c` — Search bar on all list screens

Every tab that lists records (Tracking, History, Insurance, Claims, Pickups, Refunds, Manifests) now has a search field above the list.

- `ResourceListScreen` gains an optional `searchableText` callback — when provided, a search field appears and filters the list
- `TrackersScreen` has its own search implementation (searches tracking number, carrier, recipient name, destination)
- `ManifestsScreen` searches by address and tracking codes
- Two new i18n keys (`searchHint`, `searchNoResults`) added across all 27 locales

### Commit 5 — `2367ed1` — Play Store release notes for v1.4.0

Updated `store/play-release-notes.txt` with the new features.

### Commit 6 — `837da41` — ASC whatsNew metadata for v1.4.0

Translated `whatsNew` text across all 28 locales in `store/asc-metadata.json`.

---

## New dependency

`barcode_widget: ^2.0.4` added to `pubspec.yaml` — renders Code 128 barcodes on the Manifests detail screen so a collection driver can scan the manifest confirmation code from the phone.

---

## New files

| File | Purpose |
|------|---------|
| `lib/screens/manifests_screen.dart` | Manifests tab: list screen + detail screen with barcode display |

---

## Key architectural notes

- **Manifests data flow**: `ProxyClient.getScanForms()` calls `/ep/scan_forms` on the desktop proxy. The desktop app must expose this endpoint (the EasyPost desktop branch adds the scan_forms table). Demo mode uses `demoScanForms` fixtures in `lib/services/demo_fixtures.dart`.
- **Barcode**: The detail screen renders the scan form's `confirmation` field as a Code 128 barcode via `barcode_widget`. This lets a depot driver scan from the phone instead of needing the printed PDF.
- **Search**: `ResourceListScreen` delegates filtering to a `searchableText` callback per screen. `TrackersScreen` rolls its own because it has the sort/filter chip bar and needs to search through joined shipment data.
- **Depot expansion**: `Geocoder.depotExpansions` is a static const map shared by both the geocoder (for Nominatim queries) and `TrackEvent.locationLabel` (for display). Adding a new carrier's depot codes means adding to both `bareDepotCodes` and `depotExpansions`.

---

## Test plan

After pulling, run on a device or emulator:

- [ ] **Manifests tab** appears in the nav drawer and loads scan forms
- [ ] **Manifest detail** shows the barcode for the confirmation code
- [ ] **Search bar** visible on every list tab; filters correctly by tracking number, recipient, destination
- [ ] **Tracking list** shows "Recipient · City, CC" in the subtitle
- [ ] **History list** shows "Recipient · City, CC" in the subtitle
- [ ] **Journey map** pins Royal Mail depot locations correctly (e.g. "Langley MC" pins near Slough, not nowhere)
- [ ] **Journey timeline** reads "Langley Mail Centre" instead of bare "Langley"
- [ ] **Demo mode** shows the two fixture scan forms on the Manifests tab
- [ ] `flutter test` passes (geocode and tracker tile tests)

---

## Not yet done

1. **Desktop proxy `/ep/scan_forms` endpoint** — the mobile app calls `GET /ep/scan_forms` via the proxy. If the desktop proxy doesn't serve this yet, the Manifests tab will show an error on a real device. The desktop EasyPost branch (`claude/easypost-outstanding-work-x0x0bu`) has the scan_forms table but the proxy endpoint needs to be verified.

2. **Screenshots for store listing** — the CI workflow captures screenshots but hasn't been run on this branch's features yet. May need a manual pass for the Manifests tab and search bar screenshots before App Store / Play Store submission.

3. **Manifest PDF viewer** — currently only the barcode is shown. A future iteration could add an in-app PDF viewer for the form_url, or a share/open-in-browser button.

4. **Pull-to-refresh on Manifests** — implemented (via `RefreshIndicator`), but the desktop proxy must support it end-to-end.

---

## Do NOT merge or release without the owner's explicit OK.
