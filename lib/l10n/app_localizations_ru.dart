// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get actionCancel => 'Отмена';

  @override
  String get appTitle => 'Easy-Post Mobile Companion';

  @override
  String get carrierUnknown => 'Неизвестный перевозчик';

  @override
  String get carrierUnknownShort => 'Неизвестно';

  @override
  String get claimAttachmentNote =>
      'Для претензий о повреждении и краже нужны фотография или счёт в качестве подтверждения. Подавайте их в настольном приложении, где можно приложить документы.';

  @override
  String get claimAttachmentSnack =>
      'Для претензий о повреждении и краже нужно подтверждение, которое прикладывается только в настольном приложении. Претензию об утрате можно подать здесь.';

  @override
  String get claimStatusApproved => 'Одобрена';

  @override
  String get claimStatusApprovedPartial => 'Одобрена частично';

  @override
  String get claimStatusCancelled => 'Отменена';

  @override
  String get claimStatusInReview => 'На рассмотрении';

  @override
  String get claimStatusNeedsAction => 'Требуется действие';

  @override
  String get claimStatusRejected => 'Отклонена';

  @override
  String get claimStatusSubmitted => 'Отправлена';

  @override
  String get claimSubmit => 'Отправить претензию';

  @override
  String get claimTypeDamage => 'Повреждение';

  @override
  String get claimTypeLoss => 'Утрата';

  @override
  String get claimTypeTheft => 'Кража';

  @override
  String get claimsEmpty => 'Претензий пока нет.';

  @override
  String get claimsFile => 'Подать претензию';

  @override
  String createdLabel(String date) {
    return 'Создано $date';
  }

  @override
  String get detailClaim => 'Претензия';

  @override
  String detailEstimatedDelivery(String date) {
    return 'Ожидаемая доставка $date';
  }

  @override
  String get detailHistoryHeading => 'История';

  @override
  String get detailInsurancePolicy => 'Страховой полис';

  @override
  String get detailManifest => 'Манифест';

  @override
  String get detailMapUnavailable => 'Карта для этих мест недоступна.';

  @override
  String get detailNoScanHistory => 'Событий сканирования пока нет.';

  @override
  String get detailNothingFurther => 'Дополнительных сведений нет.';

  @override
  String get detailPickup => 'Забор';

  @override
  String get detailRefund => 'Запрос на возврат';

  @override
  String get detailShipment => 'Отправление';

  @override
  String detailViewOn(String name) {
    return 'Открыть на сайте $name';
  }

  @override
  String get detailSignature => 'Подпись';

  @override
  String get detailDeliveryPhoto => 'Фото доставки';

  @override
  String get detailEvidenceGone => 'Это изображение больше недоступно.';

  @override
  String detailSignedBy(String name) {
    return 'Подпись получателя: $name';
  }

  @override
  String get drawerUnpair => 'Отвязать это устройство';

  @override
  String get errorForbidden => 'Это действие недоступно из приложения.';

  @override
  String get errorNotPaired =>
      'Это устройство больше не связано. Выполните сопряжение заново с компьютера.';

  @override
  String get errorNotPairedShort => 'Это устройство больше не связано.';

  @override
  String get errorPairingCodeInvalid =>
      'Этот код сопряжения недействителен или истёк. Создайте новый на компьютере.';

  @override
  String errorRequestFailed(int code) {
    return 'Запрос не выполнен (ошибка $code).';
  }

  @override
  String get errorReviewCodeRejected => 'Этот код проверки не принят.';

  @override
  String get errorUnexpectedPairingResponse =>
      'Неожиданный ответ службы сопряжения.';

  @override
  String etaLabel(String date) {
    return 'Ожид. $date';
  }

  @override
  String get fieldAmount => 'Сумма';

  @override
  String get fieldAmountUsd => 'Сумма (USD)';

  @override
  String get fieldCarrier => 'Перевозчик';

  @override
  String get fieldCarrierHint => 'Перевозчик (например, USPS)';

  @override
  String get fieldCity => 'Город';

  @override
  String get fieldContactEmail => 'Контактный email';

  @override
  String get fieldCost => 'Стоимость';

  @override
  String get fieldCountryIso => 'Страна (ISO, например, US)';

  @override
  String get fieldCreated => 'Создано';

  @override
  String get fieldDescription => 'Описание';

  @override
  String get fieldInsuredAmount => 'Страховая сумма (USD)';

  @override
  String get fieldLastUpdated => 'Последнее обновление';

  @override
  String get fieldName => 'Имя';

  @override
  String get fieldPickupWindow => 'Интервал забора';

  @override
  String get fieldPostcode => 'Почтовый индекс';

  @override
  String get fieldProvider => 'Поставщик';

  @override
  String get fieldReference => 'Ссылка';

  @override
  String get fieldRefundStatus => 'Возврат';

  @override
  String get fieldService => 'Услуга';

  @override
  String get fieldStateRegion => 'Штат / регион';

  @override
  String get fieldStatus => 'Статус';

  @override
  String get fieldStreet => 'Улица';

  @override
  String get fieldTrackingCode => 'Номер отслеживания';

  @override
  String get fieldType => 'Тип';

  @override
  String get filterCarrierHeading => 'Перевозчик';

  @override
  String get filterHideDelivered => 'Скрыть доставленные';

  @override
  String get filterReset => 'Сбросить фильтры';

  @override
  String get filterStatusHeading => 'Статус';

  @override
  String get filterTooltip => 'Фильтр';

  @override
  String get historyEmpty => 'Отправлений пока нет.';

  @override
  String htsCopied(String code) {
    return '$code скопирован';
  }

  @override
  String get htsCopyTooltip => 'Копировать код';

  @override
  String get htsDisclaimer =>
      'Справочный поиск по данным U.S. International Trade Commission. Ответственность за правильную классификацию несёт отправитель.';

  @override
  String get htsNoResults => 'Подходящих тарифных кодов нет.';

  @override
  String get htsPrompt => 'Найдите тарифный код выше.';

  @override
  String htsRateGeneral(String rate) {
    return 'Общая $rate';
  }

  @override
  String htsRateOther(String rate) {
    return 'Прочая $rate';
  }

  @override
  String htsRateSpecial(String rate) {
    return 'Льготная $rate';
  }

  @override
  String get htsSearchButton => 'Искать';

  @override
  String get htsSearchHint => 'например, медная проволока';

  @override
  String get htsSearchLabel => 'Поиск тарифных кодов';

  @override
  String htsUnavailable(int code) {
    return 'Тарифная служба недоступна (ошибка $code). Повторите попытку.';
  }

  @override
  String get insuranceAmountRange =>
      'Страховая сумма должна быть от 0,01 до 5 000 USD.';

  @override
  String get insuranceBuy => 'Оформить страховку';

  @override
  String get insuranceEmpty => 'Полисов пока нет.';

  @override
  String get insuranceFromAddress => 'Адрес отправителя';

  @override
  String get insuranceNotEnabled =>
      'Для этого аккаунта EasyPost не включено отдельное страхование. Обратитесь в поддержку EasyPost, чтобы его включили, или добавляйте страховку при покупке этикетки.';

  @override
  String get insuranceStatusCancelled => 'Отменено';

  @override
  String get insuranceStatusFailed => 'Ошибка';

  @override
  String get insuranceStatusNew => 'Новое';

  @override
  String get insuranceStatusPending => 'Ожидает';

  @override
  String get insuranceStatusPurchased => 'Оформлено';

  @override
  String get insuranceToAddress => 'Адрес получателя';

  @override
  String get manifestBarcodeHeading => 'Сканировать при получении';

  @override
  String get manifestBarcodeTip =>
      'Покажите этот штрих-код водителю для сканирования.';

  @override
  String get manifestFieldAddress => 'Адрес отправителя';

  @override
  String get manifestNoTrackingCodes => 'Нет трек-номеров';

  @override
  String get manifestShipmentPlural => 'отправлений';

  @override
  String get manifestShipmentSingular => 'отправление';

  @override
  String get manifestStatusCreated => 'Создан';

  @override
  String get manifestStatusCreating => 'Создаётся…';

  @override
  String get manifestStatusFailed => 'Ошибка';

  @override
  String get manifestTrackingCodesHeading => 'Трек-номера';

  @override
  String get manifestsEmpty => 'Манифестов пока нет.';

  @override
  String get navClaims => 'Претензии';

  @override
  String get navHistory => 'История';

  @override
  String get navHts => 'Поиск HTS';

  @override
  String get navInsurance => 'Страхование';

  @override
  String get navManifests => 'Манифесты';

  @override
  String get navPickups => 'Забор груза';

  @override
  String get navRefunds => 'Возвраты средств';

  @override
  String get navReports => 'Отчёты';

  @override
  String get navSectionManage => 'Отслеживание и управление';

  @override
  String get navSectionShipping => 'Shipping';

  @override
  String get navSectionTools => 'Инструменты';

  @override
  String get navTracking => 'Отслеживание';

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
  String get pairAction => 'Связать';

  @override
  String get pairEnterReviewCode => 'Ввести код проверки';

  @override
  String get pairInstructions =>
      'Откройте Easy-Post Desktop, выберите «Сопряжение с мобильным приложением» и отсканируйте показанный QR-код.';

  @override
  String get pairReviewCodeHint => 'Код проверки';

  @override
  String get pairReviewDialogTitle => 'Ввод кода проверки';

  @override
  String get pairTitle => 'Сопряжение с компьютером';

  @override
  String get pairingLostAction => 'Связать заново';

  @override
  String get pairingLostBody =>
      'Его доступ отозван или больше не соответствует компьютеру. Выполните сопряжение заново, чтобы видеть отправления.';

  @override
  String get pairingLostTitle => 'Этот телефон больше не связан';

  @override
  String pickupCancelBody(String id) {
    return 'Отменить забор груза $id? Это действие необратимо.';
  }

  @override
  String get pickupCancelConfirm => 'Отменить забор';

  @override
  String get pickupCancelDone => 'Забор груза отменён.';

  @override
  String get pickupCancelTitle => 'Отменить забор груза?';

  @override
  String get pickupKeep => 'Оставить';

  @override
  String get pickupStatusCanceled => 'Отменён';

  @override
  String get pickupStatusScheduled => 'Запланирован';

  @override
  String get pickupsEmpty => 'Заборов груза пока не запланировано.';

  @override
  String get refundStatusRefunded => 'Возвращён';

  @override
  String get refundStatusRejected => 'Отклонён';

  @override
  String get refundStatusSubmitted => 'Отправлен';

  @override
  String get refundsEmpty => 'Возвраты средств пока не запрашивались.';

  @override
  String get reportsByCarrier => 'По перевозчикам';

  @override
  String reportsCarrierShipments(int count) {
    return 'Отправления: $count';
  }

  @override
  String get reportsEmpty => 'Оплаченных отправлений для отчёта пока нет.';

  @override
  String get reportsRefundsPending => 'Ожидаемые возвраты';

  @override
  String get reportsShipments => 'Отправления';

  @override
  String get reportsTotalSpend => 'Общие расходы';

  @override
  String get searchHint => 'Поиск';

  @override
  String get searchNoResults => 'По вашему запросу ничего не найдено.';

  @override
  String get sortByCarrier => 'Сортировать по перевозчику';

  @override
  String get sortByCode => 'Сортировать по номеру отслеживания';

  @override
  String get sortByStatus => 'Сортировать по статусу';

  @override
  String get sortByUpdated => 'Сортировать по последнему обновлению';

  @override
  String get sortTooltip => 'Сортировка';

  @override
  String get statusAvailableForPickup => 'Готово к получению';

  @override
  String get statusCancelled => 'Отменено';

  @override
  String get statusDelivered => 'Доставлено';

  @override
  String get statusError => 'Ошибка';

  @override
  String get statusFailure => 'Сбой доставки';

  @override
  String get statusInTransit => 'В пути';

  @override
  String get statusOutForDelivery => 'Курьер в пути';

  @override
  String get statusPreTransit => 'До отправки';

  @override
  String get statusReturnToSender => 'Возврат отправителю';

  @override
  String get statusUnknown => 'Неизвестно';

  @override
  String get trackersEmpty => 'Отслеживаемых отправлений пока нет.';

  @override
  String get trackersNoMatch => 'Ничего не соответствует текущим фильтрам.';

  @override
  String trackersShowing(int shown, int total) {
    return 'Показано $shown из $total';
  }

  @override
  String get unpairRevokeQueued =>
      'Устройство отвязано. Сервер недоступен, поэтому доступ этого телефона будет отозван, как только он снова выйдет в сеть.';

  @override
  String get validationDescribeIssue => 'Опишите проблему';

  @override
  String get validationEnterAmount => 'Введите сумму';

  @override
  String get validationEnterEmail => 'Введите адрес эл. почты';

  @override
  String get validationRequired => 'Обязательно';
}
