// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get actionCancel => '取消';

  @override
  String get appTitle => 'Easy-Post Mobile Companion';

  @override
  String get carrierUnknown => '承运商未知';

  @override
  String get carrierUnknownShort => '未知';

  @override
  String get claimAttachmentNote => '损坏与被盗理赔需要照片或发票作为凭证。请在可添加附件的桌面应用中提交。';

  @override
  String get claimAttachmentSnack => '损坏与被盗理赔需要凭证，只能在桌面应用中添加附件。丢失理赔可以在此提交。';

  @override
  String get claimStatusApproved => '已批准';

  @override
  String get claimStatusApprovedPartial => '部分批准';

  @override
  String get claimStatusCancelled => '已取消';

  @override
  String get claimStatusInReview => '审核中';

  @override
  String get claimStatusNeedsAction => '需要处理';

  @override
  String get claimStatusRejected => '已拒绝';

  @override
  String get claimStatusSubmitted => '已提交';

  @override
  String get claimSubmit => '发送理赔';

  @override
  String get claimTypeDamage => '损坏';

  @override
  String get claimTypeLoss => '丢失';

  @override
  String get claimTypeTheft => '被盗';

  @override
  String get claimsEmpty => '暂无理赔。';

  @override
  String get claimsFile => '提交理赔';

  @override
  String createdLabel(String date) {
    return '创建 $date';
  }

  @override
  String get detailClaim => '理赔';

  @override
  String detailEstimatedDelivery(String date) {
    return '预计送达 $date';
  }

  @override
  String get detailHistoryHeading => '历史';

  @override
  String get detailInsurancePolicy => '保险单';

  @override
  String get detailManifest => '清单';

  @override
  String get detailMapUnavailable => '这些地点暂无地图。';

  @override
  String get detailNoScanHistory => '暂无扫描记录。';

  @override
  String get detailNothingFurther => '没有更多详细信息。';

  @override
  String get detailPickup => '取件';

  @override
  String get detailRefund => '退款申请';

  @override
  String get detailShipment => '运单';

  @override
  String detailViewOn(String name) {
    return '在 $name 查看';
  }

  @override
  String get detailSignature => '签名';

  @override
  String get detailDeliveryPhoto => '投递照片';

  @override
  String get detailEvidenceGone => '此图片已无法查看。';

  @override
  String detailSignedBy(String name) {
    return '签收人：$name';
  }

  @override
  String get drawerUnpair => '解除本设备配对';

  @override
  String get errorForbidden => '应用不允许执行该操作。';

  @override
  String get errorNotPaired => '此设备已不再配对。请从桌面端重新配对。';

  @override
  String get errorNotPairedShort => '此设备已不再配对。';

  @override
  String get errorPairingCodeInvalid => '该配对码无效或已过期。请在桌面端重新生成。';

  @override
  String errorRequestFailed(int code) {
    return '请求失败（错误 $code）。';
  }

  @override
  String get errorReviewCodeRejected => '该审核代码未被接受。';

  @override
  String get errorUnexpectedPairingResponse => '配对服务返回了意外响应。';

  @override
  String etaLabel(String date) {
    return '预计 $date';
  }

  @override
  String get fieldAmount => '金额';

  @override
  String get fieldAmountUsd => '金额（美元）';

  @override
  String get fieldCarrier => '承运商';

  @override
  String get fieldCarrierHint => '承运商（例如 USPS）';

  @override
  String get fieldCity => '城市';

  @override
  String get fieldContactEmail => '联系邮箱';

  @override
  String get fieldCost => '费用';

  @override
  String get fieldCountryIso => '国家（ISO，例如 US）';

  @override
  String get fieldCreated => '创建时间';

  @override
  String get fieldDescription => '说明';

  @override
  String get fieldInsuredAmount => '投保金额（美元）';

  @override
  String get fieldLastUpdated => '最后更新';

  @override
  String get fieldName => '姓名';

  @override
  String get fieldPickupWindow => '取件时间段';

  @override
  String get fieldPostcode => '邮政编码';

  @override
  String get fieldProvider => '提供方';

  @override
  String get fieldReference => '参考编号';

  @override
  String get fieldRefundStatus => '退款';

  @override
  String get fieldService => '服务';

  @override
  String get fieldStateRegion => '州 / 地区';

  @override
  String get fieldStatus => '状态';

  @override
  String get fieldStreet => '街道';

  @override
  String get fieldTrackingCode => '追踪号';

  @override
  String get fieldType => '类型';

  @override
  String get filterCarrierHeading => '承运商';

  @override
  String get filterHideDelivered => '隐藏已送达';

  @override
  String get filterReset => '重置筛选';

  @override
  String get filterStatusHeading => '状态';

  @override
  String get filterTooltip => '筛选';

  @override
  String get historyEmpty => '暂无包裹。';

  @override
  String htsCopied(String code) {
    return '已复制 $code';
  }

  @override
  String get htsCopyTooltip => '复制编码';

  @override
  String get htsDisclaimer =>
      '数据参考自 U.S. International Trade Commission。正确归类仍由寄件人负责。';

  @override
  String get htsNoResults => '未找到匹配的关税编码。';

  @override
  String get htsPrompt => '请在上方搜索关税编码。';

  @override
  String htsRateGeneral(String rate) {
    return '一般 $rate';
  }

  @override
  String htsRateOther(String rate) {
    return '其他 $rate';
  }

  @override
  String htsRateSpecial(String rate) {
    return '特别 $rate';
  }

  @override
  String get htsSearchButton => '搜索';

  @override
  String get htsSearchHint => '例如 铜线';

  @override
  String get htsSearchLabel => '搜索关税编码';

  @override
  String htsUnavailable(int code) {
    return '关税服务不可用（错误 $code）。请重试。';
  }

  @override
  String get insuranceAmountRange => '投保金额必须介于 0.01 至 5,000 美元之间。';

  @override
  String get insuranceBuy => '购买保险';

  @override
  String get insuranceEmpty => '暂无保单。';

  @override
  String get insuranceFromAddress => '寄件地址';

  @override
  String get insuranceNotEnabled =>
      '此 EasyPost 账户未启用独立保险。请联系 EasyPost 支持团队开通，或在购买面单时添加保险。';

  @override
  String get insuranceStatusCancelled => '已取消';

  @override
  String get insuranceStatusFailed => '失败';

  @override
  String get insuranceStatusNew => '新建';

  @override
  String get insuranceStatusPending => '待处理';

  @override
  String get insuranceStatusPurchased => '已购买';

  @override
  String get insuranceToAddress => '收件地址';

  @override
  String get manifestBarcodeHeading => '取件时扫描';

  @override
  String get manifestBarcodeTip => '将此条形码出示给取件司机扫描。';

  @override
  String get manifestFieldAddress => '发件地址';

  @override
  String get manifestNoTrackingCodes => '无追踪号';

  @override
  String get manifestShipmentPlural => '件';

  @override
  String get manifestShipmentSingular => '件';

  @override
  String get manifestStatusCreated => '已创建';

  @override
  String get manifestStatusCreating => '创建中…';

  @override
  String get manifestStatusFailed => '失败';

  @override
  String get manifestTrackingCodesHeading => '追踪号';

  @override
  String get manifestsEmpty => '暂无清单。';

  @override
  String get navClaims => '理赔';

  @override
  String get navHistory => '历史';

  @override
  String get navHts => 'HTS 查询';

  @override
  String get navInsurance => '保险';

  @override
  String get navManifests => '清单';

  @override
  String get navPickups => '上门取件';

  @override
  String get navRefunds => '退款';

  @override
  String get navReports => '报表';

  @override
  String get navSectionManage => '跟踪与管理';

  @override
  String get navSectionShipping => 'Shipping';

  @override
  String get navSectionTools => '工具';

  @override
  String get navTracking => '追踪';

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
  String get pairAction => '配对';

  @override
  String get pairEnterReviewCode => '改为输入审核代码';

  @override
  String get pairInstructions =>
      '打开 Easy-Post Desktop，选择“配对移动应用”，然后扫描其中显示的二维码。';

  @override
  String get pairReviewCodeHint => '审核代码';

  @override
  String get pairReviewDialogTitle => '输入审核代码';

  @override
  String get pairTitle => '与桌面端配对';

  @override
  String get pairingLostAction => '重新配对';

  @override
  String get pairingLostBody => '其访问权限已被撤销，或已与桌面端不匹配。请重新配对以查看您的货件。';

  @override
  String get pairingLostTitle => '此手机已不再配对';

  @override
  String pickupCancelBody(String id) {
    return '取消取件 $id？此操作无法撤销。';
  }

  @override
  String get pickupCancelConfirm => '取消取件';

  @override
  String get pickupCancelDone => '已取消取件。';

  @override
  String get pickupCancelTitle => '取消取件？';

  @override
  String get pickupKeep => '保留';

  @override
  String get pickupStatusCanceled => '已取消';

  @override
  String get pickupStatusScheduled => '已预约';

  @override
  String get pickupsEmpty => '尚未预约取件。';

  @override
  String get refundStatusRefunded => '已退款';

  @override
  String get refundStatusRejected => '已拒绝';

  @override
  String get refundStatusSubmitted => '已提交';

  @override
  String get refundsEmpty => '尚未申请退款。';

  @override
  String get reportsByCarrier => '按承运商';

  @override
  String reportsCarrierShipments(int count) {
    return '包裹：$count';
  }

  @override
  String get reportsEmpty => '暂无已购买的包裹可供统计。';

  @override
  String get reportsRefundsPending => '待退款';

  @override
  String get reportsShipments => '包裹数';

  @override
  String get reportsTotalSpend => '总支出';

  @override
  String get searchHint => '搜索';

  @override
  String get searchNoResults => '没有符合搜索条件的结果。';

  @override
  String get sortByCarrier => '按承运商排序';

  @override
  String get sortByCode => '按追踪号排序';

  @override
  String get sortByStatus => '按状态排序';

  @override
  String get sortByUpdated => '按最近更新排序';

  @override
  String get sortTooltip => '排序';

  @override
  String get statusAvailableForPickup => '可自取';

  @override
  String get statusCancelled => '已取消';

  @override
  String get statusDelivered => '已送达';

  @override
  String get statusError => '错误';

  @override
  String get statusFailure => '失败';

  @override
  String get statusInTransit => '运输中';

  @override
  String get statusOutForDelivery => '派送中';

  @override
  String get statusPreTransit => '待发货';

  @override
  String get statusReturnToSender => '退回寄件人';

  @override
  String get statusUnknown => '未知';

  @override
  String get trackersEmpty => '尚未追踪任何包裹。';

  @override
  String get trackersNoMatch => '没有符合当前筛选条件的内容。';

  @override
  String trackersShowing(int shown, int total) {
    return '显示 $total 件中的 $shown 件';
  }

  @override
  String get unpairRevokeQueued => '已解除配对。无法连接服务器，此手机的访问权限将在恢复联网后立即撤销。';

  @override
  String get validationDescribeIssue => '请描述问题';

  @override
  String get validationEnterAmount => '请输入金额';

  @override
  String get validationEnterEmail => '请输入邮箱地址';

  @override
  String get validationRequired => '必填';
}
