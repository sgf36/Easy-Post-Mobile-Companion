// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get actionCancel => 'ביטול';

  @override
  String get appTitle => 'Easy-Post Mobile Companion';

  @override
  String get carrierUnknown => 'חברת שילוח לא ידועה';

  @override
  String get carrierUnknownShort => 'לא ידוע';

  @override
  String get claimAttachmentNote =>
      'תביעות נזק וגניבה מחייבות תמונה או חשבונית כאסמכתה. יש להגיש אותן ביישום המחשב, שבו אפשר לצרף מסמכים.';

  @override
  String get claimAttachmentSnack =>
      'תביעות נזק וגניבה מחייבות אסמכתה, שניתן לצרף רק ביישום המחשב. תביעת אובדן אפשר להגיש כאן.';

  @override
  String get claimStatusApproved => 'אושרה';

  @override
  String get claimStatusApprovedPartial => 'אושרה חלקית';

  @override
  String get claimStatusCancelled => 'בוטלה';

  @override
  String get claimStatusInReview => 'בבדיקה';

  @override
  String get claimStatusNeedsAction => 'נדרשת פעולה';

  @override
  String get claimStatusRejected => 'נדחתה';

  @override
  String get claimStatusSubmitted => 'נשלחה';

  @override
  String get claimSubmit => 'שליחת התביעה';

  @override
  String get claimTypeDamage => 'נזק';

  @override
  String get claimTypeLoss => 'אובדן';

  @override
  String get claimTypeTheft => 'גניבה';

  @override
  String get claimsEmpty => 'אין עדיין תביעות.';

  @override
  String get claimsFile => 'הגשת תביעה';

  @override
  String createdLabel(String date) {
    return 'נוצר $date';
  }

  @override
  String get detailClaim => 'תביעה';

  @override
  String detailEstimatedDelivery(String date) {
    return 'אספקה משוערת $date';
  }

  @override
  String get detailHistoryHeading => 'היסטוריה';

  @override
  String get detailInsurancePolicy => 'פוליסת ביטוח';

  @override
  String get detailManifest => 'מניפסט';

  @override
  String get detailMapUnavailable => 'מפה אינה זמינה עבור מיקומים אלה.';

  @override
  String get detailNoScanHistory => 'אין עדיין סריקות.';

  @override
  String get detailNothingFurther => 'אין פרטים נוספים.';

  @override
  String get detailPickup => 'איסוף';

  @override
  String get detailRefund => 'בקשת החזר';

  @override
  String get detailShipment => 'משלוח';

  @override
  String detailViewOn(String name) {
    return 'הצגה באתר $name';
  }

  @override
  String get detailSignature => 'חתימה';

  @override
  String get detailDeliveryPhoto => 'תמונת מסירה';

  @override
  String get detailEvidenceGone => 'התמונה אינה זמינה עוד.';

  @override
  String detailSignedBy(String name) {
    return 'נחתם על ידי $name';
  }

  @override
  String get drawerUnpair => 'ביטול הצימוד של מכשיר זה';

  @override
  String get errorForbidden => 'פעולה זו אינה מותרת מהאפליקציה.';

  @override
  String get errorNotPaired =>
      'המכשיר אינו מצומד עוד. יש לצמד אותו מחדש מהמחשב.';

  @override
  String get errorNotPairedShort => 'המכשיר אינו מצומד עוד.';

  @override
  String get errorPairingCodeInvalid =>
      'קוד הצימוד אינו תקף או שפג תוקפו. יש להפיק קוד חדש במחשב.';

  @override
  String errorRequestFailed(int code) {
    return 'הבקשה נכשלה (שגיאה $code).';
  }

  @override
  String get errorReviewCodeRejected => 'קוד הבדיקה לא התקבל.';

  @override
  String get errorUnexpectedPairingResponse =>
      'תגובה בלתי צפויה משירות הצימוד.';

  @override
  String etaLabel(String date) {
    return 'צפוי $date';
  }

  @override
  String get fieldAmount => 'סכום';

  @override
  String get fieldAmountUsd => 'סכום (דולר ארה״ב)';

  @override
  String get fieldCarrier => 'מוביל';

  @override
  String get fieldCarrierHint => 'חברת שילוח (למשל USPS)';

  @override
  String get fieldCity => 'עיר';

  @override
  String get fieldContactEmail => 'אימייל ליצירת קשר';

  @override
  String get fieldCost => 'עלות';

  @override
  String get fieldCountryIso => 'ארץ (ISO, למשל US)';

  @override
  String get fieldCreated => 'נוצר';

  @override
  String get fieldDescription => 'תיאור';

  @override
  String get fieldInsuredAmount => 'סכום ביטוח (דולר ארה״ב)';

  @override
  String get fieldLastUpdated => 'עודכן לאחרונה';

  @override
  String get fieldName => 'שם';

  @override
  String get fieldPickupWindow => 'חלון איסוף';

  @override
  String get fieldPostcode => 'מיקוד';

  @override
  String get fieldProvider => 'ספק';

  @override
  String get fieldReference => 'אסמכתא';

  @override
  String get fieldRefundStatus => 'החזר';

  @override
  String get fieldService => 'שירות';

  @override
  String get fieldStateRegion => 'מדינה / אזור';

  @override
  String get fieldStatus => 'סטטוס';

  @override
  String get fieldStreet => 'רחוב';

  @override
  String get fieldTrackingCode => 'מספר מעקב';

  @override
  String get fieldType => 'סוג';

  @override
  String get filterCarrierHeading => 'חברת שילוח';

  @override
  String get filterHideDelivered => 'הסתרת משלוחים שנמסרו';

  @override
  String get filterReset => 'איפוס הסינון';

  @override
  String get filterStatusHeading => 'סטטוס';

  @override
  String get filterTooltip => 'סינון';

  @override
  String get historyEmpty => 'אין עדיין משלוחים.';

  @override
  String htsCopied(String code) {
    return '$code הועתק';
  }

  @override
  String get htsCopyTooltip => 'העתקת הקוד';

  @override
  String get htsDisclaimer =>
      'חיפוש עזר מתוך U.S. International Trade Commission. האחריות לסיווג הנכון נותרת על השולח.';

  @override
  String get htsNoResults => 'לא נמצאו קודי מכס מתאימים.';

  @override
  String get htsPrompt => 'יש לחפש קוד מכס למעלה.';

  @override
  String htsRateGeneral(String rate) {
    return 'כללי $rate';
  }

  @override
  String htsRateOther(String rate) {
    return 'אחר $rate';
  }

  @override
  String htsRateSpecial(String rate) {
    return 'מיוחד $rate';
  }

  @override
  String get htsSearchButton => 'חיפוש';

  @override
  String get htsSearchHint => 'למשל חוט נחושת';

  @override
  String get htsSearchLabel => 'חיפוש קודי מכס';

  @override
  String htsUnavailable(int code) {
    return 'שירות המכס אינו זמין (שגיאה $code). יש לנסות שוב.';
  }

  @override
  String get insuranceAmountRange =>
      'סכום הביטוח חייב להיות בין 0.01 ל‑5,000 דולר ארה״ב.';

  @override
  String get insuranceBuy => 'רכישת ביטוח';

  @override
  String get insuranceEmpty => 'אין עדיין פוליסות.';

  @override
  String get insuranceFromAddress => 'כתובת השולח';

  @override
  String get insuranceNotEnabled =>
      'חשבון EasyPost זה אינו מאושר לביטוח עצמאי. יש לבקש מהתמיכה של EasyPost להפעיל זאת, או להוסיף ביטוח בעת רכישת התווית.';

  @override
  String get insuranceStatusCancelled => 'בוטל';

  @override
  String get insuranceStatusFailed => 'נכשל';

  @override
  String get insuranceStatusNew => 'חדש';

  @override
  String get insuranceStatusPending => 'ממתין';

  @override
  String get insuranceStatusPurchased => 'נרכש';

  @override
  String get insuranceToAddress => 'כתובת הנמען';

  @override
  String get manifestBarcodeHeading => 'סריקה בעת האיסוף';

  @override
  String get manifestBarcodeTip =>
      'הציגו את הברקוד הזה לנהג האיסוף כדי שיוכל לסרוק אותו.';

  @override
  String get manifestFieldAddress => 'כתובת המוצא';

  @override
  String get manifestNoTrackingCodes => 'אין מספרי מעקב';

  @override
  String get manifestShipmentPlural => 'משלוחים';

  @override
  String get manifestShipmentSingular => 'משלוח';

  @override
  String get manifestStatusCreated => 'נוצר';

  @override
  String get manifestStatusCreating => 'בתהליך יצירה…';

  @override
  String get manifestStatusFailed => 'נכשל';

  @override
  String get manifestTrackingCodesHeading => 'מספרי מעקב';

  @override
  String get manifestsEmpty => 'אין מניפסטים עדיין.';

  @override
  String get navClaims => 'תביעות';

  @override
  String get navHistory => 'היסטוריה';

  @override
  String get navHts => 'חיפוש HTS';

  @override
  String get navInsurance => 'ביטוח';

  @override
  String get navManifests => 'מניפסטים';

  @override
  String get navPickups => 'איסופים';

  @override
  String get navRefunds => 'החזרים';

  @override
  String get navReports => 'דוחות';

  @override
  String get navSectionManage => 'מעקב וניהול';

  @override
  String get navSectionShipping => 'Shipping';

  @override
  String get navSectionTools => 'כלים';

  @override
  String get navTracking => 'מעקב';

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
  String get pairAction => 'צימוד';

  @override
  String get pairEnterReviewCode => 'הזנת קוד בדיקה במקום';

  @override
  String get pairInstructions =>
      'יש לפתוח את Easy-Post Desktop, לבחור «צימוד אפליקציית הנייד» ולסרוק את קוד ה‑QR המוצג שם.';

  @override
  String get pairReviewCodeHint => 'קוד בדיקה';

  @override
  String get pairReviewDialogTitle => 'הזנת קוד בדיקה';

  @override
  String get pairTitle => 'צימוד למחשב';

  @override
  String get pairingLostAction => 'צימוד מחדש';

  @override
  String get pairingLostBody =>
      'הגישה שלו בוטלה או שאינה תואמת עוד למחשב. יש לצמד אותו מחדש כדי לראות את המשלוחים.';

  @override
  String get pairingLostTitle => 'הטלפון הזה אינו מצומד עוד';

  @override
  String pickupCancelBody(String id) {
    return 'לבטל את האיסוף $id? לא ניתן לבטל פעולה זו.';
  }

  @override
  String get pickupCancelConfirm => 'ביטול האיסוף';

  @override
  String get pickupCancelDone => 'האיסוף בוטל.';

  @override
  String get pickupCancelTitle => 'לבטל את האיסוף?';

  @override
  String get pickupKeep => 'להשאיר';

  @override
  String get pickupStatusCanceled => 'בוטל';

  @override
  String get pickupStatusScheduled => 'מתוכנן';

  @override
  String get pickupsEmpty => 'לא נקבעו עדיין איסופים.';

  @override
  String get refundStatusRefunded => 'הוחזר';

  @override
  String get refundStatusRejected => 'נדחה';

  @override
  String get refundStatusSubmitted => 'נשלחה';

  @override
  String get refundsEmpty => 'עדיין לא התבקשו החזרים.';

  @override
  String get reportsByCarrier => 'לפי חברת שילוח';

  @override
  String reportsCarrierShipments(int count) {
    return 'משלוחים: $count';
  }

  @override
  String get reportsEmpty => 'אין עדיין משלוחים שנרכשו לדיווח.';

  @override
  String get reportsRefundsPending => 'החזרים ממתינים';

  @override
  String get reportsShipments => 'משלוחים';

  @override
  String get reportsTotalSpend => 'סך ההוצאות';

  @override
  String get searchHint => 'חיפוש';

  @override
  String get searchNoResults => 'אין תוצאות התואמות לחיפוש.';

  @override
  String get sortByCarrier => 'מיון לפי חברת שילוח';

  @override
  String get sortByCode => 'מיון לפי מספר מעקב';

  @override
  String get sortByStatus => 'מיון לפי סטטוס';

  @override
  String get sortByUpdated => 'מיון לפי עדכון אחרון';

  @override
  String get sortTooltip => 'מיון';

  @override
  String get statusAvailableForPickup => 'מוכן לאיסוף';

  @override
  String get statusCancelled => 'בוטל';

  @override
  String get statusDelivered => 'נמסר';

  @override
  String get statusError => 'שגיאה';

  @override
  String get statusFailure => 'נכשל';

  @override
  String get statusInTransit => 'בדרך';

  @override
  String get statusOutForDelivery => 'יצא למסירה';

  @override
  String get statusPreTransit => 'לפני משלוח';

  @override
  String get statusReturnToSender => 'הוחזר לשולח';

  @override
  String get statusUnknown => 'לא ידוע';

  @override
  String get trackersEmpty => 'עדיין לא נעקב אף משלוח.';

  @override
  String get trackersNoMatch => 'אין תוצאות לסינון הנוכחי.';

  @override
  String trackersShowing(int shown, int total) {
    return 'מוצגים $shown מתוך $total';
  }

  @override
  String get unpairRevokeQueued =>
      'הצימוד בוטל. לא ניתן היה להגיע לשרת, ולכן הגישה של הטלפון תבוטל ברגע שיחזור להיות מחובר.';

  @override
  String get validationDescribeIssue => 'יש לתאר את הבעיה';

  @override
  String get validationEnterAmount => 'יש להזין סכום';

  @override
  String get validationEnterEmail => 'יש להזין אימייל';

  @override
  String get validationRequired => 'שדה חובה';
}
