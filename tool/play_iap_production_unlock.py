# -*- coding: utf-8 -*-
"""Create the production_unlock managed product on Easy-Post for Tablets."""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from play_upload import credentials, access_token, BASE, PACKAGE_TABLET

SKU = "production_unlock"
BODY = {
    "packageName": PACKAGE_TABLET,
    "sku": SKU,
    "status": "active",
    "purchaseType": "managedUser",
    "defaultLanguage": "en-GB",
    "listings": {
        "en-GB": {
            "title": "Production unlock",
            "description": "Unlocks real postage on this tablet. Test mode stays free.",
        }
    },
    "defaultPrice": {
        "priceMicros": "29990000",
        "currency": "USD",
    },
}


def main():
    import requests
    h = {
        "Authorization": "Bearer " + access_token(credentials()),
        "Content-Type": "application/json",
    }
    url = f"{BASE}/applications/{PACKAGE_TABLET}/inappproducts"
    existing = requests.get(f"{url}/{SKU}", headers=h, timeout=60)
    if existing.status_code == 200:
        print("production_unlock already exists")
        print(json.dumps(existing.json(), indent=2)[:1500])
        return 0
    r = requests.post(url, headers=h, params={"autoConvertMissingPrices": "true"},
                      json=BODY, timeout=60)
    print(r.status_code)
    print(r.text[:2000])
    if r.status_code >= 400:
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
