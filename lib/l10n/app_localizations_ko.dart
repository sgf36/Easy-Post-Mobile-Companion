// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get actionCancel => '취소';

  @override
  String get appTitle => 'Easy-Post Mobile Companion';

  @override
  String get carrierUnknown => '배송업체 알 수 없음';

  @override
  String get carrierUnknownShort => '알 수 없음';

  @override
  String get claimAttachmentNote =>
      '파손과 도난 청구에는 사진이나 인보이스 같은 증빙이 필요합니다. 문서를 첨부할 수 있는 데스크톱 앱에서 제출하세요.';

  @override
  String get claimAttachmentSnack =>
      '파손과 도난 청구에는 증빙이 필요하며 데스크톱 앱에서만 첨부할 수 있습니다. 분실 청구는 여기서 제출할 수 있습니다.';

  @override
  String get claimStatusApproved => '승인됨';

  @override
  String get claimStatusApprovedPartial => '부분 승인됨';

  @override
  String get claimStatusCancelled => '취소됨';

  @override
  String get claimStatusInReview => '검토 중';

  @override
  String get claimStatusNeedsAction => '조치 필요';

  @override
  String get claimStatusRejected => '거부됨';

  @override
  String get claimStatusSubmitted => '제출됨';

  @override
  String get claimSubmit => '청구 제출';

  @override
  String get claimTypeDamage => '파손';

  @override
  String get claimTypeLoss => '분실';

  @override
  String get claimTypeTheft => '도난';

  @override
  String get claimsEmpty => '아직 청구가 없습니다.';

  @override
  String get claimsFile => '배상 청구하기';

  @override
  String createdLabel(String date) {
    return '생성 $date';
  }

  @override
  String get detailClaim => '청구';

  @override
  String detailEstimatedDelivery(String date) {
    return '예상 도착일 $date';
  }

  @override
  String get detailHistoryHeading => '내역';

  @override
  String get detailInsurancePolicy => '보험 증권';

  @override
  String get detailManifest => '매니페스트';

  @override
  String get detailMapUnavailable => '이 위치들의 지도를 사용할 수 없습니다.';

  @override
  String get detailNoScanHistory => '아직 스캔 기록이 없습니다.';

  @override
  String get detailNothingFurther => '추가 정보가 없습니다.';

  @override
  String get detailPickup => '수거';

  @override
  String get detailRefund => '환불 요청';

  @override
  String get detailShipment => '배송';

  @override
  String detailViewOn(String name) {
    return '$name에서 보기';
  }

  @override
  String get detailSignature => '서명';

  @override
  String get detailDeliveryPhoto => '배송 사진';

  @override
  String get detailEvidenceGone => '이 사진은 더 이상 사용할 수 없습니다.';

  @override
  String detailSignedBy(String name) {
    return '수령 서명: $name';
  }

  @override
  String get drawerUnpair => '이 기기 페어링 해제';

  @override
  String get errorForbidden => '앱에서는 허용되지 않는 작업입니다.';

  @override
  String get errorNotPaired => '이 기기는 더 이상 페어링되어 있지 않습니다. 데스크톱에서 다시 페어링하세요.';

  @override
  String get errorNotPairedShort => '이 기기는 더 이상 페어링되어 있지 않습니다.';

  @override
  String get errorPairingCodeInvalid =>
      '이 페어링 코드는 유효하지 않거나 만료되었습니다. 데스크톱에서 새로 생성하세요.';

  @override
  String errorRequestFailed(int code) {
    return '요청이 실패했습니다 (오류 $code).';
  }

  @override
  String get errorReviewCodeRejected => '이 심사용 코드는 승인되지 않았습니다.';

  @override
  String get errorUnexpectedPairingResponse => '페어링 서비스에서 예기치 않은 응답이 왔습니다.';

  @override
  String etaLabel(String date) {
    return '예상 $date';
  }

  @override
  String get fieldAmount => '금액';

  @override
  String get fieldAmountUsd => '금액 (USD)';

  @override
  String get fieldCarrier => '배송업체';

  @override
  String get fieldCarrierHint => '배송업체 (예: USPS)';

  @override
  String get fieldCity => '도시';

  @override
  String get fieldContactEmail => '연락처 이메일';

  @override
  String get fieldCost => '비용';

  @override
  String get fieldCountryIso => '국가 (ISO, 예: US)';

  @override
  String get fieldCreated => '생성일';

  @override
  String get fieldDescription => '설명';

  @override
  String get fieldInsuredAmount => '보험 금액 (USD)';

  @override
  String get fieldLastUpdated => '마지막 업데이트';

  @override
  String get fieldName => '이름';

  @override
  String get fieldPickupWindow => '수거 시간대';

  @override
  String get fieldPostcode => '우편번호';

  @override
  String get fieldProvider => '제공업체';

  @override
  String get fieldReference => '참조번호';

  @override
  String get fieldRefundStatus => '환불';

  @override
  String get fieldService => '서비스';

  @override
  String get fieldStateRegion => '주 / 지역';

  @override
  String get fieldStatus => '상태';

  @override
  String get fieldStreet => '도로명';

  @override
  String get fieldTrackingCode => '운송장 번호';

  @override
  String get fieldType => '유형';

  @override
  String get filterCarrierHeading => '배송업체';

  @override
  String get filterHideDelivered => '배달 완료 숨기기';

  @override
  String get filterReset => '필터 초기화';

  @override
  String get filterStatusHeading => '상태';

  @override
  String get filterTooltip => '필터';

  @override
  String get historyEmpty => '아직 배송 내역이 없습니다.';

  @override
  String htsCopied(String code) {
    return '$code 복사됨';
  }

  @override
  String get htsCopyTooltip => '코드 복사';

  @override
  String get htsDisclaimer =>
      'U.S. International Trade Commission의 참고 자료입니다. 올바른 분류는 발송인의 책임입니다.';

  @override
  String get htsNoResults => '일치하는 관세 코드가 없습니다.';

  @override
  String get htsPrompt => '위에서 관세 코드를 검색하세요.';

  @override
  String htsRateGeneral(String rate) {
    return '일반 $rate';
  }

  @override
  String htsRateOther(String rate) {
    return '기타 $rate';
  }

  @override
  String htsRateSpecial(String rate) {
    return '특별 $rate';
  }

  @override
  String get htsSearchButton => '검색';

  @override
  String get htsSearchHint => '예: 구리 전선';

  @override
  String get htsSearchLabel => '관세 코드 검색';

  @override
  String htsUnavailable(int code) {
    return '관세 서비스를 사용할 수 없습니다 (오류 $code). 다시 시도하세요.';
  }

  @override
  String get insuranceAmountRange => '보험 금액은 0.01~5,000 USD 사이여야 합니다.';

  @override
  String get insuranceBuy => '보험 구매';

  @override
  String get insuranceEmpty => '아직 보험이 없습니다.';

  @override
  String get insuranceFromAddress => '보내는 주소';

  @override
  String get insuranceNotEnabled =>
      '이 EasyPost 계정은 단독 보험이 활성화되어 있지 않습니다. EasyPost 지원팀에 활성화를 요청하거나 운송장 구매 시 보험을 추가하세요.';

  @override
  String get insuranceStatusCancelled => '취소됨';

  @override
  String get insuranceStatusFailed => '실패';

  @override
  String get insuranceStatusNew => '신규';

  @override
  String get insuranceStatusPending => '대기 중';

  @override
  String get insuranceStatusPurchased => '구매됨';

  @override
  String get insuranceToAddress => '받는 주소';

  @override
  String get manifestBarcodeHeading => '수거 시 스캔';

  @override
  String get manifestBarcodeTip => '수거 기사에게 이 바코드를 보여 주어 스캔하도록 하세요.';

  @override
  String get manifestFieldAddress => '출발지 주소';

  @override
  String get manifestNoTrackingCodes => '추적 코드 없음';

  @override
  String get manifestShipmentPlural => '건의 배송';

  @override
  String get manifestShipmentSingular => '건의 배송';

  @override
  String get manifestStatusCreated => '생성됨';

  @override
  String get manifestStatusCreating => '생성 중…';

  @override
  String get manifestStatusFailed => '실패';

  @override
  String get manifestTrackingCodesHeading => '추적 코드';

  @override
  String get manifestsEmpty => '매니페스트가 없습니다.';

  @override
  String get navClaims => '배상 청구';

  @override
  String get navHistory => '내역';

  @override
  String get navHts => 'HTS 조회';

  @override
  String get navInsurance => '보험';

  @override
  String get navManifests => '매니페스트';

  @override
  String get navPickups => '픽업';

  @override
  String get navRefunds => '환불';

  @override
  String get navReports => '보고서';

  @override
  String get navSectionManage => '추적 및 관리';

  @override
  String get navSectionShipping => 'Shipping';

  @override
  String get navSectionTools => '도구';

  @override
  String get navTracking => '추적';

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
  String get pairAction => '페어링';

  @override
  String get pairEnterReviewCode => '대신 심사용 코드 입력';

  @override
  String get pairInstructions =>
      'Easy-Post Desktop을 열고 ‘모바일 앱 페어링’을 선택한 뒤 표시된 QR 코드를 스캔하세요.';

  @override
  String get pairReviewCodeHint => '심사용 코드';

  @override
  String get pairReviewDialogTitle => '심사용 코드 입력';

  @override
  String get pairTitle => '데스크톱과 페어링';

  @override
  String get pairingLostAction => '다시 페어링';

  @override
  String get pairingLostBody =>
      '접근 권한이 취소되었거나 더 이상 데스크톱과 일치하지 않습니다. 배송 정보를 보려면 다시 페어링하세요.';

  @override
  String get pairingLostTitle => '이 휴대폰은 더 이상 페어링되어 있지 않습니다';

  @override
  String pickupCancelBody(String id) {
    return '픽업 $id을(를) 취소할까요? 이 작업은 되돌릴 수 없습니다.';
  }

  @override
  String get pickupCancelConfirm => '픽업 취소';

  @override
  String get pickupCancelDone => '픽업이 취소되었습니다.';

  @override
  String get pickupCancelTitle => '픽업을 취소할까요?';

  @override
  String get pickupKeep => '유지';

  @override
  String get pickupStatusCanceled => '취소됨';

  @override
  String get pickupStatusScheduled => '예약됨';

  @override
  String get pickupsEmpty => '예약된 픽업이 아직 없습니다.';

  @override
  String get refundStatusRefunded => '환불됨';

  @override
  String get refundStatusRejected => '거부됨';

  @override
  String get refundStatusSubmitted => '제출됨';

  @override
  String get refundsEmpty => '아직 요청된 환불이 없습니다.';

  @override
  String get reportsByCarrier => '배송업체별';

  @override
  String reportsCarrierShipments(int count) {
    return '배송: $count';
  }

  @override
  String get reportsEmpty => '보고서에 표시할 구매된 배송이 아직 없습니다.';

  @override
  String get reportsRefundsPending => '대기 중인 환불';

  @override
  String get reportsShipments => '배송 건수';

  @override
  String get reportsTotalSpend => '총 지출';

  @override
  String get searchHint => '검색';

  @override
  String get searchNoResults => '검색 결과가 없습니다.';

  @override
  String get sortByCarrier => '배송업체순 정렬';

  @override
  String get sortByCode => '운송장 번호순 정렬';

  @override
  String get sortByStatus => '상태순 정렬';

  @override
  String get sortByUpdated => '최근 업데이트순 정렬';

  @override
  String get sortTooltip => '정렬';

  @override
  String get statusAvailableForPickup => '수령 가능';

  @override
  String get statusCancelled => '취소됨';

  @override
  String get statusDelivered => '배달 완료';

  @override
  String get statusError => '오류';

  @override
  String get statusFailure => '실패';

  @override
  String get statusInTransit => '배송 중';

  @override
  String get statusOutForDelivery => '배달 중';

  @override
  String get statusPreTransit => '발송 준비 중';

  @override
  String get statusReturnToSender => '발송인에게 반송';

  @override
  String get statusUnknown => '알 수 없음';

  @override
  String get trackersEmpty => '아직 추적 중인 배송이 없습니다.';

  @override
  String get trackersNoMatch => '현재 필터와 일치하는 항목이 없습니다.';

  @override
  String trackersShowing(int shown, int total) {
    return '$total건 중 $shown건 표시';
  }

  @override
  String get unpairRevokeQueued =>
      '페어링을 해제했습니다. 서버에 연결할 수 없어 온라인 상태가 되는 즉시 이 휴대폰의 접근 권한이 취소됩니다.';

  @override
  String get validationDescribeIssue => '문제를 설명하세요';

  @override
  String get validationEnterAmount => '금액을 입력하세요';

  @override
  String get validationEnterEmail => '이메일을 입력하세요';

  @override
  String get validationRequired => '필수';
}
