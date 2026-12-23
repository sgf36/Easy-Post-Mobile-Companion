// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get actionCancel => 'إلغاء';

  @override
  String get appTitle => 'Easy-Post Mobile Companion';

  @override
  String get carrierUnknown => 'شركة شحن غير معروفة';

  @override
  String get carrierUnknownShort => 'غير معروف';

  @override
  String get claimAttachmentNote =>
      'تتطلب مطالبات التلف والسرقة صورة أو فاتورة كمستند داعم. قدِّمها من تطبيق سطح المكتب حيث يمكن إرفاق المستندات.';

  @override
  String get claimAttachmentSnack =>
      'تتطلب مطالبات التلف والسرقة مستندًا داعمًا لا يمكن إرفاقه إلا من تطبيق سطح المكتب. أما مطالبة الفقدان فيمكن تقديمها هنا.';

  @override
  String get claimStatusApproved => 'تمت الموافقة';

  @override
  String get claimStatusApprovedPartial => 'تمت الموافقة جزئيًا';

  @override
  String get claimStatusCancelled => 'ملغاة';

  @override
  String get claimStatusInReview => 'قيد المراجعة';

  @override
  String get claimStatusNeedsAction => 'مطلوب إجراء';

  @override
  String get claimStatusRejected => 'مرفوضة';

  @override
  String get claimStatusSubmitted => 'تم الإرسال';

  @override
  String get claimSubmit => 'إرسال المطالبة';

  @override
  String get claimTypeDamage => 'تلف';

  @override
  String get claimTypeLoss => 'فقدان';

  @override
  String get claimTypeTheft => 'سرقة';

  @override
  String get claimsEmpty => 'لا توجد مطالبات بعد.';

  @override
  String get claimsFile => 'تقديم مطالبة';

  @override
  String createdLabel(String date) {
    return 'أُنشئ $date';
  }

  @override
  String get detailClaim => 'مطالبة';

  @override
  String detailEstimatedDelivery(String date) {
    return 'التسليم المقدر $date';
  }

  @override
  String get detailHistoryHeading => 'السجل';

  @override
  String get detailInsurancePolicy => 'وثيقة التأمين';

  @override
  String get detailManifest => 'بيان';

  @override
  String get detailMapUnavailable => 'الخريطة غير متاحة لهذه المواقع.';

  @override
  String get detailNoScanHistory => 'لا توجد عمليات مسح بعد.';

  @override
  String get detailNothingFurther => 'لا توجد تفاصيل إضافية.';

  @override
  String get detailPickup => 'استلام';

  @override
  String get detailRefund => 'طلب استرداد';

  @override
  String get detailShipment => 'شحنة';

  @override
  String detailViewOn(String name) {
    return 'العرض على $name';
  }

  @override
  String get detailSignature => 'التوقيع';

  @override
  String get detailDeliveryPhoto => 'صورة التسليم';

  @override
  String get detailEvidenceGone => 'لم تعد هذه الصورة متاحة.';

  @override
  String detailSignedBy(String name) {
    return 'وقّع بالاستلام $name';
  }

  @override
  String get drawerUnpair => 'إلغاء إقران هذا الجهاز';

  @override
  String get errorForbidden => 'هذا الإجراء غير مسموح به من التطبيق.';

  @override
  String get errorNotPaired =>
      'لم يعد هذا الجهاز مقترنًا. أعد الإقران من سطح المكتب.';

  @override
  String get errorNotPairedShort => 'لم يعد هذا الجهاز مقترنًا.';

  @override
  String get errorPairingCodeInvalid =>
      'رمز الإقران هذا غير صالح أو منتهي الصلاحية. أنشئ رمزًا جديدًا على سطح المكتب.';

  @override
  String errorRequestFailed(int code) {
    return 'فشل الطلب (خطأ $code).';
  }

  @override
  String get errorReviewCodeRejected => 'لم يتم قبول رمز المراجعة هذا.';

  @override
  String get errorUnexpectedPairingResponse =>
      'استجابة غير متوقعة من خدمة الإقران.';

  @override
  String etaLabel(String date) {
    return 'متوقع $date';
  }

  @override
  String get fieldAmount => 'المبلغ';

  @override
  String get fieldAmountUsd => 'المبلغ (دولار أمريكي)';

  @override
  String get fieldCarrier => 'شركة الشحن';

  @override
  String get fieldCarrierHint => 'شركة الشحن (مثل USPS)';

  @override
  String get fieldCity => 'المدينة';

  @override
  String get fieldContactEmail => 'البريد الإلكتروني للتواصل';

  @override
  String get fieldCost => 'التكلفة';

  @override
  String get fieldCountryIso => 'الدولة (ISO، مثل US)';

  @override
  String get fieldCreated => 'تاريخ الإنشاء';

  @override
  String get fieldDescription => 'الوصف';

  @override
  String get fieldInsuredAmount => 'قيمة التأمين (دولار أمريكي)';

  @override
  String get fieldLastUpdated => 'آخر تحديث';

  @override
  String get fieldName => 'الاسم';

  @override
  String get fieldPickupWindow => 'نافذة الاستلام';

  @override
  String get fieldPostcode => 'الرمز البريدي';

  @override
  String get fieldProvider => 'مزود الخدمة';

  @override
  String get fieldReference => 'المرجع';

  @override
  String get fieldRefundStatus => 'الاسترداد';

  @override
  String get fieldService => 'الخدمة';

  @override
  String get fieldStateRegion => 'الولاية / المنطقة';

  @override
  String get fieldStatus => 'الحالة';

  @override
  String get fieldStreet => 'الشارع';

  @override
  String get fieldTrackingCode => 'رقم التتبع';

  @override
  String get fieldType => 'النوع';

  @override
  String get filterCarrierHeading => 'شركة الشحن';

  @override
  String get filterHideDelivered => 'إخفاء المسلَّمة';

  @override
  String get filterReset => 'إعادة ضبط التصفية';

  @override
  String get filterStatusHeading => 'الحالة';

  @override
  String get filterTooltip => 'تصفية';

  @override
  String get historyEmpty => 'لا توجد شحنات بعد.';

  @override
  String htsCopied(String code) {
    return 'تم نسخ $code';
  }

  @override
  String get htsCopyTooltip => 'نسخ الرمز';

  @override
  String get htsDisclaimer =>
      'بحث مرجعي من U.S. International Trade Commission. يظل التصنيف الصحيح مسؤولية الشاحن.';

  @override
  String get htsNoResults => 'لا توجد رموز تعريفة جمركية مطابقة.';

  @override
  String get htsPrompt => 'ابحث عن رمز تعريفة جمركية أعلاه.';

  @override
  String htsRateGeneral(String rate) {
    return 'عام $rate';
  }

  @override
  String htsRateOther(String rate) {
    return 'أخرى $rate';
  }

  @override
  String htsRateSpecial(String rate) {
    return 'خاص $rate';
  }

  @override
  String get htsSearchButton => 'بحث';

  @override
  String get htsSearchHint => 'مثل سلك نحاسي';

  @override
  String get htsSearchLabel => 'البحث عن رموز التعريفة الجمركية';

  @override
  String htsUnavailable(int code) {
    return 'خدمة التعريفة الجمركية غير متاحة (خطأ $code). يُرجى المحاولة مرة أخرى.';
  }

  @override
  String get insuranceAmountRange =>
      'يجب أن تتراوح قيمة التأمين بين 0.01 و5000 دولار أمريكي.';

  @override
  String get insuranceBuy => 'شراء التأمين';

  @override
  String get insuranceEmpty => 'لا توجد وثائق تأمين بعد.';

  @override
  String get insuranceFromAddress => 'عنوان المرسِل';

  @override
  String get insuranceNotEnabled =>
      'حساب EasyPost هذا غير مفعَّل للتأمين المستقل. اطلب من دعم EasyPost تفعيله، أو أضف التأمين عند شراء الملصق.';

  @override
  String get insuranceStatusCancelled => 'ملغى';

  @override
  String get insuranceStatusFailed => 'فشل';

  @override
  String get insuranceStatusNew => 'جديد';

  @override
  String get insuranceStatusPending => 'قيد الانتظار';

  @override
  String get insuranceStatusPurchased => 'تم الشراء';

  @override
  String get insuranceToAddress => 'عنوان المستلِم';

  @override
  String get manifestBarcodeHeading => 'مسح عند الاستلام';

  @override
  String get manifestBarcodeTip =>
      'اعرض هذا الباركود لسائق الاستلام ليتمكن من مسحه.';

  @override
  String get manifestFieldAddress => 'عنوان المصدر';

  @override
  String get manifestNoTrackingCodes => 'لا توجد أرقام تتبع';

  @override
  String get manifestShipmentPlural => 'شحنات';

  @override
  String get manifestShipmentSingular => 'شحنة';

  @override
  String get manifestStatusCreated => 'تم الإنشاء';

  @override
  String get manifestStatusCreating => 'جارٍ الإنشاء…';

  @override
  String get manifestStatusFailed => 'فشل';

  @override
  String get manifestTrackingCodesHeading => 'أرقام التتبع';

  @override
  String get manifestsEmpty => 'لا توجد بيانات بعد.';

  @override
  String get navClaims => 'المطالبات';

  @override
  String get navHistory => 'السجل';

  @override
  String get navHts => 'بحث HTS';

  @override
  String get navInsurance => 'التأمين';

  @override
  String get navManifests => 'البيانات';

  @override
  String get navPickups => 'الاستلام';

  @override
  String get navRefunds => 'المبالغ المستردة';

  @override
  String get navReports => 'التقارير';

  @override
  String get navSectionManage => 'التتبع والإدارة';

  @override
  String get navSectionShipping => 'Shipping';

  @override
  String get navSectionTools => 'الأدوات';

  @override
  String get navTracking => 'التتبع';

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
  String get pairAction => 'إقران';

  @override
  String get pairEnterReviewCode => 'إدخال رمز المراجعة بدلاً من ذلك';

  @override
  String get pairInstructions =>
      'افتح Easy-Post Desktop، واختر «إقران التطبيق المحمول»، ثم امسح رمز QR المعروض هناك.';

  @override
  String get pairReviewCodeHint => 'رمز المراجعة';

  @override
  String get pairReviewDialogTitle => 'إدخال رمز المراجعة';

  @override
  String get pairTitle => 'الإقران مع سطح المكتب';

  @override
  String get pairingLostAction => 'إعادة الإقران';

  @override
  String get pairingLostBody =>
      'أُلغي وصوله أو لم يعد يطابق تطبيق سطح المكتب. أعد إقرانه لعرض شحناتك.';

  @override
  String get pairingLostTitle => 'لم يعد هذا الهاتف مقترنًا';

  @override
  String pickupCancelBody(String id) {
    return 'إلغاء الاستلام $id؟ لا يمكن التراجع عن ذلك.';
  }

  @override
  String get pickupCancelConfirm => 'إلغاء الاستلام';

  @override
  String get pickupCancelDone => 'تم إلغاء الاستلام.';

  @override
  String get pickupCancelTitle => 'إلغاء الاستلام؟';

  @override
  String get pickupKeep => 'الإبقاء عليه';

  @override
  String get pickupStatusCanceled => 'ملغى';

  @override
  String get pickupStatusScheduled => 'مجدول';

  @override
  String get pickupsEmpty => 'لا توجد عمليات استلام مجدولة بعد.';

  @override
  String get refundStatusRefunded => 'تم الاسترداد';

  @override
  String get refundStatusRejected => 'مرفوض';

  @override
  String get refundStatusSubmitted => 'تم الإرسال';

  @override
  String get refundsEmpty => 'لم يتم طلب أي مبالغ مستردة بعد.';

  @override
  String get reportsByCarrier => 'حسب شركة الشحن';

  @override
  String reportsCarrierShipments(int count) {
    return 'الشحنات: $count';
  }

  @override
  String get reportsEmpty => 'لا توجد شحنات مشتراة لعرضها في التقرير بعد.';

  @override
  String get reportsRefundsPending => 'استردادات قيد الانتظار';

  @override
  String get reportsShipments => 'الشحنات';

  @override
  String get reportsTotalSpend => 'إجمالي الإنفاق';

  @override
  String get searchHint => 'بحث';

  @override
  String get searchNoResults => 'لا توجد نتائج مطابقة لبحثك.';

  @override
  String get sortByCarrier => 'الترتيب حسب شركة الشحن';

  @override
  String get sortByCode => 'الترتيب حسب رقم التتبع';

  @override
  String get sortByStatus => 'الترتيب حسب الحالة';

  @override
  String get sortByUpdated => 'الترتيب حسب آخر تحديث';

  @override
  String get sortTooltip => 'ترتيب';

  @override
  String get statusAvailableForPickup => 'جاهز للاستلام';

  @override
  String get statusCancelled => 'ملغى';

  @override
  String get statusDelivered => 'تم التسليم';

  @override
  String get statusError => 'خطأ';

  @override
  String get statusFailure => 'فشل';

  @override
  String get statusInTransit => 'قيد الشحن';

  @override
  String get statusOutForDelivery => 'خارج للتسليم';

  @override
  String get statusPreTransit => 'قبل الشحن';

  @override
  String get statusReturnToSender => 'إرجاع إلى المرسل';

  @override
  String get statusUnknown => 'غير معروف';

  @override
  String get trackersEmpty => 'لا توجد شحنات متتبَّعة بعد.';

  @override
  String get trackersNoMatch => 'لا شيء يطابق عوامل التصفية الحالية.';

  @override
  String trackersShowing(int shown, int total) {
    return 'عرض $shown من $total';
  }

  @override
  String get unpairRevokeQueued =>
      'تم إلغاء الإقران. تعذّر الوصول إلى الخادم، لذا سيُلغى وصول هذا الهاتف فور عودته إلى الاتصال بالإنترنت.';

  @override
  String get validationDescribeIssue => 'صف المشكلة';

  @override
  String get validationEnterAmount => 'أدخل مبلغًا';

  @override
  String get validationEnterEmail => 'أدخل بريدًا إلكترونيًا';

  @override
  String get validationRequired => 'مطلوب';
}
