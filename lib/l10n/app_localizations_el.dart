// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get actionCancel => 'Ακύρωση';

  @override
  String get appTitle => 'Easy-Post Mobile Companion';

  @override
  String get carrierUnknown => 'Άγνωστος μεταφορέας';

  @override
  String get carrierUnknownShort => 'Άγνωστο';

  @override
  String get claimAttachmentNote =>
      'Τα αιτήματα για ζημιά και κλοπή απαιτούν φωτογραφία ή τιμολόγιο ως δικαιολογητικό. Υποβάλετέ τα από την εφαρμογή υπολογιστή, όπου μπορούν να επισυναφθούν έγγραφα.';

  @override
  String get claimAttachmentSnack =>
      'Τα αιτήματα για ζημιά και κλοπή απαιτούν δικαιολογητικό, το οποίο επισυνάπτεται μόνο από την εφαρμογή υπολογιστή. Αίτημα για απώλεια μπορεί να υποβληθεί εδώ.';

  @override
  String get claimStatusApproved => 'Εγκρίθηκε';

  @override
  String get claimStatusApprovedPartial => 'Εγκρίθηκε μερικώς';

  @override
  String get claimStatusCancelled => 'Ακυρώθηκε';

  @override
  String get claimStatusInReview => 'Υπό εξέταση';

  @override
  String get claimStatusNeedsAction => 'Απαιτείται ενέργεια';

  @override
  String get claimStatusRejected => 'Απορρίφθηκε';

  @override
  String get claimStatusSubmitted => 'Υποβλήθηκε';

  @override
  String get claimSubmit => 'Αποστολή αιτήματος';

  @override
  String get claimTypeDamage => 'Ζημιά';

  @override
  String get claimTypeLoss => 'Απώλεια';

  @override
  String get claimTypeTheft => 'Κλοπή';

  @override
  String get claimsEmpty => 'Δεν υπάρχουν ακόμη αιτήματα.';

  @override
  String get claimsFile => 'Υποβολή αιτήματος';

  @override
  String createdLabel(String date) {
    return 'Δημιουργήθηκε $date';
  }

  @override
  String get detailClaim => 'Απαίτηση';

  @override
  String detailEstimatedDelivery(String date) {
    return 'Εκτιμώμενη παράδοση $date';
  }

  @override
  String get detailHistoryHeading => 'Ιστορικό';

  @override
  String get detailInsurancePolicy => 'Ασφαλιστήριο';

  @override
  String get detailManifest => 'Δηλωτικό';

  @override
  String get detailMapUnavailable =>
      'Ο χάρτης δεν είναι διαθέσιμος για αυτές τις τοποθεσίες.';

  @override
  String get detailNoScanHistory => 'Δεν υπάρχουν ακόμη σαρώσεις.';

  @override
  String get detailNothingFurther => 'Δεν υπάρχουν περισσότερες λεπτομέρειες.';

  @override
  String get detailPickup => 'Παραλαβή';

  @override
  String get detailRefund => 'Αίτημα επιστροφής χρημάτων';

  @override
  String get detailShipment => 'Αποστολή';

  @override
  String detailViewOn(String name) {
    return 'Προβολή στο $name';
  }

  @override
  String get detailSignature => 'Υπογραφή';

  @override
  String get detailDeliveryPhoto => 'Φωτογραφία παράδοσης';

  @override
  String get detailEvidenceGone => 'Αυτή η εικόνα δεν είναι πλέον διαθέσιμη.';

  @override
  String detailSignedBy(String name) {
    return 'Υπογραφή από $name';
  }

  @override
  String get drawerUnpair => 'Αποσύνδεση αυτής της συσκευής';

  @override
  String get errorForbidden =>
      'Αυτή η ενέργεια δεν επιτρέπεται από την εφαρμογή.';

  @override
  String get errorNotPaired =>
      'Αυτή η συσκευή δεν είναι πλέον συζευγμένη. Επαναλάβετε τη σύζευξη από τον υπολογιστή.';

  @override
  String get errorNotPairedShort =>
      'Αυτή η συσκευή δεν είναι πλέον συζευγμένη.';

  @override
  String get errorPairingCodeInvalid =>
      'Αυτός ο κωδικός σύζευξης δεν είναι έγκυρος ή έχει λήξει. Δημιουργήστε νέον στον υπολογιστή.';

  @override
  String errorRequestFailed(int code) {
    return 'Το αίτημα απέτυχε (σφάλμα $code).';
  }

  @override
  String get errorReviewCodeRejected =>
      'Αυτός ο κωδικός αξιολόγησης δεν έγινε δεκτός.';

  @override
  String get errorUnexpectedPairingResponse =>
      'Μη αναμενόμενη απάντηση από την υπηρεσία σύζευξης.';

  @override
  String etaLabel(String date) {
    return 'Εκτ. $date';
  }

  @override
  String get fieldAmount => 'Ποσό';

  @override
  String get fieldAmountUsd => 'Ποσό (USD)';

  @override
  String get fieldCarrier => 'Μεταφορέας';

  @override
  String get fieldCarrierHint => 'Μεταφορέας (π.χ. USPS)';

  @override
  String get fieldCity => 'Πόλη';

  @override
  String get fieldContactEmail => 'Email επικοινωνίας';

  @override
  String get fieldCost => 'Κόστος';

  @override
  String get fieldCountryIso => 'Χώρα (ISO, π.χ. US)';

  @override
  String get fieldCreated => 'Δημιουργήθηκε';

  @override
  String get fieldDescription => 'Περιγραφή';

  @override
  String get fieldInsuredAmount => 'Ασφαλισμένο ποσό (USD)';

  @override
  String get fieldLastUpdated => 'Τελευταία ενημέρωση';

  @override
  String get fieldName => 'Όνομα';

  @override
  String get fieldPickupWindow => 'Χρονικό παράθυρο παραλαβής';

  @override
  String get fieldPostcode => 'Ταχυδρομικός κώδικας';

  @override
  String get fieldProvider => 'Πάροχος';

  @override
  String get fieldReference => 'Αναφορά';

  @override
  String get fieldRefundStatus => 'Επιστροφή χρημάτων';

  @override
  String get fieldService => 'Υπηρεσία';

  @override
  String get fieldStateRegion => 'Πολιτεία / περιφέρεια';

  @override
  String get fieldStatus => 'Κατάσταση';

  @override
  String get fieldStreet => 'Οδός';

  @override
  String get fieldTrackingCode => 'Κωδικός παρακολούθησης';

  @override
  String get fieldType => 'Τύπος';

  @override
  String get filterCarrierHeading => 'Μεταφορέας';

  @override
  String get filterHideDelivered => 'Απόκρυψη παραδομένων';

  @override
  String get filterReset => 'Επαναφορά φίλτρων';

  @override
  String get filterStatusHeading => 'Κατάσταση';

  @override
  String get filterTooltip => 'Φίλτρο';

  @override
  String get historyEmpty => 'Δεν υπάρχουν ακόμη αποστολές.';

  @override
  String htsCopied(String code) {
    return 'Αντιγράφηκε $code';
  }

  @override
  String get htsCopyTooltip => 'Αντιγραφή κωδικού';

  @override
  String get htsDisclaimer =>
      'Αναζήτηση αναφοράς από την U.S. International Trade Commission. Η σωστή κατάταξη παραμένει ευθύνη του αποστολέα.';

  @override
  String get htsNoResults => 'Δεν βρέθηκαν αντίστοιχοι δασμολογικοί κωδικοί.';

  @override
  String get htsPrompt => 'Αναζητήστε έναν δασμολογικό κωδικό παραπάνω.';

  @override
  String htsRateGeneral(String rate) {
    return 'Γενικός $rate';
  }

  @override
  String htsRateOther(String rate) {
    return 'Άλλος $rate';
  }

  @override
  String htsRateSpecial(String rate) {
    return 'Ειδικός $rate';
  }

  @override
  String get htsSearchButton => 'Αναζήτηση';

  @override
  String get htsSearchHint => 'π.χ. χάλκινο σύρμα';

  @override
  String get htsSearchLabel => 'Αναζήτηση δασμολογικών κωδικών';

  @override
  String htsUnavailable(int code) {
    return 'Η δασμολογική υπηρεσία δεν είναι διαθέσιμη (σφάλμα $code). Δοκιμάστε ξανά.';
  }

  @override
  String get insuranceAmountRange =>
      'Το ασφαλισμένο ποσό πρέπει να είναι μεταξύ 0,01 και 5.000 USD.';

  @override
  String get insuranceBuy => 'Αγορά ασφάλισης';

  @override
  String get insuranceEmpty => 'Δεν υπάρχουν ακόμη ασφαλιστήρια.';

  @override
  String get insuranceFromAddress => 'Διεύθυνση αποστολέα';

  @override
  String get insuranceNotEnabled =>
      'Αυτός ο λογαριασμός EasyPost δεν είναι ενεργοποιημένος για ανεξάρτητη ασφάλιση. Ζητήστε από την υποστήριξη EasyPost να την ενεργοποιήσει ή προσθέστε ασφάλιση κατά την αγορά της ετικέτας.';

  @override
  String get insuranceStatusCancelled => 'Ακυρώθηκε';

  @override
  String get insuranceStatusFailed => 'Απέτυχε';

  @override
  String get insuranceStatusNew => 'Νέα';

  @override
  String get insuranceStatusPending => 'Σε εκκρεμότητα';

  @override
  String get insuranceStatusPurchased => 'Αγοράστηκε';

  @override
  String get insuranceToAddress => 'Διεύθυνση παραλήπτη';

  @override
  String get manifestBarcodeHeading => 'Σάρωση κατά την παραλαβή';

  @override
  String get manifestBarcodeTip =>
      'Δείξτε αυτόν τον γραμμωτό κώδικα στον οδηγό για να τον σαρώσει.';

  @override
  String get manifestFieldAddress => 'Διεύθυνση αποστολής';

  @override
  String get manifestNoTrackingCodes => 'Δεν υπάρχουν κωδικοί παρακολούθησης';

  @override
  String get manifestShipmentPlural => 'αποστολές';

  @override
  String get manifestShipmentSingular => 'αποστολή';

  @override
  String get manifestStatusCreated => 'Δημιουργήθηκε';

  @override
  String get manifestStatusCreating => 'Δημιουργείται…';

  @override
  String get manifestStatusFailed => 'Απέτυχε';

  @override
  String get manifestTrackingCodesHeading => 'Κωδικοί παρακολούθησης';

  @override
  String get manifestsEmpty => 'Δεν υπάρχουν δηλωτικά.';

  @override
  String get navClaims => 'Αιτήματα αποζημίωσης';

  @override
  String get navHistory => 'Ιστορικό';

  @override
  String get navHts => 'Αναζήτηση HTS';

  @override
  String get navInsurance => 'Ασφάλιση';

  @override
  String get navManifests => 'Δηλωτικά';

  @override
  String get navPickups => 'Παραλαβές';

  @override
  String get navRefunds => 'Επιστροφές χρημάτων';

  @override
  String get navReports => 'Αναφορές';

  @override
  String get navSectionManage => 'Παρακολούθηση και διαχείριση';

  @override
  String get navSectionShipping => 'Shipping';

  @override
  String get navSectionTools => 'Εργαλεία';

  @override
  String get navTracking => 'Παρακολούθηση';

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
  String get pairAction => 'Σύζευξη';

  @override
  String get pairEnterReviewCode => 'Εισαγωγή κωδικού αξιολόγησης';

  @override
  String get pairInstructions =>
      'Ανοίξτε το Easy-Post Desktop, επιλέξτε «Σύζευξη εφαρμογής κινητού» και σαρώστε τον κωδικό QR που εμφανίζεται.';

  @override
  String get pairReviewCodeHint => 'Κωδικός αξιολόγησης';

  @override
  String get pairReviewDialogTitle => 'Εισαγωγή κωδικού αξιολόγησης';

  @override
  String get pairTitle => 'Σύζευξη με τον υπολογιστή';

  @override
  String get pairingLostAction => 'Νέα σύζευξη';

  @override
  String get pairingLostBody =>
      'Η πρόσβασή του ανακλήθηκε ή δεν αντιστοιχεί πλέον στον υπολογιστή. Επαναλάβετε τη σύζευξη για να δείτε τις αποστολές σας.';

  @override
  String get pairingLostTitle => 'Αυτό το τηλέφωνο δεν είναι πλέον συζευγμένο';

  @override
  String pickupCancelBody(String id) {
    return 'Ακύρωση της παραλαβής $id; Η ενέργεια δεν αναιρείται.';
  }

  @override
  String get pickupCancelConfirm => 'Ακύρωση παραλαβής';

  @override
  String get pickupCancelDone => 'Η παραλαβή ακυρώθηκε.';

  @override
  String get pickupCancelTitle => 'Ακύρωση παραλαβής;';

  @override
  String get pickupKeep => 'Διατήρηση';

  @override
  String get pickupStatusCanceled => 'Ακυρωμένη';

  @override
  String get pickupStatusScheduled => 'Προγραμματισμένη';

  @override
  String get pickupsEmpty => 'Δεν έχει προγραμματιστεί ακόμη καμία παραλαβή.';

  @override
  String get refundStatusRefunded => 'Επιστράφηκε';

  @override
  String get refundStatusRejected => 'Απορρίφθηκε';

  @override
  String get refundStatusSubmitted => 'Υποβλήθηκε';

  @override
  String get refundsEmpty => 'Δεν έχει ζητηθεί ακόμη καμία επιστροφή χρημάτων.';

  @override
  String get reportsByCarrier => 'Ανά μεταφορέα';

  @override
  String reportsCarrierShipments(int count) {
    return 'Αποστολές: $count';
  }

  @override
  String get reportsEmpty =>
      'Δεν υπάρχουν ακόμη αγορασμένες αποστολές για αναφορά.';

  @override
  String get reportsRefundsPending => 'Εκκρεμείς επιστροφές χρημάτων';

  @override
  String get reportsShipments => 'Αποστολές';

  @override
  String get reportsTotalSpend => 'Συνολικές δαπάνες';

  @override
  String get searchHint => 'Αναζήτηση';

  @override
  String get searchNoResults => 'Κανένα αποτέλεσμα για την αναζήτησή σας.';

  @override
  String get sortByCarrier => 'Ταξινόμηση κατά μεταφορέα';

  @override
  String get sortByCode => 'Ταξινόμηση κατά κωδικό παρακολούθησης';

  @override
  String get sortByStatus => 'Ταξινόμηση κατά κατάσταση';

  @override
  String get sortByUpdated => 'Ταξινόμηση κατά πρόσφατη ενημέρωση';

  @override
  String get sortTooltip => 'Ταξινόμηση';

  @override
  String get statusAvailableForPickup => 'Διαθέσιμο για παραλαβή';

  @override
  String get statusCancelled => 'Ακυρώθηκε';

  @override
  String get statusDelivered => 'Παραδόθηκε';

  @override
  String get statusError => 'Σφάλμα';

  @override
  String get statusFailure => 'Απέτυχε';

  @override
  String get statusInTransit => 'Σε μεταφορά';

  @override
  String get statusOutForDelivery => 'Προς παράδοση';

  @override
  String get statusPreTransit => 'Πριν τη μεταφορά';

  @override
  String get statusReturnToSender => 'Επιστροφή στον αποστολέα';

  @override
  String get statusUnknown => 'Άγνωστο';

  @override
  String get trackersEmpty => 'Δεν παρακολουθείται ακόμη καμία αποστολή.';

  @override
  String get trackersNoMatch => 'Τίποτα δεν ταιριάζει στα τρέχοντα φίλτρα.';

  @override
  String trackersShowing(int shown, int total) {
    return 'Εμφανίζονται $shown από $total';
  }

  @override
  String get unpairRevokeQueued =>
      'Η σύζευξη καταργήθηκε. Ο διακομιστής δεν ήταν προσβάσιμος, οπότε η πρόσβαση αυτού του τηλεφώνου θα ανακληθεί μόλις συνδεθεί ξανά στο διαδίκτυο.';

  @override
  String get validationDescribeIssue => 'Περιγράψτε το πρόβλημα';

  @override
  String get validationEnterAmount => 'Εισαγάγετε ποσό';

  @override
  String get validationEnterEmail => 'Εισαγάγετε email';

  @override
  String get validationRequired => 'Απαιτείται';
}
