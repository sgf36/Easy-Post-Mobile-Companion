// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get actionCancel => 'ยกเลิก';

  @override
  String get appTitle => 'Easy-Post Mobile Companion';

  @override
  String get carrierUnknown => 'ไม่ทราบผู้ให้บริการขนส่ง';

  @override
  String get carrierUnknownShort => 'ไม่ทราบ';

  @override
  String get claimAttachmentNote =>
      'เคลมกรณีเสียหายและถูกขโมยต้องมีรูปถ่ายหรือใบแจ้งหนี้เป็นหลักฐาน โปรดยื่นผ่านแอปบนเดสก์ท็อปซึ่งแนบเอกสารได้';

  @override
  String get claimAttachmentSnack =>
      'เคลมกรณีเสียหายและถูกขโมยต้องมีหลักฐานซึ่งแนบได้เฉพาะในแอปบนเดสก์ท็อป ส่วนเคลมกรณีสูญหายยื่นที่นี่ได้';

  @override
  String get claimStatusApproved => 'อนุมัติแล้ว';

  @override
  String get claimStatusApprovedPartial => 'อนุมัติบางส่วน';

  @override
  String get claimStatusCancelled => 'ยกเลิกแล้ว';

  @override
  String get claimStatusInReview => 'กำลังตรวจสอบ';

  @override
  String get claimStatusNeedsAction => 'ต้องดำเนินการ';

  @override
  String get claimStatusRejected => 'ถูกปฏิเสธ';

  @override
  String get claimStatusSubmitted => 'ส่งแล้ว';

  @override
  String get claimSubmit => 'ส่งเคลม';

  @override
  String get claimTypeDamage => 'เสียหาย';

  @override
  String get claimTypeLoss => 'สูญหาย';

  @override
  String get claimTypeTheft => 'ถูกขโมย';

  @override
  String get claimsEmpty => 'ยังไม่มีการยื่นเคลม';

  @override
  String get claimsFile => 'ยื่นเคลม';

  @override
  String createdLabel(String date) {
    return 'สร้างเมื่อ $date';
  }

  @override
  String get detailClaim => 'การเรียกร้อง';

  @override
  String detailEstimatedDelivery(String date) {
    return 'กำหนดส่งโดยประมาณ $date';
  }

  @override
  String get detailHistoryHeading => 'ประวัติ';

  @override
  String get detailInsurancePolicy => 'กรมธรรม์ประกันภัย';

  @override
  String get detailManifest => 'ใบกำกับ';

  @override
  String get detailMapUnavailable => 'ไม่มีแผนที่สำหรับตำแหน่งเหล่านี้';

  @override
  String get detailNoScanHistory => 'ยังไม่มีข้อมูลการสแกน';

  @override
  String get detailNothingFurther => 'ไม่มีรายละเอียดเพิ่มเติม';

  @override
  String get detailPickup => 'การเข้ารับพัสดุ';

  @override
  String get detailRefund => 'คำขอคืนเงิน';

  @override
  String get detailShipment => 'การจัดส่ง';

  @override
  String detailViewOn(String name) {
    return 'ดูที่ $name';
  }

  @override
  String get detailSignature => 'ลายเซ็น';

  @override
  String get detailDeliveryPhoto => 'ภาพถ่ายการจัดส่ง';

  @override
  String get detailEvidenceGone => 'ภาพนี้ไม่สามารถดูได้อีกต่อไป';

  @override
  String detailSignedBy(String name) {
    return 'ผู้รับลงชื่อ $name';
  }

  @override
  String get drawerUnpair => 'ยกเลิกการจับคู่อุปกรณ์นี้';

  @override
  String get errorForbidden => 'ไม่อนุญาตให้ดำเนินการนี้จากแอป';

  @override
  String get errorNotPaired =>
      'อุปกรณ์นี้ไม่ได้จับคู่อีกต่อไป โปรดจับคู่ใหม่จากเดสก์ท็อป';

  @override
  String get errorNotPairedShort => 'อุปกรณ์นี้ไม่ได้จับคู่อีกต่อไป';

  @override
  String get errorPairingCodeInvalid =>
      'รหัสจับคู่นี้ไม่ถูกต้องหรือหมดอายุแล้ว โปรดสร้างรหัสใหม่บนเดสก์ท็อป';

  @override
  String errorRequestFailed(int code) {
    return 'คำขอล้มเหลว (ข้อผิดพลาด $code)';
  }

  @override
  String get errorReviewCodeRejected =>
      'รหัสสำหรับผู้ตรวจสอบนี้ไม่ได้รับการยอมรับ';

  @override
  String get errorUnexpectedPairingResponse =>
      'การตอบกลับที่ไม่คาดคิดจากบริการจับคู่';

  @override
  String etaLabel(String date) {
    return 'คาดว่า $date';
  }

  @override
  String get fieldAmount => 'จำนวนเงิน';

  @override
  String get fieldAmountUsd => 'จำนวนเงิน (USD)';

  @override
  String get fieldCarrier => 'ผู้ให้บริการขนส่ง';

  @override
  String get fieldCarrierHint => 'ผู้ให้บริการขนส่ง (เช่น USPS)';

  @override
  String get fieldCity => 'เมือง';

  @override
  String get fieldContactEmail => 'อีเมลติดต่อ';

  @override
  String get fieldCost => 'ค่าใช้จ่าย';

  @override
  String get fieldCountryIso => 'ประเทศ (ISO เช่น US)';

  @override
  String get fieldCreated => 'สร้างเมื่อ';

  @override
  String get fieldDescription => 'รายละเอียด';

  @override
  String get fieldInsuredAmount => 'มูลค่าเอาประกัน (USD)';

  @override
  String get fieldLastUpdated => 'อัปเดตล่าสุด';

  @override
  String get fieldName => 'ชื่อ';

  @override
  String get fieldPickupWindow => 'ช่วงเวลาเข้ารับพัสดุ';

  @override
  String get fieldPostcode => 'รหัสไปรษณีย์';

  @override
  String get fieldProvider => 'ผู้ให้บริการ';

  @override
  String get fieldReference => 'หมายเลขอ้างอิง';

  @override
  String get fieldRefundStatus => 'การคืนเงิน';

  @override
  String get fieldService => 'บริการ';

  @override
  String get fieldStateRegion => 'รัฐ / ภูมิภาค';

  @override
  String get fieldStatus => 'สถานะ';

  @override
  String get fieldStreet => 'ถนน';

  @override
  String get fieldTrackingCode => 'เลขพัสดุ';

  @override
  String get fieldType => 'ประเภท';

  @override
  String get filterCarrierHeading => 'ผู้ให้บริการขนส่ง';

  @override
  String get filterHideDelivered => 'ซ่อนรายการที่จัดส่งแล้ว';

  @override
  String get filterReset => 'ล้างตัวกรอง';

  @override
  String get filterStatusHeading => 'สถานะ';

  @override
  String get filterTooltip => 'ตัวกรอง';

  @override
  String get historyEmpty => 'ยังไม่มีพัสดุ';

  @override
  String htsCopied(String code) {
    return 'คัดลอก $code แล้ว';
  }

  @override
  String get htsCopyTooltip => 'คัดลอกรหัส';

  @override
  String get htsDisclaimer =>
      'ข้อมูลอ้างอิงจาก U.S. International Trade Commission การจัดประเภทที่ถูกต้องยังคงเป็นความรับผิดชอบของผู้ส่ง';

  @override
  String get htsNoResults => 'ไม่พบรหัสพิกัดศุลกากรที่ตรงกัน';

  @override
  String get htsPrompt => 'ค้นหารหัสพิกัดศุลกากรด้านบน';

  @override
  String htsRateGeneral(String rate) {
    return 'ทั่วไป $rate';
  }

  @override
  String htsRateOther(String rate) {
    return 'อื่น ๆ $rate';
  }

  @override
  String htsRateSpecial(String rate) {
    return 'พิเศษ $rate';
  }

  @override
  String get htsSearchButton => 'ค้นหา';

  @override
  String get htsSearchHint => 'เช่น ลวดทองแดง';

  @override
  String get htsSearchLabel => 'ค้นหารหัสพิกัดศุลกากร';

  @override
  String htsUnavailable(int code) {
    return 'บริการพิกัดศุลกากรไม่พร้อมใช้งาน (ข้อผิดพลาด $code) โปรดลองอีกครั้ง';
  }

  @override
  String get insuranceAmountRange =>
      'มูลค่าเอาประกันต้องอยู่ระหว่าง 0.01 ถึง 5,000 USD';

  @override
  String get insuranceBuy => 'ซื้อประกัน';

  @override
  String get insuranceEmpty => 'ยังไม่มีกรมธรรม์';

  @override
  String get insuranceFromAddress => 'ที่อยู่ผู้ส่ง';

  @override
  String get insuranceNotEnabled =>
      'บัญชี EasyPost นี้ไม่ได้เปิดใช้งานประกันแบบแยกต่างหาก โปรดขอให้ฝ่ายสนับสนุนของ EasyPost เปิดใช้งาน หรือเพิ่มประกันตอนซื้อใบปะหน้าแทน';

  @override
  String get insuranceStatusCancelled => 'ยกเลิกแล้ว';

  @override
  String get insuranceStatusFailed => 'ล้มเหลว';

  @override
  String get insuranceStatusNew => 'ใหม่';

  @override
  String get insuranceStatusPending => 'รอดำเนินการ';

  @override
  String get insuranceStatusPurchased => 'ซื้อแล้ว';

  @override
  String get insuranceToAddress => 'ที่อยู่ผู้รับ';

  @override
  String get manifestBarcodeHeading => 'สแกนเมื่อเข้ารับพัสดุ';

  @override
  String get manifestBarcodeTip => 'แสดงบาร์โค้ดนี้ให้พนักงานเข้ารับสแกน';

  @override
  String get manifestFieldAddress => 'ที่อยู่ต้นทาง';

  @override
  String get manifestNoTrackingCodes => 'ไม่มีหมายเลขติดตาม';

  @override
  String get manifestShipmentPlural => 'รายการจัดส่ง';

  @override
  String get manifestShipmentSingular => 'รายการจัดส่ง';

  @override
  String get manifestStatusCreated => 'สร้างแล้ว';

  @override
  String get manifestStatusCreating => 'กำลังสร้าง…';

  @override
  String get manifestStatusFailed => 'ล้มเหลว';

  @override
  String get manifestTrackingCodesHeading => 'หมายเลขติดตาม';

  @override
  String get manifestsEmpty => 'ยังไม่มีใบกำกับ';

  @override
  String get navClaims => 'เคลม';

  @override
  String get navHistory => 'ประวัติ';

  @override
  String get navHts => 'ค้นหา HTS';

  @override
  String get navInsurance => 'ประกัน';

  @override
  String get navManifests => 'ใบกำกับ';

  @override
  String get navPickups => 'นัดรับพัสดุ';

  @override
  String get navRefunds => 'การคืนเงิน';

  @override
  String get navReports => 'รายงาน';

  @override
  String get navSectionManage => 'ติดตามและจัดการ';

  @override
  String get navSectionShipping => 'Shipping';

  @override
  String get navSectionTools => 'เครื่องมือ';

  @override
  String get navTracking => 'ติดตามพัสดุ';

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
  String get pairAction => 'จับคู่';

  @override
  String get pairEnterReviewCode => 'กรอกรหัสสำหรับผู้ตรวจสอบแทน';

  @override
  String get pairInstructions =>
      'เปิด Easy-Post Desktop เลือก «จับคู่แอปมือถือ» แล้วสแกนรหัส QR ที่แสดงอยู่';

  @override
  String get pairReviewCodeHint => 'รหัสสำหรับผู้ตรวจสอบ';

  @override
  String get pairReviewDialogTitle => 'กรอกรหัสสำหรับผู้ตรวจสอบ';

  @override
  String get pairTitle => 'จับคู่กับเดสก์ท็อป';

  @override
  String get pairingLostAction => 'จับคู่ใหม่';

  @override
  String get pairingLostBody =>
      'สิทธิ์เข้าถึงถูกเพิกถอนหรือไม่ตรงกับเดสก์ท็อปอีกต่อไป โปรดจับคู่ใหม่เพื่อดูพัสดุของคุณ';

  @override
  String get pairingLostTitle => 'โทรศัพท์เครื่องนี้ไม่ได้จับคู่อีกต่อไป';

  @override
  String pickupCancelBody(String id) {
    return 'ยกเลิกการนัดรับพัสดุ $id หรือไม่ การกระทำนี้ย้อนกลับไม่ได้';
  }

  @override
  String get pickupCancelConfirm => 'ยกเลิกการนัดรับ';

  @override
  String get pickupCancelDone => 'ยกเลิกการนัดรับพัสดุแล้ว';

  @override
  String get pickupCancelTitle => 'ยกเลิกการนัดรับพัสดุ?';

  @override
  String get pickupKeep => 'เก็บไว้';

  @override
  String get pickupStatusCanceled => 'ยกเลิกแล้ว';

  @override
  String get pickupStatusScheduled => 'นัดหมายแล้ว';

  @override
  String get pickupsEmpty => 'ยังไม่มีการนัดรับพัสดุ';

  @override
  String get refundStatusRefunded => 'คืนเงินแล้ว';

  @override
  String get refundStatusRejected => 'ถูกปฏิเสธ';

  @override
  String get refundStatusSubmitted => 'ส่งแล้ว';

  @override
  String get refundsEmpty => 'ยังไม่มีการขอคืนเงิน';

  @override
  String get reportsByCarrier => 'ตามผู้ให้บริการขนส่ง';

  @override
  String reportsCarrierShipments(int count) {
    return 'พัสดุ: $count';
  }

  @override
  String get reportsEmpty => 'ยังไม่มีพัสดุที่ซื้อแล้วสำหรับรายงาน';

  @override
  String get reportsRefundsPending => 'รอการคืนเงิน';

  @override
  String get reportsShipments => 'พัสดุ';

  @override
  String get reportsTotalSpend => 'ค่าใช้จ่ายรวม';

  @override
  String get searchHint => 'ค้นหา';

  @override
  String get searchNoResults => 'ไม่พบผลลัพธ์ที่ตรงกับการค้นหา';

  @override
  String get sortByCarrier => 'เรียงตามผู้ให้บริการขนส่ง';

  @override
  String get sortByCode => 'เรียงตามเลขพัสดุ';

  @override
  String get sortByStatus => 'เรียงตามสถานะ';

  @override
  String get sortByUpdated => 'เรียงตามการอัปเดตล่าสุด';

  @override
  String get sortTooltip => 'เรียงลำดับ';

  @override
  String get statusAvailableForPickup => 'พร้อมให้รับ';

  @override
  String get statusCancelled => 'ยกเลิกแล้ว';

  @override
  String get statusDelivered => 'จัดส่งแล้ว';

  @override
  String get statusError => 'ข้อผิดพลาด';

  @override
  String get statusFailure => 'ล้มเหลว';

  @override
  String get statusInTransit => 'อยู่ระหว่างขนส่ง';

  @override
  String get statusOutForDelivery => 'กำลังนำส่ง';

  @override
  String get statusPreTransit => 'ก่อนขนส่ง';

  @override
  String get statusReturnToSender => 'ส่งคืนผู้ส่ง';

  @override
  String get statusUnknown => 'ไม่ทราบ';

  @override
  String get trackersEmpty => 'ยังไม่มีพัสดุที่กำลังติดตาม';

  @override
  String get trackersNoMatch => 'ไม่มีรายการที่ตรงกับตัวกรองปัจจุบัน';

  @override
  String trackersShowing(int shown, int total) {
    return 'แสดง $shown จาก $total';
  }

  @override
  String get unpairRevokeQueued =>
      'ยกเลิกการจับคู่แล้ว ไม่สามารถติดต่อเซิร์ฟเวอร์ได้ ระบบจะเพิกถอนสิทธิ์เข้าถึงของโทรศัพท์เครื่องนี้ทันทีที่กลับมาออนไลน์';

  @override
  String get validationDescribeIssue => 'อธิบายปัญหา';

  @override
  String get validationEnterAmount => 'กรอกจำนวนเงิน';

  @override
  String get validationEnterEmail => 'กรอกอีเมล';

  @override
  String get validationRequired => 'จำเป็น';
}
