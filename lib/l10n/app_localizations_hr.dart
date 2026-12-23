// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Croatian (`hr`).
class AppLocalizationsHr extends AppLocalizations {
  AppLocalizationsHr([String locale = 'hr']) : super(locale);

  @override
  String get actionCancel => 'Odustani';

  @override
  String get appTitle => 'Easy-Post Mobile Companion';

  @override
  String get carrierUnknown => 'Nepoznat dostavljač';

  @override
  String get carrierUnknownShort => 'Nepoznat';

  @override
  String get claimAttachmentNote =>
      'Zahtjevi za oštećenje i krađu zahtijevaju fotografiju ili račun kao dokaz. Podnesite ih u desktop aplikaciji, gdje se dokumenti mogu priložiti.';

  @override
  String get claimAttachmentSnack =>
      'Zahtjevi za oštećenje i krađu zahtijevaju dokaz koji se može priložiti samo u desktop aplikaciji. Zahtjev za gubitak može se podnijeti ovdje.';

  @override
  String get claimStatusApproved => 'Odobren';

  @override
  String get claimStatusApprovedPartial => 'Djelomično odobren';

  @override
  String get claimStatusCancelled => 'Otkazan';

  @override
  String get claimStatusInReview => 'U obradi';

  @override
  String get claimStatusNeedsAction => 'Potrebna radnja';

  @override
  String get claimStatusRejected => 'Odbijen';

  @override
  String get claimStatusSubmitted => 'Poslan';

  @override
  String get claimSubmit => 'Pošalji zahtjev';

  @override
  String get claimTypeDamage => 'Oštećenje';

  @override
  String get claimTypeLoss => 'Gubitak';

  @override
  String get claimTypeTheft => 'Krađa';

  @override
  String get claimsEmpty => 'Još nema zahtjeva.';

  @override
  String get claimsFile => 'Podnesi zahtjev';

  @override
  String createdLabel(String date) {
    return 'Stvoreno $date';
  }

  @override
  String get detailClaim => 'Odštetni zahtjev';

  @override
  String detailEstimatedDelivery(String date) {
    return 'Procijenjena dostava $date';
  }

  @override
  String get detailHistoryHeading => 'Povijest';

  @override
  String get detailInsurancePolicy => 'Polica osiguranja';

  @override
  String get detailManifest => 'Manifest';

  @override
  String get detailMapUnavailable => 'Karta nije dostupna za ove lokacije.';

  @override
  String get detailNoScanHistory => 'Još nema zabilježenih očitanja.';

  @override
  String get detailNothingFurther => 'Nema dodatnih pojedinosti.';

  @override
  String get detailPickup => 'Preuzimanje';

  @override
  String get detailRefund => 'Zahtjev za povrat novca';

  @override
  String get detailShipment => 'Pošiljka';

  @override
  String detailViewOn(String name) {
    return 'Prikaži na $name';
  }

  @override
  String get detailSignature => 'Potpis';

  @override
  String get detailDeliveryPhoto => 'Fotografija dostave';

  @override
  String get detailEvidenceGone => 'Ova slika više nije dostupna.';

  @override
  String detailSignedBy(String name) {
    return 'Potpisao/la $name';
  }

  @override
  String get drawerUnpair => 'Odspoji ovaj uređaj';

  @override
  String get errorForbidden => 'Ta radnja nije dopuštena iz aplikacije.';

  @override
  String get errorNotPaired =>
      'Ovaj uređaj više nije uparen. Uparite ga ponovno s računala.';

  @override
  String get errorNotPairedShort => 'Ovaj uređaj više nije uparen.';

  @override
  String get errorPairingCodeInvalid =>
      'Taj kod za uparivanje nije valjan ili je istekao. Generirajte novi na računalu.';

  @override
  String errorRequestFailed(int code) {
    return 'Zahtjev nije uspio (greška $code).';
  }

  @override
  String get errorReviewCodeRejected => 'Taj kod za recenziju nije prihvaćen.';

  @override
  String get errorUnexpectedPairingResponse =>
      'Neočekivani odgovor usluge uparivanja.';

  @override
  String etaLabel(String date) {
    return 'Procj. $date';
  }

  @override
  String get fieldAmount => 'Iznos';

  @override
  String get fieldAmountUsd => 'Iznos (USD)';

  @override
  String get fieldCarrier => 'Prijevoznik';

  @override
  String get fieldCarrierHint => 'Dostavljač (npr. USPS)';

  @override
  String get fieldCity => 'Grad';

  @override
  String get fieldContactEmail => 'Kontakt e-pošta';

  @override
  String get fieldCost => 'Cijena';

  @override
  String get fieldCountryIso => 'Država (ISO, npr. US)';

  @override
  String get fieldCreated => 'Stvoreno';

  @override
  String get fieldDescription => 'Opis';

  @override
  String get fieldInsuredAmount => 'Osigurani iznos (USD)';

  @override
  String get fieldLastUpdated => 'Zadnje ažuriranje';

  @override
  String get fieldName => 'Ime';

  @override
  String get fieldPickupWindow => 'Razdoblje preuzimanja';

  @override
  String get fieldPostcode => 'Poštanski broj';

  @override
  String get fieldProvider => 'Pružatelj';

  @override
  String get fieldReference => 'Referenca';

  @override
  String get fieldRefundStatus => 'Povrat novca';

  @override
  String get fieldService => 'Usluga';

  @override
  String get fieldStateRegion => 'Savezna država / regija';

  @override
  String get fieldStatus => 'Status';

  @override
  String get fieldStreet => 'Ulica';

  @override
  String get fieldTrackingCode => 'Broj za praćenje';

  @override
  String get fieldType => 'Vrsta';

  @override
  String get filterCarrierHeading => 'Dostavljač';

  @override
  String get filterHideDelivered => 'Sakrij dostavljene';

  @override
  String get filterReset => 'Poništi filtre';

  @override
  String get filterStatusHeading => 'Status';

  @override
  String get filterTooltip => 'Filtriraj';

  @override
  String get historyEmpty => 'Još nema pošiljaka.';

  @override
  String htsCopied(String code) {
    return 'Kopirano $code';
  }

  @override
  String get htsCopyTooltip => 'Kopiraj kod';

  @override
  String get htsDisclaimer =>
      'Referentna pretraga iz U.S. International Trade Commission. Za ispravno razvrstavanje odgovoran je pošiljatelj.';

  @override
  String get htsNoResults => 'Nema odgovarajućih carinskih oznaka.';

  @override
  String get htsPrompt => 'Pretražite carinsku oznaku iznad.';

  @override
  String htsRateGeneral(String rate) {
    return 'Opća $rate';
  }

  @override
  String htsRateOther(String rate) {
    return 'Ostalo $rate';
  }

  @override
  String htsRateSpecial(String rate) {
    return 'Posebna $rate';
  }

  @override
  String get htsSearchButton => 'Pretraži';

  @override
  String get htsSearchHint => 'npr. bakrena žica';

  @override
  String get htsSearchLabel => 'Pretraži carinske oznake';

  @override
  String htsUnavailable(int code) {
    return 'Carinska usluga nije dostupna (greška $code). Pokušajte ponovno.';
  }

  @override
  String get insuranceAmountRange =>
      'Osigurani iznos mora biti između 0,01 i 5.000 USD.';

  @override
  String get insuranceBuy => 'Kupi osiguranje';

  @override
  String get insuranceEmpty => 'Još nema polica.';

  @override
  String get insuranceFromAddress => 'Adresa pošiljatelja';

  @override
  String get insuranceNotEnabled =>
      'Ovaj EasyPost račun nema omogućeno samostalno osiguranje. Zatražite od EasyPost podrške da ga omogući ili dodajte osiguranje pri kupnji naljepnice.';

  @override
  String get insuranceStatusCancelled => 'Otkazano';

  @override
  String get insuranceStatusFailed => 'Neuspjelo';

  @override
  String get insuranceStatusNew => 'Novo';

  @override
  String get insuranceStatusPending => 'Na čekanju';

  @override
  String get insuranceStatusPurchased => 'Kupljeno';

  @override
  String get insuranceToAddress => 'Adresa primatelja';

  @override
  String get manifestBarcodeHeading => 'Skenirajte pri preuzimanju';

  @override
  String get manifestBarcodeTip =>
      'Pokažite ovaj crtični kod vozaču kako bi ga mogao skenirati.';

  @override
  String get manifestFieldAddress => 'Adresa polazišta';

  @override
  String get manifestNoTrackingCodes => 'Nema brojeva za praćenje';

  @override
  String get manifestShipmentPlural => 'pošiljki';

  @override
  String get manifestShipmentSingular => 'pošiljka';

  @override
  String get manifestStatusCreated => 'Izrađeno';

  @override
  String get manifestStatusCreating => 'Izrada…';

  @override
  String get manifestStatusFailed => 'Neuspjelo';

  @override
  String get manifestTrackingCodesHeading => 'Brojevi za praćenje';

  @override
  String get manifestsEmpty => 'Još nema manifesta.';

  @override
  String get navClaims => 'Zahtjevi';

  @override
  String get navHistory => 'Povijest';

  @override
  String get navHts => 'HTS pretraga';

  @override
  String get navInsurance => 'Osiguranje';

  @override
  String get navManifests => 'Manifesti';

  @override
  String get navPickups => 'Preuzimanja';

  @override
  String get navRefunds => 'Povrati novca';

  @override
  String get navReports => 'Izvještaji';

  @override
  String get navSectionManage => 'Praćenje i upravljanje';

  @override
  String get navSectionShipping => 'Shipping';

  @override
  String get navSectionTools => 'Alati';

  @override
  String get navTracking => 'Praćenje';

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
  String get pairAction => 'Upari';

  @override
  String get pairEnterReviewCode => 'Umjesto toga unesite kod za recenziju';

  @override
  String get pairInstructions =>
      'Otvorite Easy-Post Desktop, odaberite „Uparivanje mobilne aplikacije” i skenirajte prikazani QR kod.';

  @override
  String get pairReviewCodeHint => 'Kod za recenziju';

  @override
  String get pairReviewDialogTitle => 'Unesite kod za recenziju';

  @override
  String get pairTitle => 'Upari s računalom';

  @override
  String get pairingLostAction => 'Ponovno upari';

  @override
  String get pairingLostBody =>
      'Njegov pristup je opozvan ili više ne odgovara računalu. Ponovno ga uparite da biste vidjeli svoje pošiljke.';

  @override
  String get pairingLostTitle => 'Ovaj telefon više nije uparen';

  @override
  String pickupCancelBody(String id) {
    return 'Otkazati preuzimanje $id? Ovo se ne može poništiti.';
  }

  @override
  String get pickupCancelConfirm => 'Otkaži preuzimanje';

  @override
  String get pickupCancelDone => 'Preuzimanje je otkazano.';

  @override
  String get pickupCancelTitle => 'Otkazati preuzimanje?';

  @override
  String get pickupKeep => 'Zadrži';

  @override
  String get pickupStatusCanceled => 'Otkazano';

  @override
  String get pickupStatusScheduled => 'Zakazano';

  @override
  String get pickupsEmpty => 'Još nije zakazano nijedno preuzimanje.';

  @override
  String get refundStatusRefunded => 'Vraćeno';

  @override
  String get refundStatusRejected => 'Odbijeno';

  @override
  String get refundStatusSubmitted => 'Poslano';

  @override
  String get refundsEmpty => 'Još nije zatražen nijedan povrat novca.';

  @override
  String get reportsByCarrier => 'Po dostavljaču';

  @override
  String reportsCarrierShipments(int count) {
    return 'Pošiljke: $count';
  }

  @override
  String get reportsEmpty => 'Još nema kupljenih pošiljaka za izvještaj.';

  @override
  String get reportsRefundsPending => 'Povrati na čekanju';

  @override
  String get reportsShipments => 'Pošiljke';

  @override
  String get reportsTotalSpend => 'Ukupna potrošnja';

  @override
  String get searchHint => 'Pretraži';

  @override
  String get searchNoResults => 'Nema rezultata za vaše pretraživanje.';

  @override
  String get sortByCarrier => 'Razvrstaj po dostavljaču';

  @override
  String get sortByCode => 'Razvrstaj po broju za praćenje';

  @override
  String get sortByStatus => 'Razvrstaj po statusu';

  @override
  String get sortByUpdated => 'Razvrstaj po nedavnom ažuriranju';

  @override
  String get sortTooltip => 'Razvrstaj';

  @override
  String get statusAvailableForPickup => 'Spremno za preuzimanje';

  @override
  String get statusCancelled => 'Otkazano';

  @override
  String get statusDelivered => 'Dostavljeno';

  @override
  String get statusError => 'Greška';

  @override
  String get statusFailure => 'Neuspjelo';

  @override
  String get statusInTransit => 'U prijevozu';

  @override
  String get statusOutForDelivery => 'Na dostavi';

  @override
  String get statusPreTransit => 'Prije prijevoza';

  @override
  String get statusReturnToSender => 'Vraćeno pošiljatelju';

  @override
  String get statusUnknown => 'Nepoznato';

  @override
  String get trackersEmpty => 'Još se ne prati nijedna pošiljka.';

  @override
  String get trackersNoMatch => 'Ništa ne odgovara trenutnim filtrima.';

  @override
  String trackersShowing(int shown, int total) {
    return 'Prikazano $shown od $total';
  }

  @override
  String get unpairRevokeQueued =>
      'Uređaj je odspojen. Poslužitelj nije dostupan pa će pristup ovog telefona biti opozvan čim ponovno bude na mreži.';

  @override
  String get validationDescribeIssue => 'Opišite problem';

  @override
  String get validationEnterAmount => 'Unesite iznos';

  @override
  String get validationEnterEmail => 'Unesite e-poštu';

  @override
  String get validationRequired => 'Obavezno';
}
