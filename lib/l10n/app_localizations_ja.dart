// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get actionCancel => 'キャンセル';

  @override
  String get appTitle => 'Easy-Post Mobile Companion';

  @override
  String get carrierUnknown => '配送業者不明';

  @override
  String get carrierUnknownShort => '不明';

  @override
  String get claimAttachmentNote =>
      '破損と盗難の請求には、写真や請求書などの証憑が必要です。書類を添付できるデスクトップアプリから提出してください。';

  @override
  String get claimAttachmentSnack =>
      '破損と盗難の請求には証憑が必要で、添付はデスクトップアプリからのみ行えます。紛失の請求はここから提出できます。';

  @override
  String get claimStatusApproved => '承認済み';

  @override
  String get claimStatusApprovedPartial => '一部承認';

  @override
  String get claimStatusCancelled => 'キャンセル済み';

  @override
  String get claimStatusInReview => '審査中';

  @override
  String get claimStatusNeedsAction => '対応が必要';

  @override
  String get claimStatusRejected => '却下';

  @override
  String get claimStatusSubmitted => '申請済み';

  @override
  String get claimSubmit => '請求を提出';

  @override
  String get claimTypeDamage => '破損';

  @override
  String get claimTypeLoss => '紛失';

  @override
  String get claimTypeTheft => '盗難';

  @override
  String get claimsEmpty => '請求はまだありません。';

  @override
  String get claimsFile => '保険金を請求';

  @override
  String createdLabel(String date) {
    return '作成 $date';
  }

  @override
  String get detailClaim => '請求';

  @override
  String detailEstimatedDelivery(String date) {
    return '配達予定日 $date';
  }

  @override
  String get detailHistoryHeading => '履歴';

  @override
  String get detailInsurancePolicy => '保険証券';

  @override
  String get detailManifest => 'マニフェスト';

  @override
  String get detailMapUnavailable => 'これらの地点の地図は利用できません。';

  @override
  String get detailNoScanHistory => 'スキャン履歴はまだありません。';

  @override
  String get detailNothingFurther => 'これ以上の詳細はありません。';

  @override
  String get detailPickup => '集荷';

  @override
  String get detailRefund => '返金リクエスト';

  @override
  String get detailShipment => '配送';

  @override
  String detailViewOn(String name) {
    return '$nameで見る';
  }

  @override
  String get detailSignature => '署名';

  @override
  String get detailDeliveryPhoto => '配達写真';

  @override
  String get detailEvidenceGone => 'この画像は現在ご利用いただけません。';

  @override
  String detailSignedBy(String name) {
    return '受領サイン: $name';
  }

  @override
  String get drawerUnpair => 'このデバイスのペアリングを解除';

  @override
  String get errorForbidden => 'この操作はアプリからは許可されていません。';

  @override
  String get errorNotPaired => 'このデバイスのペアリングは解除されています。デスクトップから再度ペアリングしてください。';

  @override
  String get errorNotPairedShort => 'このデバイスのペアリングは解除されています。';

  @override
  String get errorPairingCodeInvalid =>
      'このペアリングコードは無効か期限切れです。デスクトップで新しいコードを生成してください。';

  @override
  String errorRequestFailed(int code) {
    return 'リクエストに失敗しました (エラー $code)。';
  }

  @override
  String get errorReviewCodeRejected => 'この審査用コードは受け付けられませんでした。';

  @override
  String get errorUnexpectedPairingResponse => 'ペアリングサービスから予期しない応答がありました。';

  @override
  String etaLabel(String date) {
    return '予定 $date';
  }

  @override
  String get fieldAmount => '金額';

  @override
  String get fieldAmountUsd => '金額 (USD)';

  @override
  String get fieldCarrier => '配送業者';

  @override
  String get fieldCarrierHint => '配送業者 (例: USPS)';

  @override
  String get fieldCity => '市区町村';

  @override
  String get fieldContactEmail => '連絡先メール';

  @override
  String get fieldCost => '料金';

  @override
  String get fieldCountryIso => '国 (ISO、例: US)';

  @override
  String get fieldCreated => '作成日';

  @override
  String get fieldDescription => '説明';

  @override
  String get fieldInsuredAmount => '保険金額 (USD)';

  @override
  String get fieldLastUpdated => '最終更新';

  @override
  String get fieldName => '名前';

  @override
  String get fieldPickupWindow => '集荷時間帯';

  @override
  String get fieldPostcode => '郵便番号';

  @override
  String get fieldProvider => '提供元';

  @override
  String get fieldReference => '参照番号';

  @override
  String get fieldRefundStatus => '返金';

  @override
  String get fieldService => 'サービス';

  @override
  String get fieldStateRegion => '州 / 地域';

  @override
  String get fieldStatus => 'ステータス';

  @override
  String get fieldStreet => '住所';

  @override
  String get fieldTrackingCode => '追跡番号';

  @override
  String get fieldType => '種類';

  @override
  String get filterCarrierHeading => '配送業者';

  @override
  String get filterHideDelivered => '配達完了を非表示';

  @override
  String get filterReset => '絞り込みをリセット';

  @override
  String get filterStatusHeading => '状況';

  @override
  String get filterTooltip => '絞り込み';

  @override
  String get historyEmpty => '荷物はまだありません。';

  @override
  String htsCopied(String code) {
    return '$code をコピーしました';
  }

  @override
  String get htsCopyTooltip => 'コードをコピー';

  @override
  String get htsDisclaimer =>
      'U.S. International Trade Commission の参考データです。正しい分類は荷送人の責任です。';

  @override
  String get htsNoResults => '該当する関税分類番号はありません。';

  @override
  String get htsPrompt => '上の欄で関税分類番号を検索してください。';

  @override
  String htsRateGeneral(String rate) {
    return '一般 $rate';
  }

  @override
  String htsRateOther(String rate) {
    return 'その他 $rate';
  }

  @override
  String htsRateSpecial(String rate) {
    return '特別 $rate';
  }

  @override
  String get htsSearchButton => '検索';

  @override
  String get htsSearchHint => '例: 銅線';

  @override
  String get htsSearchLabel => '関税分類番号を検索';

  @override
  String htsUnavailable(int code) {
    return '関税サービスを利用できません (エラー $code)。もう一度お試しください。';
  }

  @override
  String get insuranceAmountRange => '保険金額は 0.01〜5,000 USD の範囲で入力してください。';

  @override
  String get insuranceBuy => '保険を購入';

  @override
  String get insuranceEmpty => '保険はまだありません。';

  @override
  String get insuranceFromAddress => '差出人の住所';

  @override
  String get insuranceNotEnabled =>
      'この EasyPost アカウントでは単独保険が有効になっていません。EasyPost サポートに有効化を依頼するか、ラベル購入時に保険を追加してください。';

  @override
  String get insuranceStatusCancelled => 'キャンセル済み';

  @override
  String get insuranceStatusFailed => '失敗';

  @override
  String get insuranceStatusNew => '新規';

  @override
  String get insuranceStatusPending => '保留中';

  @override
  String get insuranceStatusPurchased => '購入済み';

  @override
  String get insuranceToAddress => '宛先の住所';

  @override
  String get manifestBarcodeHeading => '集荷時にスキャン';

  @override
  String get manifestBarcodeTip => 'このバーコードを集荷ドライバーに見せてスキャンしてもらってください。';

  @override
  String get manifestFieldAddress => '発送元住所';

  @override
  String get manifestNoTrackingCodes => '追跡番号なし';

  @override
  String get manifestShipmentPlural => '件';

  @override
  String get manifestShipmentSingular => '件';

  @override
  String get manifestStatusCreated => '作成済み';

  @override
  String get manifestStatusCreating => '作成中…';

  @override
  String get manifestStatusFailed => '失敗';

  @override
  String get manifestTrackingCodesHeading => '追跡番号';

  @override
  String get manifestsEmpty => 'マニフェストはまだありません。';

  @override
  String get navClaims => '保険金請求';

  @override
  String get navHistory => '履歴';

  @override
  String get navHts => 'HTS検索';

  @override
  String get navInsurance => '保険';

  @override
  String get navManifests => 'マニフェスト';

  @override
  String get navPickups => '集荷';

  @override
  String get navRefunds => '返金';

  @override
  String get navReports => 'レポート';

  @override
  String get navSectionManage => '追跡と管理';

  @override
  String get navSectionShipping => 'Shipping';

  @override
  String get navSectionTools => 'ツール';

  @override
  String get navTracking => '追跡';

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
  String get navDashboard => 'ダッシュボード';

  @override
  String get navBatch => '一括';

  @override
  String get addressBookEmpty => '保存された住所はまだありません。出荷作成で再利用するために追加してください。';

  @override
  String get addressBookAdd => '住所を追加';

  @override
  String get addressBookLabel => 'ラベル（任意）';

  @override
  String get addressBookSave => '住所を編集';

  @override
  String get addressBookDelete => '削除';

  @override
  String get addressBookVerify => '確認して保存';

  @override
  String get addressBookVerifyFailed => 'この住所を確認できませんでした';

  @override
  String get addressBookSaveAnyway => 'このまま保存';

  @override
  String get addressBookVerified => '確認済み';

  @override
  String get addressBookPickFrom => '保存済みの差出人住所を使う';

  @override
  String get addressBookPickTo => '保存済みの宛先住所を使う';

  @override
  String get addressBookUnsaved => '住所を入力';

  @override
  String get customsHeading => '税関';

  @override
  String get customsDescription => '内容品';

  @override
  String get customsQuantity => '数量';

  @override
  String get customsValue => '価格';

  @override
  String get customsSigner => '税関署名者';

  @override
  String get customsNeedSigner => '国際貨物には税関署名者が必要です。';

  @override
  String get customsNeedItem => '税関品目を少なくとも1件追加してください。';

  @override
  String get customsInternational => '宛先が別の国のため、税関申告が必要です。';

  @override
  String get fieldHsTariff => 'HSコード（任意）';

  @override
  String get fieldOriginCountry => '原産国';

  @override
  String get unlockTitle => '本番のロック解除';

  @override
  String get unlockBody => 'Google Playの一回限りの購入で実際の郵便料金が使えます。テストモードは無料のままです。';

  @override
  String get unlockBuy => 'ロック解除';

  @override
  String get unlockRestore => '購入を復元';

  @override
  String get unlockOwned => '本番はロック解除済み';

  @override
  String get unlockOwnedHint => 'このタブレットは本番APIキーで実際のラベルを購入できます。';

  @override
  String get unlockNeed => '本番モードに切り替える前に、このタブレットで本番をロック解除してください。';

  @override
  String get unlockFailed => '購入が完了しませんでした。再試行するか、既存の購入を復元してください。';

  @override
  String get dashboardEmpty => '出荷はまだありません。作成して料金を確認し、ラベルを購入してください。';

  @override
  String get dashboardShipments => '出荷';

  @override
  String get dashboardOpenTrackers => '輸送中';

  @override
  String get dashboardProblems => '要確認';

  @override
  String get dashboardRecent => '最近のラベル';

  @override
  String get dashboardPendingRefunds => '保留中の払い戻し';

  @override
  String get dashboardSpend => '支出';

  @override
  String get batchEmpty => '一括はまだありません。';

  @override
  String get batchCreate => '一括を作成';

  @override
  String get batchFrom => '差出人住所';

  @override
  String get batchAddRow => '宛先を追加';

  @override
  String get batchBuy => '一括を購入';

  @override
  String get batchCreated => '一括を作成しました。';

  @override
  String get batchExisting => '既存の一括';

  @override
  String get pairAction => 'ペアリング';

  @override
  String get pairEnterReviewCode => '代わりに審査用コードを入力';

  @override
  String get pairInstructions =>
      'Easy-Post Desktop を開き、「モバイルアプリをペアリング」を選んで、表示された QR コードを読み取ってください。';

  @override
  String get pairReviewCodeHint => '審査用コード';

  @override
  String get pairReviewDialogTitle => '審査用コードを入力';

  @override
  String get pairTitle => 'デスクトップとペアリング';

  @override
  String get pairingLostAction => 'もう一度ペアリング';

  @override
  String get pairingLostBody =>
      'アクセスが取り消されたか、デスクトップと一致しなくなりました。配送状況を見るには、もう一度ペアリングしてください。';

  @override
  String get pairingLostTitle => 'このスマートフォンはペアリングされていません';

  @override
  String pickupCancelBody(String id) {
    return '集荷 $id をキャンセルしますか？この操作は取り消せません。';
  }

  @override
  String get pickupCancelConfirm => '集荷をキャンセル';

  @override
  String get pickupCancelDone => '集荷をキャンセルしました。';

  @override
  String get pickupCancelTitle => '集荷をキャンセルしますか？';

  @override
  String get pickupKeep => 'そのままにする';

  @override
  String get pickupStatusCanceled => 'キャンセル済み';

  @override
  String get pickupStatusScheduled => '予約済み';

  @override
  String get pickupsEmpty => '予約された集荷はまだありません。';

  @override
  String get refundStatusRefunded => '返金済み';

  @override
  String get refundStatusRejected => '却下';

  @override
  String get refundStatusSubmitted => '申請済み';

  @override
  String get refundsEmpty => '返金はまだ申請されていません。';

  @override
  String get reportsByCarrier => '配送業者別';

  @override
  String reportsCarrierShipments(int count) {
    return '荷物: $count';
  }

  @override
  String get reportsEmpty => 'レポートに表示できる購入済みの荷物はまだありません。';

  @override
  String get reportsRefundsPending => '返金待ち';

  @override
  String get reportsShipments => '荷物';

  @override
  String get reportsTotalSpend => '支出合計';

  @override
  String get searchHint => '検索';

  @override
  String get searchNoResults => '検索条件に一致する結果はありません。';

  @override
  String get sortByCarrier => '配送業者で並べ替え';

  @override
  String get sortByCode => '追跡番号で並べ替え';

  @override
  String get sortByStatus => '状況で並べ替え';

  @override
  String get sortByUpdated => '更新が新しい順に並べ替え';

  @override
  String get sortTooltip => '並べ替え';

  @override
  String get statusAvailableForPickup => '受け取り可能';

  @override
  String get statusCancelled => 'キャンセル済み';

  @override
  String get statusDelivered => '配達完了';

  @override
  String get statusError => 'エラー';

  @override
  String get statusFailure => '失敗';

  @override
  String get statusInTransit => '輸送中';

  @override
  String get statusOutForDelivery => '配達中';

  @override
  String get statusPreTransit => '発送準備中';

  @override
  String get statusReturnToSender => '差出人へ返送';

  @override
  String get statusUnknown => '不明';

  @override
  String get trackersEmpty => '追跡中の荷物はまだありません。';

  @override
  String get trackersNoMatch => '現在の絞り込み条件に一致するものはありません。';

  @override
  String trackersShowing(int shown, int total) {
    return '$total 件中 $shown 件を表示';
  }

  @override
  String get unpairRevokeQueued =>
      'ペアリングを解除しました。サーバーに接続できなかったため、このスマートフォンのアクセスはオンラインに戻り次第取り消されます。';

  @override
  String get validationDescribeIssue => '問題を記入してください';

  @override
  String get validationEnterAmount => '金額を入力してください';

  @override
  String get validationEnterEmail => 'メールアドレスを入力してください';

  @override
  String get validationRequired => '必須';
}
