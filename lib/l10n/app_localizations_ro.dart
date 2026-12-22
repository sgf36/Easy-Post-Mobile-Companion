// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get actionCancel => 'Anulează';

  @override
  String get appTitle => 'Easy-Post Mobile Companion';

  @override
  String get carrierUnknown => 'Curier necunoscut';

  @override
  String get carrierUnknownShort => 'Necunoscut';

  @override
  String get claimAttachmentNote =>
      'Reclamațiile pentru deteriorare și furt necesită o fotografie sau o factură ca dovadă. Depune-le din aplicația desktop, unde se pot atașa documente.';

  @override
  String get claimAttachmentSnack =>
      'Reclamațiile pentru deteriorare și furt necesită o dovadă, care poate fi atașată doar în aplicația desktop. O reclamație pentru pierdere poate fi depusă aici.';

  @override
  String get claimStatusApproved => 'Aprobată';

  @override
  String get claimStatusApprovedPartial => 'Aprobată parțial';

  @override
  String get claimStatusCancelled => 'Anulată';

  @override
  String get claimStatusInReview => 'În analiză';

  @override
  String get claimStatusNeedsAction => 'Acțiune necesară';

  @override
  String get claimStatusRejected => 'Respinsă';

  @override
  String get claimStatusSubmitted => 'Trimisă';

  @override
  String get claimSubmit => 'Trimite reclamația';

  @override
  String get claimTypeDamage => 'Deteriorare';

  @override
  String get claimTypeLoss => 'Pierdere';

  @override
  String get claimTypeTheft => 'Furt';

  @override
  String get claimsEmpty => 'Încă nu există reclamații.';

  @override
  String get claimsFile => 'Depune o reclamație';

  @override
  String createdLabel(String date) {
    return 'Creat $date';
  }

  @override
  String get detailClaim => 'Reclamație';

  @override
  String detailEstimatedDelivery(String date) {
    return 'Livrare estimată $date';
  }

  @override
  String get detailHistoryHeading => 'Istoric';

  @override
  String get detailInsurancePolicy => 'Poliță de asigurare';

  @override
  String get detailManifest => 'Manifest';

  @override
  String get detailMapUnavailable =>
      'Harta nu este disponibilă pentru aceste locații.';

  @override
  String get detailNoScanHistory => 'Încă nu există scanări.';

  @override
  String get detailNothingFurther => 'Nu există alte detalii.';

  @override
  String get detailPickup => 'Ridicare';

  @override
  String get detailRefund => 'Cerere de rambursare';

  @override
  String get detailShipment => 'Expediere';

  @override
  String detailViewOn(String name) {
    return 'Vezi pe $name';
  }

  @override
  String get detailSignature => 'Semnătură';

  @override
  String get detailDeliveryPhoto => 'Fotografie de livrare';

  @override
  String get detailEvidenceGone => 'Această imagine nu mai este disponibilă.';

  @override
  String detailSignedBy(String name) {
    return 'Semnat de $name';
  }

  @override
  String get drawerUnpair => 'Deconectează acest dispozitiv';

  @override
  String get errorForbidden => 'Această acțiune nu este permisă din aplicație.';

  @override
  String get errorNotPaired =>
      'Acest dispozitiv nu mai este asociat. Asociază-l din nou de pe desktop.';

  @override
  String get errorNotPairedShort => 'Acest dispozitiv nu mai este asociat.';

  @override
  String get errorPairingCodeInvalid =>
      'Acest cod de asociere este invalid sau a expirat. Generează unul nou pe desktop.';

  @override
  String errorRequestFailed(int code) {
    return 'Cererea a eșuat (eroare $code).';
  }

  @override
  String get errorReviewCodeRejected =>
      'Acest cod de evaluare nu a fost acceptat.';

  @override
  String get errorUnexpectedPairingResponse =>
      'Răspuns neașteptat de la serviciul de asociere.';

  @override
  String etaLabel(String date) {
    return 'Est. $date';
  }

  @override
  String get fieldAmount => 'Sumă';

  @override
  String get fieldAmountUsd => 'Sumă (USD)';

  @override
  String get fieldCarrier => 'Curier';

  @override
  String get fieldCarrierHint => 'Curier (ex. USPS)';

  @override
  String get fieldCity => 'Oraș';

  @override
  String get fieldContactEmail => 'E-mail de contact';

  @override
  String get fieldCost => 'Cost';

  @override
  String get fieldCountryIso => 'Țară (ISO, ex. US)';

  @override
  String get fieldCreated => 'Creat';

  @override
  String get fieldDescription => 'Descriere';

  @override
  String get fieldInsuredAmount => 'Sumă asigurată (USD)';

  @override
  String get fieldLastUpdated => 'Ultima actualizare';

  @override
  String get fieldName => 'Nume';

  @override
  String get fieldPickupWindow => 'Interval de ridicare';

  @override
  String get fieldPostcode => 'Cod poștal';

  @override
  String get fieldProvider => 'Furnizor';

  @override
  String get fieldReference => 'Referință';

  @override
  String get fieldRefundStatus => 'Rambursare';

  @override
  String get fieldService => 'Serviciu';

  @override
  String get fieldStateRegion => 'Stat / regiune';

  @override
  String get fieldStatus => 'Stare';

  @override
  String get fieldStreet => 'Stradă';

  @override
  String get fieldTrackingCode => 'Cod de urmărire';

  @override
  String get fieldType => 'Tip';

  @override
  String get filterCarrierHeading => 'Curier';

  @override
  String get filterHideDelivered => 'Ascunde livrările finalizate';

  @override
  String get filterReset => 'Resetează filtrele';

  @override
  String get filterStatusHeading => 'Stare';

  @override
  String get filterTooltip => 'Filtrare';

  @override
  String get historyEmpty => 'Încă nu există expedieri.';

  @override
  String htsCopied(String code) {
    return '$code copiat';
  }

  @override
  String get htsCopyTooltip => 'Copiază codul';

  @override
  String get htsDisclaimer =>
      'Căutare de referință de la U.S. International Trade Commission. Clasificarea corectă rămâne responsabilitatea expeditorului.';

  @override
  String get htsNoResults => 'Niciun cod tarifar corespunzător.';

  @override
  String get htsPrompt => 'Caută un cod tarifar mai sus.';

  @override
  String htsRateGeneral(String rate) {
    return 'General $rate';
  }

  @override
  String htsRateOther(String rate) {
    return 'Altul $rate';
  }

  @override
  String htsRateSpecial(String rate) {
    return 'Special $rate';
  }

  @override
  String get htsSearchButton => 'Caută';

  @override
  String get htsSearchHint => 'ex. sârmă de cupru';

  @override
  String get htsSearchLabel => 'Caută coduri tarifare';

  @override
  String htsUnavailable(int code) {
    return 'Serviciul tarifar este indisponibil (eroare $code). Încearcă din nou.';
  }

  @override
  String get insuranceAmountRange =>
      'Suma asigurată trebuie să fie între 0,01 și 5.000 USD.';

  @override
  String get insuranceBuy => 'Achiziționează asigurare';

  @override
  String get insuranceEmpty => 'Încă nu există polițe.';

  @override
  String get insuranceFromAddress => 'Adresa expeditorului';

  @override
  String get insuranceNotEnabled =>
      'Acest cont EasyPost nu are activată asigurarea independentă. Cere asistenței EasyPost să o activeze sau adaugă asigurarea la cumpărarea etichetei.';

  @override
  String get insuranceStatusCancelled => 'Anulată';

  @override
  String get insuranceStatusFailed => 'Eșuată';

  @override
  String get insuranceStatusNew => 'Nouă';

  @override
  String get insuranceStatusPending => 'În așteptare';

  @override
  String get insuranceStatusPurchased => 'Cumpărată';

  @override
  String get insuranceToAddress => 'Adresa destinatarului';

  @override
  String get manifestBarcodeHeading => 'Scanați la colectare';

  @override
  String get manifestBarcodeTip =>
      'Arătați acest cod de bare șoferului pentru a-l putea scana.';

  @override
  String get manifestFieldAddress => 'Adresa de origine';

  @override
  String get manifestNoTrackingCodes => 'Nu există coduri de urmărire';

  @override
  String get manifestShipmentPlural => 'expedieri';

  @override
  String get manifestShipmentSingular => 'expediere';

  @override
  String get manifestStatusCreated => 'Creat';

  @override
  String get manifestStatusCreating => 'Se creează…';

  @override
  String get manifestStatusFailed => 'Eșuat';

  @override
  String get manifestTrackingCodesHeading => 'Coduri de urmărire';

  @override
  String get manifestsEmpty => 'Niciun manifest încă.';

  @override
  String get navClaims => 'Reclamații';

  @override
  String get navHistory => 'Istoric';

  @override
  String get navHts => 'Căutare HTS';

  @override
  String get navInsurance => 'Asigurare';

  @override
  String get navManifests => 'Manifeste';

  @override
  String get navPickups => 'Ridicări';

  @override
  String get navRefunds => 'Rambursări';

  @override
  String get navReports => 'Rapoarte';

  @override
  String get navSectionManage => 'Urmărire și gestionare';

  @override
  String get navSectionShipping => 'Shipping';

  @override
  String get navSectionTools => 'Instrumente';

  @override
  String get navTracking => 'Urmărire';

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
  String get pairAction => 'Asociază';

  @override
  String get pairEnterReviewCode => 'Introdu în schimb un cod de evaluare';

  @override
  String get pairInstructions =>
      'Deschide Easy-Post Desktop, alege „Asociere aplicație mobilă” și scanează codul QR afișat acolo.';

  @override
  String get pairReviewCodeHint => 'Cod de evaluare';

  @override
  String get pairReviewDialogTitle => 'Introdu codul de evaluare';

  @override
  String get pairTitle => 'Asociază cu desktopul';

  @override
  String get pairingLostAction => 'Asociază din nou';

  @override
  String get pairingLostBody =>
      'Accesul său a fost revocat sau nu mai corespunde cu desktopul. Asociază-l din nou pentru a-ți vedea expedierile.';

  @override
  String get pairingLostTitle => 'Acest telefon nu mai este asociat';

  @override
  String pickupCancelBody(String id) {
    return 'Anulezi ridicarea $id? Această acțiune nu poate fi anulată.';
  }

  @override
  String get pickupCancelConfirm => 'Anulează ridicarea';

  @override
  String get pickupCancelDone => 'Ridicarea a fost anulată.';

  @override
  String get pickupCancelTitle => 'Anulezi ridicarea?';

  @override
  String get pickupKeep => 'Păstrează';

  @override
  String get pickupStatusCanceled => 'Anulată';

  @override
  String get pickupStatusScheduled => 'Programată';

  @override
  String get pickupsEmpty => 'Nu este programată încă nicio ridicare.';

  @override
  String get refundStatusRefunded => 'Rambursată';

  @override
  String get refundStatusRejected => 'Respinsă';

  @override
  String get refundStatusSubmitted => 'Trimisă';

  @override
  String get refundsEmpty => 'Nu a fost solicitată încă nicio rambursare.';

  @override
  String get reportsByCarrier => 'Pe curier';

  @override
  String reportsCarrierShipments(int count) {
    return 'Expedieri: $count';
  }

  @override
  String get reportsEmpty => 'Încă nu există expedieri cumpărate de raportat.';

  @override
  String get reportsRefundsPending => 'Rambursări în așteptare';

  @override
  String get reportsShipments => 'Expedieri';

  @override
  String get reportsTotalSpend => 'Cheltuieli totale';

  @override
  String get searchHint => 'Caută';

  @override
  String get searchNoResults => 'Niciun rezultat nu corespunde căutării.';

  @override
  String get sortByCarrier => 'Sortează după curier';

  @override
  String get sortByCode => 'Sortează după codul de urmărire';

  @override
  String get sortByStatus => 'Sortează după stare';

  @override
  String get sortByUpdated => 'Sortează după actualizare recentă';

  @override
  String get sortTooltip => 'Sortare';

  @override
  String get statusAvailableForPickup => 'Disponibil pentru ridicare';

  @override
  String get statusCancelled => 'Anulat';

  @override
  String get statusDelivered => 'Livrat';

  @override
  String get statusError => 'Eroare';

  @override
  String get statusFailure => 'Eșuat';

  @override
  String get statusInTransit => 'În tranzit';

  @override
  String get statusOutForDelivery => 'Ieșit pentru livrare';

  @override
  String get statusPreTransit => 'Înainte de transport';

  @override
  String get statusReturnToSender => 'Returnat expeditorului';

  @override
  String get statusUnknown => 'Necunoscut';

  @override
  String get trackersEmpty => 'Nu se urmărește încă niciun colet.';

  @override
  String get trackersNoMatch => 'Nimic nu corespunde filtrelor curente.';

  @override
  String trackersShowing(int shown, int total) {
    return 'Se afișează $shown din $total';
  }

  @override
  String get unpairRevokeQueued =>
      'Dispozitiv deconectat. Serverul nu a putut fi contactat, așa că accesul acestui telefon va fi revocat imediat ce revine online.';

  @override
  String get validationDescribeIssue => 'Descrie problema';

  @override
  String get validationEnterAmount => 'Introdu o sumă';

  @override
  String get validationEnterEmail => 'Introdu un e-mail';

  @override
  String get validationRequired => 'Obligatoriu';
}
