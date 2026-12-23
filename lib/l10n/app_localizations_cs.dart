// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get actionCancel => 'Zrušit';

  @override
  String get appTitle => 'Easy-Post Mobile Companion';

  @override
  String get carrierUnknown => 'Neznámý dopravce';

  @override
  String get carrierUnknownShort => 'Neznámý';

  @override
  String get claimAttachmentNote =>
      'Reklamace poškození a odcizení vyžadují fotografii nebo fakturu jako doklad. Podejte je v desktopové aplikaci, kde lze dokumenty přiložit.';

  @override
  String get claimAttachmentSnack =>
      'Reklamace poškození a odcizení vyžadují doklad, který lze přiložit jen v desktopové aplikaci. Reklamaci ztráty lze podat zde.';

  @override
  String get claimStatusApproved => 'Schváleno';

  @override
  String get claimStatusApprovedPartial => 'Částečně schváleno';

  @override
  String get claimStatusCancelled => 'Zrušeno';

  @override
  String get claimStatusInReview => 'Posuzuje se';

  @override
  String get claimStatusNeedsAction => 'Vyžaduje akci';

  @override
  String get claimStatusRejected => 'Zamítnuto';

  @override
  String get claimStatusSubmitted => 'Odesláno';

  @override
  String get claimSubmit => 'Odeslat reklamaci';

  @override
  String get claimTypeDamage => 'Poškození';

  @override
  String get claimTypeLoss => 'Ztráta';

  @override
  String get claimTypeTheft => 'Odcizení';

  @override
  String get claimsEmpty => 'Zatím žádné reklamace.';

  @override
  String get claimsFile => 'Podat reklamaci';

  @override
  String createdLabel(String date) {
    return 'Vytvořeno $date';
  }

  @override
  String get detailClaim => 'Reklamace';

  @override
  String detailEstimatedDelivery(String date) {
    return 'Odhadované doručení $date';
  }

  @override
  String get detailHistoryHeading => 'Historie';

  @override
  String get detailInsurancePolicy => 'Pojistka';

  @override
  String get detailManifest => 'Manifest';

  @override
  String get detailMapUnavailable => 'Pro tato místa není mapa k dispozici.';

  @override
  String get detailNoScanHistory => 'Zatím žádné záznamy o skenování.';

  @override
  String get detailNothingFurther => 'Žádné další podrobnosti.';

  @override
  String get detailPickup => 'Svoz';

  @override
  String get detailRefund => 'Žádost o refundaci';

  @override
  String get detailShipment => 'Zásilka';

  @override
  String detailViewOn(String name) {
    return 'Zobrazit na webu $name';
  }

  @override
  String get detailSignature => 'Podpis';

  @override
  String get detailDeliveryPhoto => 'Fotografie doručení';

  @override
  String get detailEvidenceGone => 'Tento obrázek již není k dispozici.';

  @override
  String detailSignedBy(String name) {
    return 'Podepsal(a) $name';
  }

  @override
  String get drawerUnpair => 'Zrušit spárování tohoto zařízení';

  @override
  String get errorForbidden => 'Tato akce není z aplikace povolena.';

  @override
  String get errorNotPaired =>
      'Toto zařízení již není spárováno. Spárujte je znovu z počítače.';

  @override
  String get errorNotPairedShort => 'Toto zařízení již není spárováno.';

  @override
  String get errorPairingCodeInvalid =>
      'Tento párovací kód je neplatný nebo vypršel. Vygenerujte nový v počítači.';

  @override
  String errorRequestFailed(int code) {
    return 'Požadavek se nezdařil (chyba $code).';
  }

  @override
  String get errorReviewCodeRejected =>
      'Tento kód pro recenzenta nebyl přijat.';

  @override
  String get errorUnexpectedPairingResponse =>
      'Neočekávaná odpověď párovací služby.';

  @override
  String etaLabel(String date) {
    return 'Odh. $date';
  }

  @override
  String get fieldAmount => 'Částka';

  @override
  String get fieldAmountUsd => 'Částka (USD)';

  @override
  String get fieldCarrier => 'Dopravce';

  @override
  String get fieldCarrierHint => 'Dopravce (např. USPS)';

  @override
  String get fieldCity => 'Město';

  @override
  String get fieldContactEmail => 'Kontaktní e-mail';

  @override
  String get fieldCost => 'Cena';

  @override
  String get fieldCountryIso => 'Země (ISO, např. US)';

  @override
  String get fieldCreated => 'Vytvořeno';

  @override
  String get fieldDescription => 'Popis';

  @override
  String get fieldInsuredAmount => 'Pojistná částka (USD)';

  @override
  String get fieldLastUpdated => 'Naposledy aktualizováno';

  @override
  String get fieldName => 'Jméno';

  @override
  String get fieldPickupWindow => 'Časové okno svozu';

  @override
  String get fieldPostcode => 'PSČ';

  @override
  String get fieldProvider => 'Poskytovatel';

  @override
  String get fieldReference => 'Reference';

  @override
  String get fieldRefundStatus => 'Refundace';

  @override
  String get fieldService => 'Služba';

  @override
  String get fieldStateRegion => 'Stát / region';

  @override
  String get fieldStatus => 'Stav';

  @override
  String get fieldStreet => 'Ulice';

  @override
  String get fieldTrackingCode => 'Sledovací číslo';

  @override
  String get fieldType => 'Typ';

  @override
  String get filterCarrierHeading => 'Dopravce';

  @override
  String get filterHideDelivered => 'Skrýt doručené';

  @override
  String get filterReset => 'Zrušit filtry';

  @override
  String get filterStatusHeading => 'Stav';

  @override
  String get filterTooltip => 'Filtrovat';

  @override
  String get historyEmpty => 'Zatím žádné zásilky.';

  @override
  String htsCopied(String code) {
    return 'Zkopírováno $code';
  }

  @override
  String get htsCopyTooltip => 'Kopírovat kód';

  @override
  String get htsDisclaimer =>
      'Referenční vyhledávání z U.S. International Trade Commission. Za správné zařazení odpovídá odesílatel.';

  @override
  String get htsNoResults => 'Žádné odpovídající celní kódy.';

  @override
  String get htsPrompt => 'Vyhledejte celní kód výše.';

  @override
  String htsRateGeneral(String rate) {
    return 'Obecná $rate';
  }

  @override
  String htsRateOther(String rate) {
    return 'Ostatní $rate';
  }

  @override
  String htsRateSpecial(String rate) {
    return 'Zvláštní $rate';
  }

  @override
  String get htsSearchButton => 'Hledat';

  @override
  String get htsSearchHint => 'např. měděný drát';

  @override
  String get htsSearchLabel => 'Hledat celní kódy';

  @override
  String htsUnavailable(int code) {
    return 'Celní služba je nedostupná (chyba $code). Zkuste to znovu.';
  }

  @override
  String get insuranceAmountRange =>
      'Pojistná částka musí být mezi 0,01 a 5 000 USD.';

  @override
  String get insuranceBuy => 'Zakoupit pojištění';

  @override
  String get insuranceEmpty => 'Zatím žádné pojistky.';

  @override
  String get insuranceFromAddress => 'Adresa odesílatele';

  @override
  String get insuranceNotEnabled =>
      'Tento účet EasyPost nemá povoleno samostatné pojištění. Požádejte podporu EasyPost o jeho povolení, nebo pojištění přidejte při nákupu štítku.';

  @override
  String get insuranceStatusCancelled => 'Zrušeno';

  @override
  String get insuranceStatusFailed => 'Nezdařilo se';

  @override
  String get insuranceStatusNew => 'Nové';

  @override
  String get insuranceStatusPending => 'Čeká se';

  @override
  String get insuranceStatusPurchased => 'Zakoupeno';

  @override
  String get insuranceToAddress => 'Adresa příjemce';

  @override
  String get manifestBarcodeHeading => 'Naskenovat při svozu';

  @override
  String get manifestBarcodeTip =>
      'Ukažte tento čárový kód řidiči při vyzvednutí, aby ho mohl naskenovat.';

  @override
  String get manifestFieldAddress => 'Adresa odesílatele';

  @override
  String get manifestNoTrackingCodes => 'Žádná sledovací čísla';

  @override
  String get manifestShipmentPlural => 'zásilek';

  @override
  String get manifestShipmentSingular => 'zásilka';

  @override
  String get manifestStatusCreated => 'Vytvořeno';

  @override
  String get manifestStatusCreating => 'Vytváří se…';

  @override
  String get manifestStatusFailed => 'Selhalo';

  @override
  String get manifestTrackingCodesHeading => 'Sledovací čísla';

  @override
  String get manifestsEmpty => 'Zatím žádné manifesty.';

  @override
  String get navClaims => 'Reklamace';

  @override
  String get navHistory => 'Historie';

  @override
  String get navHts => 'Vyhledávání HTS';

  @override
  String get navInsurance => 'Pojištění';

  @override
  String get navManifests => 'Manifesty';

  @override
  String get navPickups => 'Vyzvednutí';

  @override
  String get navRefunds => 'Refundace';

  @override
  String get navReports => 'Přehledy';

  @override
  String get navSectionManage => 'Sledování a správa';

  @override
  String get navSectionShipping => 'Shipping';

  @override
  String get navSectionTools => 'Nástroje';

  @override
  String get navTracking => 'Sledování';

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
  String get pairAction => 'Spárovat';

  @override
  String get pairEnterReviewCode => 'Zadat místo toho kód pro recenzenta';

  @override
  String get pairInstructions =>
      'Otevřete Easy-Post Desktop, zvolte „Spárovat mobilní aplikaci“ a naskenujte zobrazený QR kód.';

  @override
  String get pairReviewCodeHint => 'Kód pro recenzenta';

  @override
  String get pairReviewDialogTitle => 'Zadat kód pro recenzenta';

  @override
  String get pairTitle => 'Spárovat s počítačem';

  @override
  String get pairingLostAction => 'Spárovat znovu';

  @override
  String get pairingLostBody =>
      'Jeho přístup byl odvolán nebo již neodpovídá počítači. Spárujte jej znovu, abyste viděli své zásilky.';

  @override
  String get pairingLostTitle => 'Tento telefon již není spárován';

  @override
  String pickupCancelBody(String id) {
    return 'Zrušit vyzvednutí $id? Tuto akci nelze vzít zpět.';
  }

  @override
  String get pickupCancelConfirm => 'Zrušit vyzvednutí';

  @override
  String get pickupCancelDone => 'Vyzvednutí bylo zrušeno.';

  @override
  String get pickupCancelTitle => 'Zrušit vyzvednutí?';

  @override
  String get pickupKeep => 'Ponechat';

  @override
  String get pickupStatusCanceled => 'Zrušeno';

  @override
  String get pickupStatusScheduled => 'Naplánováno';

  @override
  String get pickupsEmpty => 'Zatím není naplánováno žádné vyzvednutí.';

  @override
  String get refundStatusRefunded => 'Refundováno';

  @override
  String get refundStatusRejected => 'Zamítnuto';

  @override
  String get refundStatusSubmitted => 'Odesláno';

  @override
  String get refundsEmpty => 'Zatím nebyla vyžádána žádná refundace.';

  @override
  String get reportsByCarrier => 'Podle dopravce';

  @override
  String reportsCarrierShipments(int count) {
    return 'Zásilky: $count';
  }

  @override
  String get reportsEmpty =>
      'Zatím nejsou k dispozici žádné zakoupené zásilky.';

  @override
  String get reportsRefundsPending => 'Čekající refundace';

  @override
  String get reportsShipments => 'Zásilky';

  @override
  String get reportsTotalSpend => 'Celkové výdaje';

  @override
  String get searchHint => 'Hledat';

  @override
  String get searchNoResults => 'Vašemu hledání nic neodpovídá.';

  @override
  String get sortByCarrier => 'Seřadit podle dopravce';

  @override
  String get sortByCode => 'Seřadit podle sledovacího čísla';

  @override
  String get sortByStatus => 'Seřadit podle stavu';

  @override
  String get sortByUpdated => 'Seřadit podle poslední aktualizace';

  @override
  String get sortTooltip => 'Seřadit';

  @override
  String get statusAvailableForPickup => 'K vyzvednutí';

  @override
  String get statusCancelled => 'Zrušeno';

  @override
  String get statusDelivered => 'Doručeno';

  @override
  String get statusError => 'Chyba';

  @override
  String get statusFailure => 'Selhalo';

  @override
  String get statusInTransit => 'Na cestě';

  @override
  String get statusOutForDelivery => 'Na cestě k doručení';

  @override
  String get statusPreTransit => 'Před přepravou';

  @override
  String get statusReturnToSender => 'Vráceno odesílateli';

  @override
  String get statusUnknown => 'Neznámé';

  @override
  String get trackersEmpty => 'Zatím není sledována žádná zásilka.';

  @override
  String get trackersNoMatch => 'Aktuálním filtrům nic neodpovídá.';

  @override
  String trackersShowing(int shown, int total) {
    return 'Zobrazeno $shown z $total';
  }

  @override
  String get unpairRevokeQueued =>
      'Spárování zrušeno. Server není dostupný, proto bude přístup tohoto telefonu odvolán, jakmile bude znovu online.';

  @override
  String get validationDescribeIssue => 'Popište problém';

  @override
  String get validationEnterAmount => 'Zadejte částku';

  @override
  String get validationEnterEmail => 'Zadejte e-mail';

  @override
  String get validationRequired => 'Povinné';
}
