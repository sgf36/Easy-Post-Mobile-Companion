// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get actionCancel => 'रद्द करें';

  @override
  String get appTitle => 'Easy-Post Mobile Companion';

  @override
  String get carrierUnknown => 'अज्ञात कैरियर';

  @override
  String get carrierUnknownShort => 'अज्ञात';

  @override
  String get claimAttachmentNote =>
      'क्षति और चोरी के दावों के लिए प्रमाण के तौर पर फ़ोटो या चालान आवश्यक है। इन्हें डेस्कटॉप ऐप से दर्ज करें, जहाँ दस्तावेज़ संलग्न किए जा सकते हैं।';

  @override
  String get claimAttachmentSnack =>
      'क्षति और चोरी के दावों के लिए प्रमाण आवश्यक है, जिसे केवल डेस्कटॉप ऐप में संलग्न किया जा सकता है। हानि का दावा यहाँ दर्ज किया जा सकता है।';

  @override
  String get claimStatusApproved => 'स्वीकृत';

  @override
  String get claimStatusApprovedPartial => 'आंशिक रूप से स्वीकृत';

  @override
  String get claimStatusCancelled => 'रद्द';

  @override
  String get claimStatusInReview => 'समीक्षाधीन';

  @override
  String get claimStatusNeedsAction => 'कार्रवाई आवश्यक';

  @override
  String get claimStatusRejected => 'अस्वीकृत';

  @override
  String get claimStatusSubmitted => 'सबमिट किया गया';

  @override
  String get claimSubmit => 'दावा भेजें';

  @override
  String get claimTypeDamage => 'क्षति';

  @override
  String get claimTypeLoss => 'हानि';

  @override
  String get claimTypeTheft => 'चोरी';

  @override
  String get claimsEmpty => 'अभी तक कोई दावा दर्ज नहीं।';

  @override
  String get claimsFile => 'दावा दर्ज करें';

  @override
  String createdLabel(String date) {
    return 'बनाया गया $date';
  }

  @override
  String get detailClaim => 'दावा';

  @override
  String detailEstimatedDelivery(String date) {
    return 'अनुमानित डिलीवरी $date';
  }

  @override
  String get detailHistoryHeading => 'इतिहास';

  @override
  String get detailInsurancePolicy => 'बीमा पॉलिसी';

  @override
  String get detailManifest => 'मैनिफ़ेस्ट';

  @override
  String get detailMapUnavailable =>
      'इन स्थानों के लिए मानचित्र उपलब्ध नहीं है।';

  @override
  String get detailNoScanHistory => 'अभी तक कोई स्कैन रिकॉर्ड नहीं।';

  @override
  String get detailNothingFurther => 'कोई अतिरिक्त विवरण नहीं।';

  @override
  String get detailPickup => 'पिकअप';

  @override
  String get detailRefund => 'रिफ़ंड अनुरोध';

  @override
  String get detailShipment => 'शिपमेंट';

  @override
  String detailViewOn(String name) {
    return '$name पर देखें';
  }

  @override
  String get detailSignature => 'हस्ताक्षर';

  @override
  String get detailDeliveryPhoto => 'डिलीवरी की फ़ोटो';

  @override
  String get detailEvidenceGone => 'यह चित्र अब उपलब्ध नहीं है।';

  @override
  String detailSignedBy(String name) {
    return '$name द्वारा हस्ताक्षरित';
  }

  @override
  String get drawerUnpair => 'इस डिवाइस का युग्मन हटाएँ';

  @override
  String get errorForbidden => 'यह क्रिया ऐप से अनुमत नहीं है।';

  @override
  String get errorNotPaired =>
      'यह डिवाइस अब युग्मित नहीं है। डेस्कटॉप से दोबारा जोड़ें।';

  @override
  String get errorNotPairedShort => 'यह डिवाइस अब युग्मित नहीं है।';

  @override
  String get errorPairingCodeInvalid =>
      'यह युग्मन कोड अमान्य है या समाप्त हो चुका है। डेस्कटॉप पर नया कोड बनाएँ।';

  @override
  String errorRequestFailed(int code) {
    return 'अनुरोध विफल (त्रुटि $code)।';
  }

  @override
  String get errorReviewCodeRejected => 'यह समीक्षा कोड स्वीकार नहीं किया गया।';

  @override
  String get errorUnexpectedPairingResponse =>
      'युग्मन सेवा से अप्रत्याशित प्रतिक्रिया।';

  @override
  String etaLabel(String date) {
    return 'अनु. $date';
  }

  @override
  String get fieldAmount => 'राशि';

  @override
  String get fieldAmountUsd => 'राशि (USD)';

  @override
  String get fieldCarrier => 'वाहक';

  @override
  String get fieldCarrierHint => 'कैरियर (जैसे USPS)';

  @override
  String get fieldCity => 'शहर';

  @override
  String get fieldContactEmail => 'संपर्क ईमेल';

  @override
  String get fieldCost => 'लागत';

  @override
  String get fieldCountryIso => 'देश (ISO, जैसे US)';

  @override
  String get fieldCreated => 'बनाया गया';

  @override
  String get fieldDescription => 'विवरण';

  @override
  String get fieldInsuredAmount => 'बीमित राशि (USD)';

  @override
  String get fieldLastUpdated => 'अंतिम अपडेट';

  @override
  String get fieldName => 'नाम';

  @override
  String get fieldPickupWindow => 'पिकअप अवधि';

  @override
  String get fieldPostcode => 'डाक कोड';

  @override
  String get fieldProvider => 'प्रदाता';

  @override
  String get fieldReference => 'संदर्भ';

  @override
  String get fieldRefundStatus => 'रिफ़ंड';

  @override
  String get fieldService => 'सेवा';

  @override
  String get fieldStateRegion => 'राज्य / क्षेत्र';

  @override
  String get fieldStatus => 'स्थिति';

  @override
  String get fieldStreet => 'सड़क';

  @override
  String get fieldTrackingCode => 'ट्रैकिंग कोड';

  @override
  String get fieldType => 'प्रकार';

  @override
  String get filterCarrierHeading => 'कैरियर';

  @override
  String get filterHideDelivered => 'वितरित छिपाएँ';

  @override
  String get filterReset => 'फ़िल्टर रीसेट करें';

  @override
  String get filterStatusHeading => 'स्थिति';

  @override
  String get filterTooltip => 'फ़िल्टर';

  @override
  String get historyEmpty => 'अभी तक कोई शिपमेंट नहीं।';

  @override
  String htsCopied(String code) {
    return '$code कॉपी किया गया';
  }

  @override
  String get htsCopyTooltip => 'कोड कॉपी करें';

  @override
  String get htsDisclaimer =>
      'U.S. International Trade Commission से संदर्भ खोज। सही वर्गीकरण की ज़िम्मेदारी शिपर की रहती है।';

  @override
  String get htsNoResults => 'कोई मेल खाता टैरिफ कोड नहीं।';

  @override
  String get htsPrompt => 'ऊपर टैरिफ कोड खोजें।';

  @override
  String htsRateGeneral(String rate) {
    return 'सामान्य $rate';
  }

  @override
  String htsRateOther(String rate) {
    return 'अन्य $rate';
  }

  @override
  String htsRateSpecial(String rate) {
    return 'विशेष $rate';
  }

  @override
  String get htsSearchButton => 'खोजें';

  @override
  String get htsSearchHint => 'जैसे तांबे का तार';

  @override
  String get htsSearchLabel => 'टैरिफ कोड खोजें';

  @override
  String htsUnavailable(int code) {
    return 'टैरिफ सेवा उपलब्ध नहीं है (त्रुटि $code)। कृपया पुनः प्रयास करें।';
  }

  @override
  String get insuranceAmountRange =>
      'बीमित राशि 0.01 और 5,000 USD के बीच होनी चाहिए।';

  @override
  String get insuranceBuy => 'बीमा खरीदें';

  @override
  String get insuranceEmpty => 'अभी तक कोई बीमा पॉलिसी नहीं।';

  @override
  String get insuranceFromAddress => 'प्रेषक का पता';

  @override
  String get insuranceNotEnabled =>
      'यह EasyPost खाता स्वतंत्र बीमा के लिए सक्षम नहीं है। EasyPost सहायता से इसे सक्षम कराने को कहें, या लेबल खरीदते समय बीमा जोड़ें।';

  @override
  String get insuranceStatusCancelled => 'रद्द';

  @override
  String get insuranceStatusFailed => 'विफल';

  @override
  String get insuranceStatusNew => 'नया';

  @override
  String get insuranceStatusPending => 'लंबित';

  @override
  String get insuranceStatusPurchased => 'खरीदा गया';

  @override
  String get insuranceToAddress => 'प्राप्तकर्ता का पता';

  @override
  String get manifestBarcodeHeading => 'संग्रह के समय स्कैन करें';

  @override
  String get manifestBarcodeTip =>
      'यह बारकोड पिकअप ड्राइवर को दिखाएँ ताकि वे इसे स्कैन कर सकें।';

  @override
  String get manifestFieldAddress => 'प्रेषण का पता';

  @override
  String get manifestNoTrackingCodes => 'कोई ट्रैकिंग कोड नहीं';

  @override
  String get manifestShipmentPlural => 'शिपमेंट';

  @override
  String get manifestShipmentSingular => 'शिपमेंट';

  @override
  String get manifestStatusCreated => 'बनाया गया';

  @override
  String get manifestStatusCreating => 'बनाया जा रहा है…';

  @override
  String get manifestStatusFailed => 'विफल';

  @override
  String get manifestTrackingCodesHeading => 'ट्रैकिंग कोड';

  @override
  String get manifestsEmpty => 'अभी तक कोई मैनिफ़ेस्ट नहीं।';

  @override
  String get navClaims => 'दावे';

  @override
  String get navHistory => 'इतिहास';

  @override
  String get navHts => 'HTS खोज';

  @override
  String get navInsurance => 'बीमा';

  @override
  String get navManifests => 'मैनिफ़ेस्ट';

  @override
  String get navPickups => 'पिकअप';

  @override
  String get navRefunds => 'रिफ़ंड';

  @override
  String get navReports => 'रिपोर्ट';

  @override
  String get navSectionManage => 'ट्रैकिंग और प्रबंधन';

  @override
  String get navSectionShipping => 'Shipping';

  @override
  String get navSectionTools => 'उपकरण';

  @override
  String get navTracking => 'ट्रैकिंग';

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
  String get pairAction => 'जोड़ें';

  @override
  String get pairEnterReviewCode => 'इसके बजाय समीक्षा कोड दर्ज करें';

  @override
  String get pairInstructions =>
      'Easy-Post Desktop खोलें, «मोबाइल ऐप जोड़ें» चुनें और वहाँ दिखाया गया QR कोड स्कैन करें।';

  @override
  String get pairReviewCodeHint => 'समीक्षा कोड';

  @override
  String get pairReviewDialogTitle => 'समीक्षा कोड दर्ज करें';

  @override
  String get pairTitle => 'डेस्कटॉप से जोड़ें';

  @override
  String get pairingLostAction => 'दोबारा जोड़ें';

  @override
  String get pairingLostBody =>
      'इसकी पहुँच रद्द कर दी गई है या यह अब डेस्कटॉप से मेल नहीं खाती। अपनी शिपमेंट देखने के लिए इसे दोबारा जोड़ें।';

  @override
  String get pairingLostTitle => 'यह फ़ोन अब युग्मित नहीं है';

  @override
  String pickupCancelBody(String id) {
    return 'पिकअप $id रद्द करें? इसे पूर्ववत नहीं किया जा सकता।';
  }

  @override
  String get pickupCancelConfirm => 'पिकअप रद्द करें';

  @override
  String get pickupCancelDone => 'पिकअप रद्द कर दिया गया।';

  @override
  String get pickupCancelTitle => 'पिकअप रद्द करें?';

  @override
  String get pickupKeep => 'रहने दें';

  @override
  String get pickupStatusCanceled => 'रद्द';

  @override
  String get pickupStatusScheduled => 'निर्धारित';

  @override
  String get pickupsEmpty => 'अभी तक कोई पिकअप निर्धारित नहीं।';

  @override
  String get refundStatusRefunded => 'रिफ़ंड हो गया';

  @override
  String get refundStatusRejected => 'अस्वीकृत';

  @override
  String get refundStatusSubmitted => 'सबमिट किया गया';

  @override
  String get refundsEmpty => 'अभी तक कोई रिफ़ंड नहीं मांगा गया है।';

  @override
  String get reportsByCarrier => 'कैरियर के अनुसार';

  @override
  String reportsCarrierShipments(int count) {
    return 'शिपमेंट: $count';
  }

  @override
  String get reportsEmpty =>
      'रिपोर्ट के लिए अभी तक कोई खरीदा गया शिपमेंट नहीं।';

  @override
  String get reportsRefundsPending => 'लंबित रिफ़ंड';

  @override
  String get reportsShipments => 'शिपमेंट';

  @override
  String get reportsTotalSpend => 'कुल खर्च';

  @override
  String get searchHint => 'खोजें';

  @override
  String get searchNoResults => 'आपकी खोज से कोई परिणाम मेल नहीं खाता।';

  @override
  String get sortByCarrier => 'कैरियर के अनुसार क्रमबद्ध करें';

  @override
  String get sortByCode => 'ट्रैकिंग कोड के अनुसार क्रमबद्ध करें';

  @override
  String get sortByStatus => 'स्थिति के अनुसार क्रमबद्ध करें';

  @override
  String get sortByUpdated => 'हाल की अपडेट के अनुसार क्रमबद्ध करें';

  @override
  String get sortTooltip => 'क्रमबद्ध करें';

  @override
  String get statusAvailableForPickup => 'पिकअप के लिए उपलब्ध';

  @override
  String get statusCancelled => 'रद्द';

  @override
  String get statusDelivered => 'वितरित';

  @override
  String get statusError => 'त्रुटि';

  @override
  String get statusFailure => 'विफल';

  @override
  String get statusInTransit => 'रास्ते में';

  @override
  String get statusOutForDelivery => 'डिलीवरी के लिए निकला';

  @override
  String get statusPreTransit => 'परिवहन से पहले';

  @override
  String get statusReturnToSender => 'प्रेषक को वापस';

  @override
  String get statusUnknown => 'अज्ञात';

  @override
  String get trackersEmpty =>
      'अभी तक किसी शिपमेंट को ट्रैक नहीं किया जा रहा है।';

  @override
  String get trackersNoMatch => 'वर्तमान फ़िल्टर से कुछ भी मेल नहीं खाता।';

  @override
  String trackersShowing(int shown, int total) {
    return '$total में से $shown दिखाए जा रहे हैं';
  }

  @override
  String get unpairRevokeQueued =>
      'युग्मन हटा दिया गया। सर्वर तक पहुँचा नहीं जा सका, इसलिए ऑनलाइन वापस आते ही इस फ़ोन की पहुँच रद्द कर दी जाएगी।';

  @override
  String get validationDescribeIssue => 'समस्या का वर्णन करें';

  @override
  String get validationEnterAmount => 'राशि दर्ज करें';

  @override
  String get validationEnterEmail => 'ईमेल दर्ज करें';

  @override
  String get validationRequired => 'आवश्यक';
}
