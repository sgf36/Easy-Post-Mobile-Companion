// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get actionCancel => 'Mégse';

  @override
  String get appTitle => 'Easy-Post Mobile Companion';

  @override
  String get carrierUnknown => 'Ismeretlen szállító';

  @override
  String get carrierUnknownShort => 'Ismeretlen';

  @override
  String get claimAttachmentNote =>
      'A sérüléssel és lopással kapcsolatos kárigényekhez fénykép vagy számla szükséges igazolásként. Ezeket az asztali alkalmazásban nyújtsa be, ahol dokumentum csatolható.';

  @override
  String get claimAttachmentSnack =>
      'A sérüléssel és lopással kapcsolatos kárigényekhez igazolás szükséges, amelyet csak az asztali alkalmazásban lehet csatolni. Elvesztés miatti kárigény itt is benyújtható.';

  @override
  String get claimStatusApproved => 'Jóváhagyva';

  @override
  String get claimStatusApprovedPartial => 'Részben jóváhagyva';

  @override
  String get claimStatusCancelled => 'Visszavonva';

  @override
  String get claimStatusInReview => 'Elbírálás alatt';

  @override
  String get claimStatusNeedsAction => 'Teendő szükséges';

  @override
  String get claimStatusRejected => 'Elutasítva';

  @override
  String get claimStatusSubmitted => 'Elküldve';

  @override
  String get claimSubmit => 'Kárigény elküldése';

  @override
  String get claimTypeDamage => 'Sérülés';

  @override
  String get claimTypeLoss => 'Elvesztés';

  @override
  String get claimTypeTheft => 'Lopás';

  @override
  String get claimsEmpty => 'Még nincs kárigény.';

  @override
  String get claimsFile => 'Kárigény benyújtása';

  @override
  String createdLabel(String date) {
    return 'Létrehozva $date';
  }

  @override
  String get detailClaim => 'Kárigény';

  @override
  String detailEstimatedDelivery(String date) {
    return 'Becsült kézbesítés: $date';
  }

  @override
  String get detailHistoryHeading => 'Előzmények';

  @override
  String get detailInsurancePolicy => 'Biztosítási kötvény';

  @override
  String get detailManifest => 'Manifeszt';

  @override
  String get detailMapUnavailable =>
      'Ezekhez a helyekhez nem érhető el térkép.';

  @override
  String get detailNoScanHistory => 'Még nincs beolvasási esemény.';

  @override
  String get detailNothingFurther => 'Nincs további részlet.';

  @override
  String get detailPickup => 'Átvétel';

  @override
  String get detailRefund => 'Visszatérítési kérelem';

  @override
  String get detailShipment => 'Küldemény';

  @override
  String detailViewOn(String name) {
    return 'Megtekintés itt: $name';
  }

  @override
  String get detailSignature => 'Aláírás';

  @override
  String get detailDeliveryPhoto => 'Kézbesítési fotó';

  @override
  String get detailEvidenceGone => 'Ez a kép már nem érhető el.';

  @override
  String detailSignedBy(String name) {
    return 'Aláírta: $name';
  }

  @override
  String get drawerUnpair => 'Eszköz párosításának megszüntetése';

  @override
  String get errorForbidden =>
      'Ez a művelet nem engedélyezett az alkalmazásból.';

  @override
  String get errorNotPaired =>
      'Ez az eszköz már nincs párosítva. Párosítsa újra az asztali alkalmazásból.';

  @override
  String get errorNotPairedShort => 'Ez az eszköz már nincs párosítva.';

  @override
  String get errorPairingCodeInvalid =>
      'Ez a párosítási kód érvénytelen vagy lejárt. Hozzon létre újat az asztali alkalmazásban.';

  @override
  String errorRequestFailed(int code) {
    return 'A kérés sikertelen ($code hiba).';
  }

  @override
  String get errorReviewCodeRejected =>
      'Ezt az ellenőrzési kódot nem fogadta el a rendszer.';

  @override
  String get errorUnexpectedPairingResponse =>
      'Váratlan válasz a párosítási szolgáltatástól.';

  @override
  String etaLabel(String date) {
    return 'Vár. $date';
  }

  @override
  String get fieldAmount => 'Összeg';

  @override
  String get fieldAmountUsd => 'Összeg (USD)';

  @override
  String get fieldCarrier => 'Szállító';

  @override
  String get fieldCarrierHint => 'Szállító (pl. USPS)';

  @override
  String get fieldCity => 'Város';

  @override
  String get fieldContactEmail => 'Kapcsolattartási e-mail';

  @override
  String get fieldCost => 'Költség';

  @override
  String get fieldCountryIso => 'Ország (ISO, pl. US)';

  @override
  String get fieldCreated => 'Létrehozva';

  @override
  String get fieldDescription => 'Leírás';

  @override
  String get fieldInsuredAmount => 'Biztosított összeg (USD)';

  @override
  String get fieldLastUpdated => 'Utoljára frissítve';

  @override
  String get fieldName => 'Név';

  @override
  String get fieldPickupWindow => 'Átvételi időablak';

  @override
  String get fieldPostcode => 'Irányítószám';

  @override
  String get fieldProvider => 'Szolgáltató';

  @override
  String get fieldReference => 'Hivatkozás';

  @override
  String get fieldRefundStatus => 'Visszatérítés';

  @override
  String get fieldService => 'Szolgáltatás';

  @override
  String get fieldStateRegion => 'Állam / régió';

  @override
  String get fieldStatus => 'Állapot';

  @override
  String get fieldStreet => 'Utca';

  @override
  String get fieldTrackingCode => 'Nyomkövetési szám';

  @override
  String get fieldType => 'Típus';

  @override
  String get filterCarrierHeading => 'Szállító';

  @override
  String get filterHideDelivered => 'Kézbesítettek elrejtése';

  @override
  String get filterReset => 'Szűrők törlése';

  @override
  String get filterStatusHeading => 'Állapot';

  @override
  String get filterTooltip => 'Szűrés';

  @override
  String get historyEmpty => 'Még nincsenek küldemények.';

  @override
  String htsCopied(String code) {
    return '$code másolva';
  }

  @override
  String get htsCopyTooltip => 'Kód másolása';

  @override
  String get htsDisclaimer =>
      'Referenciakeresés a U.S. International Trade Commission adataiból. A helyes besorolás továbbra is a feladó felelőssége.';

  @override
  String get htsNoResults => 'Nincs találat a vámtarifaszámok között.';

  @override
  String get htsPrompt => 'Keressen fent egy vámtarifaszámot.';

  @override
  String htsRateGeneral(String rate) {
    return 'Általános $rate';
  }

  @override
  String htsRateOther(String rate) {
    return 'Egyéb $rate';
  }

  @override
  String htsRateSpecial(String rate) {
    return 'Kedvezményes $rate';
  }

  @override
  String get htsSearchButton => 'Keresés';

  @override
  String get htsSearchHint => 'pl. rézhuzal';

  @override
  String get htsSearchLabel => 'Vámtarifaszámok keresése';

  @override
  String htsUnavailable(int code) {
    return 'A vámtarifa-szolgáltatás nem érhető el ($code hiba). Próbálja újra.';
  }

  @override
  String get insuranceAmountRange =>
      'A biztosított összegnek 0,01 és 5000 USD között kell lennie.';

  @override
  String get insuranceBuy => 'Biztosítás vásárlása';

  @override
  String get insuranceEmpty => 'Még nincs biztosítás.';

  @override
  String get insuranceFromAddress => 'Feladó címe';

  @override
  String get insuranceNotEnabled =>
      'Ez az EasyPost-fiók nem jogosult önálló biztosításra. Kérje az EasyPost ügyfélszolgálatától az engedélyezését, vagy adjon hozzá biztosítást a címke vásárlásakor.';

  @override
  String get insuranceStatusCancelled => 'Törölve';

  @override
  String get insuranceStatusFailed => 'Sikertelen';

  @override
  String get insuranceStatusNew => 'Új';

  @override
  String get insuranceStatusPending => 'Függőben';

  @override
  String get insuranceStatusPurchased => 'Megvásárolva';

  @override
  String get insuranceToAddress => 'Címzett címe';

  @override
  String get manifestBarcodeHeading => 'Beolvasás átvételkor';

  @override
  String get manifestBarcodeTip =>
      'Mutassa meg ezt a vonalkódot a futárnak, hogy beolvashassa.';

  @override
  String get manifestFieldAddress => 'Feladási cím';

  @override
  String get manifestNoTrackingCodes => 'Nincsenek nyomkövetési kódok';

  @override
  String get manifestShipmentPlural => 'küldemény';

  @override
  String get manifestShipmentSingular => 'küldemény';

  @override
  String get manifestStatusCreated => 'Létrehozva';

  @override
  String get manifestStatusCreating => 'Létrehozás…';

  @override
  String get manifestStatusFailed => 'Sikertelen';

  @override
  String get manifestTrackingCodesHeading => 'Nyomkövetési kódok';

  @override
  String get manifestsEmpty => 'Még nincsenek manifesztek.';

  @override
  String get navClaims => 'Kárigények';

  @override
  String get navHistory => 'Előzmények';

  @override
  String get navHts => 'HTS keresés';

  @override
  String get navInsurance => 'Biztosítás';

  @override
  String get navManifests => 'Manifesztek';

  @override
  String get navPickups => 'Átvételek';

  @override
  String get navRefunds => 'Visszatérítések';

  @override
  String get navReports => 'Jelentések';

  @override
  String get navSectionManage => 'Követés és kezelés';

  @override
  String get navSectionShipping => 'Shipping';

  @override
  String get navSectionTools => 'Eszközök';

  @override
  String get navTracking => 'Nyomkövetés';

  @override
  String get navCreateShipment => 'Create Shipment';

  @override
  String get navAddressBook => 'Address Book';

  @override
  String get navSettings => 'Settings';

  @override
  String get setupTitle => 'Easy-Post for Tablets';

  @override
  String get setupSubtitle =>
      'Paste your EasyPost API keys. They stay in this tablet’s keystore. Test mode is free; production buys real labels.';

  @override
  String get setupTestKey => 'Test API key';

  @override
  String get setupProductionKey => 'Production API key (optional)';

  @override
  String get setupContinue => 'Continue';

  @override
  String get setupNeedOneKey =>
      'Add a test key or a production key to continue.';

  @override
  String get setupFindKeys => 'Find your keys at easypost.com';

  @override
  String get modeTest => 'Test mode';

  @override
  String get modeTestHint => 'Free. Labels are not valid for postage.';

  @override
  String get modeProduction => 'Production mode';

  @override
  String get modeProductionHint =>
      'Real labels, real postage. Confirm before every purchase.';

  @override
  String get modeProductionBanner =>
      'Production mode — buying a rate spends real money.';

  @override
  String get settingsNeedProdKey =>
      'Add a production API key before switching to production.';

  @override
  String get settingsClearKeys => 'Remove keys from this tablet';

  @override
  String get createFrom => 'From';

  @override
  String get createTo => 'To';

  @override
  String get createParcel => 'Parcel';

  @override
  String get createNeedWeight => 'Enter a weight in ounces.';

  @override
  String get fieldWeightOz => 'Weight (oz)';

  @override
  String get fieldLength => 'Length';

  @override
  String get fieldWidth => 'Width';

  @override
  String get fieldHeight => 'Height';

  @override
  String get getRates => 'Get rates';

  @override
  String get ratesHeading => 'Rates, cheapest first';

  @override
  String get buyLabel => 'Buy';

  @override
  String get buyConfirmTitle => 'Buy this label?';

  @override
  String get buyConfirmBody =>
      'This spends real postage on your EasyPost production account.';

  @override
  String get labelBought => 'Label bought.';

  @override
  String get openLabel => 'Open label';

  @override
  String get days => 'days';

  @override
  String get addressBookInline =>
      'Enter from and to addresses on Create Shipment. A saved address book is next.';

  @override
  String get navDashboard => 'Dashboard';

  @override
  String get navBatch => 'Batch';

  @override
  String get addressBookEmpty =>
      'No saved addresses yet. Add one to reuse it on Create Shipment.';

  @override
  String get addressBookAdd => 'Add address';

  @override
  String get addressBookLabel => 'Label (optional)';

  @override
  String get addressBookSave => 'Edit address';

  @override
  String get addressBookDelete => 'Delete';

  @override
  String get addressBookVerify => 'Verify and save';

  @override
  String get addressBookVerifyFailed => 'This address could not be verified';

  @override
  String get addressBookSaveAnyway => 'Save anyway';

  @override
  String get addressBookVerified => 'Verified';

  @override
  String get addressBookPickFrom => 'Use a saved from address';

  @override
  String get addressBookPickTo => 'Use a saved to address';

  @override
  String get addressBookUnsaved => 'Type an address';

  @override
  String get customsHeading => 'Customs';

  @override
  String get customsDescription => 'Contents';

  @override
  String get customsQuantity => 'Quantity';

  @override
  String get customsValue => 'Value';

  @override
  String get customsSigner => 'Customs signer';

  @override
  String get customsNeedSigner =>
      'International shipments need a customs signer.';

  @override
  String get customsNeedItem => 'Add at least one customs item.';

  @override
  String get customsInternational =>
      'The destination is in another country, so a customs declaration is required.';

  @override
  String get fieldHsTariff => 'HS tariff (optional)';

  @override
  String get fieldOriginCountry => 'Origin country';

  @override
  String get unlockTitle => 'Production unlock';

  @override
  String get unlockBody =>
      'A one-time Google Play purchase unlocks real postage. Test mode stays free.';

  @override
  String get unlockBuy => 'Unlock';

  @override
  String get unlockRestore => 'Restore purchase';

  @override
  String get unlockOwned => 'Production unlocked';

  @override
  String get unlockOwnedHint =>
      'This tablet can buy real labels with a production API key.';

  @override
  String get unlockNeed =>
      'Unlock production on this tablet before switching to production mode.';

  @override
  String get unlockFailed =>
      'The purchase did not complete. Try again, or restore an existing purchase.';

  @override
  String get dashboardEmpty =>
      'No shipments yet. Create one to see live rates and buy a label.';

  @override
  String get dashboardShipments => 'Shipments';

  @override
  String get dashboardOpenTrackers => 'In transit';

  @override
  String get dashboardProblems => 'Needs attention';

  @override
  String get dashboardRecent => 'Recent labels';

  @override
  String get dashboardPendingRefunds => 'Refunds pending';

  @override
  String get dashboardSpend => 'Spend';

  @override
  String get batchEmpty => 'No batches yet.';

  @override
  String get batchCreate => 'Create batch';

  @override
  String get batchFrom => 'Origin address';

  @override
  String get batchAddRow => 'Add recipient';

  @override
  String get batchBuy => 'Buy batch';

  @override
  String get batchCreated => 'Batch created.';

  @override
  String get batchExisting => 'Existing batches';

  @override
  String get pairAction => 'Párosítás';

  @override
  String get pairEnterReviewCode => 'Inkább ellenőrzési kód megadása';

  @override
  String get pairInstructions =>
      'Nyissa meg az Easy-Post Desktopot, válassza a „Mobilalkalmazás párosítása” lehetőséget, majd olvassa be az ott megjelenő QR-kódot.';

  @override
  String get pairReviewCodeHint => 'Ellenőrzési kód';

  @override
  String get pairReviewDialogTitle => 'Ellenőrzési kód megadása';

  @override
  String get pairTitle => 'Párosítás az asztali alkalmazással';

  @override
  String get pairingLostAction => 'Újrapárosítás';

  @override
  String get pairingLostBody =>
      'A hozzáférését visszavonták, vagy már nem egyezik az asztali alkalmazással. Párosítsa újra a küldemények megtekintéséhez.';

  @override
  String get pairingLostTitle => 'Ez a telefon már nincs párosítva';

  @override
  String pickupCancelBody(String id) {
    return 'Törli a(z) $id átvételt? Ez nem vonható vissza.';
  }

  @override
  String get pickupCancelConfirm => 'Átvétel törlése';

  @override
  String get pickupCancelDone => 'Az átvétel törölve.';

  @override
  String get pickupCancelTitle => 'Törli az átvételt?';

  @override
  String get pickupKeep => 'Megtartás';

  @override
  String get pickupStatusCanceled => 'Törölve';

  @override
  String get pickupStatusScheduled => 'Ütemezve';

  @override
  String get pickupsEmpty => 'Még nincs ütemezett átvétel.';

  @override
  String get refundStatusRefunded => 'Visszatérítve';

  @override
  String get refundStatusRejected => 'Elutasítva';

  @override
  String get refundStatusSubmitted => 'Elküldve';

  @override
  String get refundsEmpty => 'Még nem kért visszatérítést.';

  @override
  String get reportsByCarrier => 'Szállítónként';

  @override
  String reportsCarrierShipments(int count) {
    return 'Küldemények: $count';
  }

  @override
  String get reportsEmpty => 'Még nincs megvásárolt küldemény a jelentéshez.';

  @override
  String get reportsRefundsPending => 'Függő visszatérítések';

  @override
  String get reportsShipments => 'Küldemények';

  @override
  String get reportsTotalSpend => 'Teljes kiadás';

  @override
  String get searchHint => 'Keresés';

  @override
  String get searchNoResults => 'Nincs a keresésnek megfelelő találat.';

  @override
  String get sortByCarrier => 'Rendezés szállító szerint';

  @override
  String get sortByCode => 'Rendezés nyomkövetési szám szerint';

  @override
  String get sortByStatus => 'Rendezés állapot szerint';

  @override
  String get sortByUpdated => 'Rendezés frissítés szerint';

  @override
  String get sortTooltip => 'Rendezés';

  @override
  String get statusAvailableForPickup => 'Átvehető';

  @override
  String get statusCancelled => 'Törölve';

  @override
  String get statusDelivered => 'Kézbesítve';

  @override
  String get statusError => 'Hiba';

  @override
  String get statusFailure => 'Sikertelen';

  @override
  String get statusInTransit => 'Úton';

  @override
  String get statusOutForDelivery => 'Kiszállítás alatt';

  @override
  String get statusPreTransit => 'Szállítás előtt';

  @override
  String get statusReturnToSender => 'Visszaküldve a feladónak';

  @override
  String get statusUnknown => 'Ismeretlen';

  @override
  String get trackersEmpty => 'Még nincs követett küldemény.';

  @override
  String get trackersNoMatch => 'Semmi sem felel meg a jelenlegi szűrőknek.';

  @override
  String trackersShowing(int shown, int total) {
    return '$total közül $shown látható';
  }

  @override
  String get unpairRevokeQueued =>
      'Párosítás megszüntetve. A kiszolgáló nem volt elérhető, ezért a telefon hozzáférését akkor vonjuk vissza, amikor újra online lesz.';

  @override
  String get validationDescribeIssue => 'Írja le a problémát';

  @override
  String get validationEnterAmount => 'Adjon meg egy összeget';

  @override
  String get validationEnterEmail => 'Adjon meg egy e-mail-címet';

  @override
  String get validationRequired => 'Kötelező';
}
