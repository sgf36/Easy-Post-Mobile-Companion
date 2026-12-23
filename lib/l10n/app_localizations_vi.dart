// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get actionCancel => 'Hủy';

  @override
  String get appTitle => 'Easy-Post Mobile Companion';

  @override
  String get carrierUnknown => 'Không rõ đơn vị vận chuyển';

  @override
  String get carrierUnknownShort => 'Không rõ';

  @override
  String get claimAttachmentNote =>
      'Yêu cầu bồi thường hư hỏng và bị đánh cắp cần ảnh chụp hoặc hóa đơn làm chứng từ. Hãy gửi từ ứng dụng máy tính, nơi có thể đính kèm tài liệu.';

  @override
  String get claimAttachmentSnack =>
      'Yêu cầu bồi thường hư hỏng và bị đánh cắp cần chứng từ, chỉ đính kèm được trong ứng dụng máy tính. Yêu cầu bồi thường thất lạc có thể gửi tại đây.';

  @override
  String get claimStatusApproved => 'Đã duyệt';

  @override
  String get claimStatusApprovedPartial => 'Đã duyệt một phần';

  @override
  String get claimStatusCancelled => 'Đã hủy';

  @override
  String get claimStatusInReview => 'Đang xem xét';

  @override
  String get claimStatusNeedsAction => 'Cần xử lý';

  @override
  String get claimStatusRejected => 'Bị từ chối';

  @override
  String get claimStatusSubmitted => 'Đã gửi';

  @override
  String get claimSubmit => 'Nộp yêu cầu';

  @override
  String get claimTypeDamage => 'Hư hỏng';

  @override
  String get claimTypeLoss => 'Thất lạc';

  @override
  String get claimTypeTheft => 'Bị đánh cắp';

  @override
  String get claimsEmpty => 'Chưa có yêu cầu bồi thường.';

  @override
  String get claimsFile => 'Gửi yêu cầu bồi thường';

  @override
  String createdLabel(String date) {
    return 'Đã tạo $date';
  }

  @override
  String get detailClaim => 'Yêu cầu bồi thường';

  @override
  String detailEstimatedDelivery(String date) {
    return 'Ngày giao hàng dự kiến $date';
  }

  @override
  String get detailHistoryHeading => 'Lịch sử';

  @override
  String get detailInsurancePolicy => 'Hợp đồng bảo hiểm';

  @override
  String get detailManifest => 'Biên bản';

  @override
  String get detailMapUnavailable => 'Không có bản đồ cho những địa điểm này.';

  @override
  String get detailNoScanHistory => 'Chưa có lần quét nào.';

  @override
  String get detailNothingFurther => 'Không có thêm chi tiết.';

  @override
  String get detailPickup => 'Lấy hàng';

  @override
  String get detailRefund => 'Yêu cầu hoàn tiền';

  @override
  String get detailShipment => 'Lô hàng';

  @override
  String detailViewOn(String name) {
    return 'Xem trên $name';
  }

  @override
  String get detailSignature => 'Chữ ký';

  @override
  String get detailDeliveryPhoto => 'Ảnh giao hàng';

  @override
  String get detailEvidenceGone => 'Hình ảnh này không còn nữa.';

  @override
  String detailSignedBy(String name) {
    return 'Người ký nhận: $name';
  }

  @override
  String get drawerUnpair => 'Hủy ghép nối thiết bị này';

  @override
  String get errorForbidden => 'Thao tác này không được phép từ ứng dụng.';

  @override
  String get errorNotPaired =>
      'Thiết bị này không còn được ghép nối. Hãy ghép nối lại từ máy tính.';

  @override
  String get errorNotPairedShort => 'Thiết bị này không còn được ghép nối.';

  @override
  String get errorPairingCodeInvalid =>
      'Mã ghép nối này không hợp lệ hoặc đã hết hạn. Hãy tạo mã mới trên máy tính.';

  @override
  String errorRequestFailed(int code) {
    return 'Yêu cầu thất bại (lỗi $code).';
  }

  @override
  String get errorReviewCodeRejected => 'Mã đánh giá này không được chấp nhận.';

  @override
  String get errorUnexpectedPairingResponse =>
      'Phản hồi không mong đợi từ dịch vụ ghép nối.';

  @override
  String etaLabel(String date) {
    return 'Dự kiến $date';
  }

  @override
  String get fieldAmount => 'Số tiền';

  @override
  String get fieldAmountUsd => 'Số tiền (USD)';

  @override
  String get fieldCarrier => 'Đơn vị vận chuyển';

  @override
  String get fieldCarrierHint => 'Đơn vị vận chuyển (ví dụ USPS)';

  @override
  String get fieldCity => 'Thành phố';

  @override
  String get fieldContactEmail => 'Email liên hệ';

  @override
  String get fieldCost => 'Chi phí';

  @override
  String get fieldCountryIso => 'Quốc gia (ISO, ví dụ US)';

  @override
  String get fieldCreated => 'Đã tạo';

  @override
  String get fieldDescription => 'Mô tả';

  @override
  String get fieldInsuredAmount => 'Giá trị bảo hiểm (USD)';

  @override
  String get fieldLastUpdated => 'Cập nhật lần cuối';

  @override
  String get fieldName => 'Tên';

  @override
  String get fieldPickupWindow => 'Khung giờ lấy hàng';

  @override
  String get fieldPostcode => 'Mã bưu điện';

  @override
  String get fieldProvider => 'Nhà cung cấp';

  @override
  String get fieldReference => 'Tham chiếu';

  @override
  String get fieldRefundStatus => 'Hoàn tiền';

  @override
  String get fieldService => 'Dịch vụ';

  @override
  String get fieldStateRegion => 'Tiểu bang / vùng';

  @override
  String get fieldStatus => 'Trạng thái';

  @override
  String get fieldStreet => 'Đường';

  @override
  String get fieldTrackingCode => 'Mã vận đơn';

  @override
  String get fieldType => 'Loại';

  @override
  String get filterCarrierHeading => 'Đơn vị vận chuyển';

  @override
  String get filterHideDelivered => 'Ẩn đơn đã giao';

  @override
  String get filterReset => 'Đặt lại bộ lọc';

  @override
  String get filterStatusHeading => 'Trạng thái';

  @override
  String get filterTooltip => 'Lọc';

  @override
  String get historyEmpty => 'Chưa có lô hàng nào.';

  @override
  String htsCopied(String code) {
    return 'Đã sao chép $code';
  }

  @override
  String get htsCopyTooltip => 'Sao chép mã';

  @override
  String get htsDisclaimer =>
      'Tra cứu tham khảo từ U.S. International Trade Commission. Việc phân loại đúng vẫn thuộc trách nhiệm của người gửi.';

  @override
  String get htsNoResults => 'Không tìm thấy mã thuế quan phù hợp.';

  @override
  String get htsPrompt => 'Hãy tìm một mã thuế quan ở trên.';

  @override
  String htsRateGeneral(String rate) {
    return 'Chung $rate';
  }

  @override
  String htsRateOther(String rate) {
    return 'Khác $rate';
  }

  @override
  String htsRateSpecial(String rate) {
    return 'Đặc biệt $rate';
  }

  @override
  String get htsSearchButton => 'Tìm kiếm';

  @override
  String get htsSearchHint => 'ví dụ dây đồng';

  @override
  String get htsSearchLabel => 'Tìm mã thuế quan';

  @override
  String htsUnavailable(int code) {
    return 'Dịch vụ thuế quan không khả dụng (lỗi $code). Vui lòng thử lại.';
  }

  @override
  String get insuranceAmountRange =>
      'Giá trị bảo hiểm phải nằm trong khoảng 0,01 đến 5.000 USD.';

  @override
  String get insuranceBuy => 'Mua bảo hiểm';

  @override
  String get insuranceEmpty => 'Chưa có hợp đồng bảo hiểm.';

  @override
  String get insuranceFromAddress => 'Địa chỉ người gửi';

  @override
  String get insuranceNotEnabled =>
      'Tài khoản EasyPost này chưa được bật bảo hiểm độc lập. Hãy đề nghị bộ phận hỗ trợ EasyPost bật tính năng này, hoặc thêm bảo hiểm khi mua nhãn.';

  @override
  String get insuranceStatusCancelled => 'Đã hủy';

  @override
  String get insuranceStatusFailed => 'Thất bại';

  @override
  String get insuranceStatusNew => 'Mới';

  @override
  String get insuranceStatusPending => 'Đang chờ';

  @override
  String get insuranceStatusPurchased => 'Đã mua';

  @override
  String get insuranceToAddress => 'Địa chỉ người nhận';

  @override
  String get manifestBarcodeHeading => 'Quét khi lấy hàng';

  @override
  String get manifestBarcodeTip =>
      'Cho tài xế lấy hàng xem mã vạch này để quét.';

  @override
  String get manifestFieldAddress => 'Địa chỉ gửi';

  @override
  String get manifestNoTrackingCodes => 'Không có mã theo dõi';

  @override
  String get manifestShipmentPlural => 'lô hàng';

  @override
  String get manifestShipmentSingular => 'lô hàng';

  @override
  String get manifestStatusCreated => 'Đã tạo';

  @override
  String get manifestStatusCreating => 'Đang tạo…';

  @override
  String get manifestStatusFailed => 'Thất bại';

  @override
  String get manifestTrackingCodesHeading => 'Mã theo dõi';

  @override
  String get manifestsEmpty => 'Chưa có biên bản nào.';

  @override
  String get navClaims => 'Yêu cầu bồi thường';

  @override
  String get navHistory => 'Lịch sử';

  @override
  String get navHts => 'Tra cứu HTS';

  @override
  String get navInsurance => 'Bảo hiểm';

  @override
  String get navManifests => 'Biên bản';

  @override
  String get navPickups => 'Lấy hàng';

  @override
  String get navRefunds => 'Hoàn tiền';

  @override
  String get navReports => 'Báo cáo';

  @override
  String get navSectionManage => 'Theo dõi và quản lý';

  @override
  String get navSectionShipping => 'Shipping';

  @override
  String get navSectionTools => 'Công cụ';

  @override
  String get navTracking => 'Theo dõi';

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
  String get pairAction => 'Ghép nối';

  @override
  String get pairEnterReviewCode => 'Nhập mã đánh giá thay thế';

  @override
  String get pairInstructions =>
      'Mở Easy-Post Desktop, chọn «Ghép nối ứng dụng di động» rồi quét mã QR hiển thị ở đó.';

  @override
  String get pairReviewCodeHint => 'Mã đánh giá';

  @override
  String get pairReviewDialogTitle => 'Nhập mã đánh giá';

  @override
  String get pairTitle => 'Ghép nối với máy tính';

  @override
  String get pairingLostAction => 'Ghép nối lại';

  @override
  String get pairingLostBody =>
      'Quyền truy cập của điện thoại đã bị thu hồi hoặc không còn khớp với máy tính. Hãy ghép nối lại để xem các lô hàng của bạn.';

  @override
  String get pairingLostTitle => 'Điện thoại này không còn được ghép nối';

  @override
  String pickupCancelBody(String id) {
    return 'Hủy lịch lấy hàng $id? Thao tác này không thể hoàn tác.';
  }

  @override
  String get pickupCancelConfirm => 'Hủy lịch lấy hàng';

  @override
  String get pickupCancelDone => 'Đã hủy lịch lấy hàng.';

  @override
  String get pickupCancelTitle => 'Hủy lịch lấy hàng?';

  @override
  String get pickupKeep => 'Giữ lại';

  @override
  String get pickupStatusCanceled => 'Đã hủy';

  @override
  String get pickupStatusScheduled => 'Đã lên lịch';

  @override
  String get pickupsEmpty => 'Chưa có lịch lấy hàng nào.';

  @override
  String get refundStatusRefunded => 'Đã hoàn tiền';

  @override
  String get refundStatusRejected => 'Bị từ chối';

  @override
  String get refundStatusSubmitted => 'Đã gửi';

  @override
  String get refundsEmpty => 'Chưa có yêu cầu hoàn tiền nào.';

  @override
  String get reportsByCarrier => 'Theo đơn vị vận chuyển';

  @override
  String reportsCarrierShipments(int count) {
    return 'Lô hàng: $count';
  }

  @override
  String get reportsEmpty => 'Chưa có lô hàng đã mua nào để báo cáo.';

  @override
  String get reportsRefundsPending => 'Hoàn tiền đang chờ';

  @override
  String get reportsShipments => 'Lô hàng';

  @override
  String get reportsTotalSpend => 'Tổng chi tiêu';

  @override
  String get searchHint => 'Tìm kiếm';

  @override
  String get searchNoResults => 'Không có kết quả phù hợp với tìm kiếm.';

  @override
  String get sortByCarrier => 'Sắp xếp theo đơn vị vận chuyển';

  @override
  String get sortByCode => 'Sắp xếp theo mã vận đơn';

  @override
  String get sortByStatus => 'Sắp xếp theo trạng thái';

  @override
  String get sortByUpdated => 'Sắp xếp theo cập nhật gần nhất';

  @override
  String get sortTooltip => 'Sắp xếp';

  @override
  String get statusAvailableForPickup => 'Sẵn sàng để nhận';

  @override
  String get statusCancelled => 'Đã hủy';

  @override
  String get statusDelivered => 'Đã giao';

  @override
  String get statusError => 'Lỗi';

  @override
  String get statusFailure => 'Thất bại';

  @override
  String get statusInTransit => 'Đang vận chuyển';

  @override
  String get statusOutForDelivery => 'Đang giao hàng';

  @override
  String get statusPreTransit => 'Trước khi vận chuyển';

  @override
  String get statusReturnToSender => 'Trả lại người gửi';

  @override
  String get statusUnknown => 'Không rõ';

  @override
  String get trackersEmpty => 'Chưa có lô hàng nào được theo dõi.';

  @override
  String get trackersNoMatch => 'Không có gì khớp với bộ lọc hiện tại.';

  @override
  String trackersShowing(int shown, int total) {
    return 'Hiển thị $shown trên $total';
  }

  @override
  String get unpairRevokeQueued =>
      'Đã hủy ghép nối. Không thể kết nối máy chủ, vì vậy quyền truy cập của điện thoại này sẽ bị thu hồi ngay khi có mạng trở lại.';

  @override
  String get validationDescribeIssue => 'Mô tả sự cố';

  @override
  String get validationEnterAmount => 'Nhập số tiền';

  @override
  String get validationEnterEmail => 'Nhập email';

  @override
  String get validationRequired => 'Bắt buộc';
}
