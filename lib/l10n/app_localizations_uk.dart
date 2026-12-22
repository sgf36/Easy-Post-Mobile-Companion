// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get actionCancel => 'Скасувати';

  @override
  String get appTitle => 'Easy-Post Mobile Companion';

  @override
  String get carrierUnknown => 'Невідомий перевізник';

  @override
  String get carrierUnknownShort => 'Невідомо';

  @override
  String get claimAttachmentNote =>
      'Претензії щодо пошкодження та крадіжки потребують фотографії або рахунку як підтвердження. Подавайте їх у настільному застосунку, де можна долучити документи.';

  @override
  String get claimAttachmentSnack =>
      'Претензії щодо пошкодження та крадіжки потребують підтвердження, яке можна долучити лише в настільному застосунку. Претензію щодо втрати можна подати тут.';

  @override
  String get claimStatusApproved => 'Схвалено';

  @override
  String get claimStatusApprovedPartial => 'Схвалено частково';

  @override
  String get claimStatusCancelled => 'Скасовано';

  @override
  String get claimStatusInReview => 'На розгляді';

  @override
  String get claimStatusNeedsAction => 'Потрібна дія';

  @override
  String get claimStatusRejected => 'Відхилено';

  @override
  String get claimStatusSubmitted => 'Надіслано';

  @override
  String get claimSubmit => 'Надіслати претензію';

  @override
  String get claimTypeDamage => 'Пошкодження';

  @override
  String get claimTypeLoss => 'Втрата';

  @override
  String get claimTypeTheft => 'Крадіжка';

  @override
  String get claimsEmpty => 'Претензій ще немає.';

  @override
  String get claimsFile => 'Подати претензію';

  @override
  String createdLabel(String date) {
    return 'Створено $date';
  }

  @override
  String get detailClaim => 'Претензія';

  @override
  String detailEstimatedDelivery(String date) {
    return 'Орієнтовна доставка $date';
  }

  @override
  String get detailHistoryHeading => 'Історія';

  @override
  String get detailInsurancePolicy => 'Страховий поліс';

  @override
  String get detailManifest => 'Маніфест';

  @override
  String get detailMapUnavailable => 'Карта для цих місць недоступна.';

  @override
  String get detailNoScanHistory => 'Подій сканування ще немає.';

  @override
  String get detailNothingFurther => 'Додаткових відомостей немає.';

  @override
  String get detailPickup => 'Забір';

  @override
  String get detailRefund => 'Запит на повернення';

  @override
  String get detailShipment => 'Відправлення';

  @override
  String detailViewOn(String name) {
    return 'Переглянути на сайті $name';
  }

  @override
  String get detailSignature => 'Підпис';

  @override
  String get detailDeliveryPhoto => 'Фото доставки';

  @override
  String get detailEvidenceGone => 'Це зображення більше недоступне.';

  @override
  String detailSignedBy(String name) {
    return 'Підпис одержувача: $name';
  }

  @override
  String get drawerUnpair => 'Відв’язати цей пристрій';

  @override
  String get errorForbidden => 'Ця дія недоступна з додатка.';

  @override
  String get errorNotPaired =>
      'Цей пристрій більше не прив’язано. Прив’яжіть його знову з комп’ютера.';

  @override
  String get errorNotPairedShort => 'Цей пристрій більше не прив’язано.';

  @override
  String get errorPairingCodeInvalid =>
      'Цей код прив’язки недійсний або застарів. Створіть новий на комп’ютері.';

  @override
  String errorRequestFailed(int code) {
    return 'Запит не виконано (помилка $code).';
  }

  @override
  String get errorReviewCodeRejected => 'Цей код перевірки не прийнято.';

  @override
  String get errorUnexpectedPairingResponse =>
      'Неочікувана відповідь служби прив’язки.';

  @override
  String etaLabel(String date) {
    return 'Орієнт. $date';
  }

  @override
  String get fieldAmount => 'Сума';

  @override
  String get fieldAmountUsd => 'Сума (USD)';

  @override
  String get fieldCarrier => 'Перевізник';

  @override
  String get fieldCarrierHint => 'Перевізник (наприклад, USPS)';

  @override
  String get fieldCity => 'Місто';

  @override
  String get fieldContactEmail => 'Контактна електронна пошта';

  @override
  String get fieldCost => 'Вартість';

  @override
  String get fieldCountryIso => 'Країна (ISO, наприклад, US)';

  @override
  String get fieldCreated => 'Створено';

  @override
  String get fieldDescription => 'Опис';

  @override
  String get fieldInsuredAmount => 'Страхова сума (USD)';

  @override
  String get fieldLastUpdated => 'Останнє оновлення';

  @override
  String get fieldName => 'Ім’я';

  @override
  String get fieldPickupWindow => 'Інтервал забору';

  @override
  String get fieldPostcode => 'Поштовий індекс';

  @override
  String get fieldProvider => 'Постачальник';

  @override
  String get fieldReference => 'Посилання';

  @override
  String get fieldRefundStatus => 'Повернення';

  @override
  String get fieldService => 'Послуга';

  @override
  String get fieldStateRegion => 'Штат / регіон';

  @override
  String get fieldStatus => 'Статус';

  @override
  String get fieldStreet => 'Вулиця';

  @override
  String get fieldTrackingCode => 'Номер відстеження';

  @override
  String get fieldType => 'Тип';

  @override
  String get filterCarrierHeading => 'Перевізник';

  @override
  String get filterHideDelivered => 'Приховати доставлені';

  @override
  String get filterReset => 'Скинути фільтри';

  @override
  String get filterStatusHeading => 'Статус';

  @override
  String get filterTooltip => 'Фільтр';

  @override
  String get historyEmpty => 'Відправлень ще немає.';

  @override
  String htsCopied(String code) {
    return '$code скопійовано';
  }

  @override
  String get htsCopyTooltip => 'Скопіювати код';

  @override
  String get htsDisclaimer =>
      'Довідковий пошук за даними U.S. International Trade Commission. Відповідальність за правильну класифікацію несе відправник.';

  @override
  String get htsNoResults => 'Відповідних тарифних кодів немає.';

  @override
  String get htsPrompt => 'Знайдіть тарифний код вище.';

  @override
  String htsRateGeneral(String rate) {
    return 'Загальна $rate';
  }

  @override
  String htsRateOther(String rate) {
    return 'Інша $rate';
  }

  @override
  String htsRateSpecial(String rate) {
    return 'Пільгова $rate';
  }

  @override
  String get htsSearchButton => 'Шукати';

  @override
  String get htsSearchHint => 'наприклад, мідний дріт';

  @override
  String get htsSearchLabel => 'Пошук тарифних кодів';

  @override
  String htsUnavailable(int code) {
    return 'Тарифна служба недоступна (помилка $code). Спробуйте ще раз.';
  }

  @override
  String get insuranceAmountRange =>
      'Страхова сума має бути від 0,01 до 5 000 USD.';

  @override
  String get insuranceBuy => 'Придбати страхування';

  @override
  String get insuranceEmpty => 'Полісів ще немає.';

  @override
  String get insuranceFromAddress => 'Адреса відправника';

  @override
  String get insuranceNotEnabled =>
      'Цей обліковий запис EasyPost не має дозволу на окреме страхування. Попросіть службу підтримки EasyPost увімкнути його або додавайте страхування під час придбання етикетки.';

  @override
  String get insuranceStatusCancelled => 'Скасовано';

  @override
  String get insuranceStatusFailed => 'Помилка';

  @override
  String get insuranceStatusNew => 'Нове';

  @override
  String get insuranceStatusPending => 'Очікує';

  @override
  String get insuranceStatusPurchased => 'Оформлено';

  @override
  String get insuranceToAddress => 'Адреса одержувача';

  @override
  String get manifestBarcodeHeading => 'Сканувати під час забору';

  @override
  String get manifestBarcodeTip =>
      'Покажіть цей штрихкод водієві, щоб він міг його відсканувати.';

  @override
  String get manifestFieldAddress => 'Адреса відправлення';

  @override
  String get manifestNoTrackingCodes => 'Немає кодів відстеження';

  @override
  String get manifestShipmentPlural => 'відправлень';

  @override
  String get manifestShipmentSingular => 'відправлення';

  @override
  String get manifestStatusCreated => 'Створено';

  @override
  String get manifestStatusCreating => 'Створюється…';

  @override
  String get manifestStatusFailed => 'Помилка';

  @override
  String get manifestTrackingCodesHeading => 'Коди відстеження';

  @override
  String get manifestsEmpty => 'Маніфестів поки немає.';

  @override
  String get navClaims => 'Претензії';

  @override
  String get navHistory => 'Історія';

  @override
  String get navHts => 'Пошук HTS';

  @override
  String get navInsurance => 'Страхування';

  @override
  String get navManifests => 'Маніфести';

  @override
  String get navPickups => 'Забори';

  @override
  String get navRefunds => 'Повернення коштів';

  @override
  String get navReports => 'Звіти';

  @override
  String get navSectionManage => 'Відстеження та керування';

  @override
  String get navSectionShipping => 'Shipping';

  @override
  String get navSectionTools => 'Інструменти';

  @override
  String get navTracking => 'Відстеження';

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
  String get pairAction => 'Прив’язати';

  @override
  String get pairEnterReviewCode => 'Ввести код перевірки';

  @override
  String get pairInstructions =>
      'Відкрийте Easy-Post Desktop, виберіть «Прив’язати мобільний додаток» і відскануйте показаний QR-код.';

  @override
  String get pairReviewCodeHint => 'Код перевірки';

  @override
  String get pairReviewDialogTitle => 'Введення коду перевірки';

  @override
  String get pairTitle => 'Прив’язати до комп’ютера';

  @override
  String get pairingLostAction => 'Прив’язати знову';

  @override
  String get pairingLostBody =>
      'Його доступ відкликано або він більше не відповідає комп’ютеру. Прив’яжіть його знову, щоб бачити відправлення.';

  @override
  String get pairingLostTitle => 'Цей телефон більше не прив’язано';

  @override
  String pickupCancelBody(String id) {
    return 'Скасувати забір $id? Цю дію неможливо скасувати.';
  }

  @override
  String get pickupCancelConfirm => 'Скасувати забір';

  @override
  String get pickupCancelDone => 'Забір скасовано.';

  @override
  String get pickupCancelTitle => 'Скасувати забір?';

  @override
  String get pickupKeep => 'Залишити';

  @override
  String get pickupStatusCanceled => 'Скасовано';

  @override
  String get pickupStatusScheduled => 'Заплановано';

  @override
  String get pickupsEmpty => 'Заборів ще не заплановано.';

  @override
  String get refundStatusRefunded => 'Повернено';

  @override
  String get refundStatusRejected => 'Відхилено';

  @override
  String get refundStatusSubmitted => 'Надіслано';

  @override
  String get refundsEmpty => 'Повернення коштів ще не запитувалися.';

  @override
  String get reportsByCarrier => 'За перевізником';

  @override
  String reportsCarrierShipments(int count) {
    return 'Відправлення: $count';
  }

  @override
  String get reportsEmpty => 'Оплачених відправлень для звіту ще немає.';

  @override
  String get reportsRefundsPending => 'Очікувані повернення';

  @override
  String get reportsShipments => 'Відправлення';

  @override
  String get reportsTotalSpend => 'Загальні витрати';

  @override
  String get searchHint => 'Пошук';

  @override
  String get searchNoResults => 'За вашим запитом нічого не знайдено.';

  @override
  String get sortByCarrier => 'Сортувати за перевізником';

  @override
  String get sortByCode => 'Сортувати за номером відстеження';

  @override
  String get sortByStatus => 'Сортувати за статусом';

  @override
  String get sortByUpdated => 'Сортувати за останнім оновленням';

  @override
  String get sortTooltip => 'Сортування';

  @override
  String get statusAvailableForPickup => 'Готово до отримання';

  @override
  String get statusCancelled => 'Скасовано';

  @override
  String get statusDelivered => 'Доставлено';

  @override
  String get statusError => 'Помилка';

  @override
  String get statusFailure => 'Невдала доставка';

  @override
  String get statusInTransit => 'У дорозі';

  @override
  String get statusOutForDelivery => 'Курʼєр у дорозі';

  @override
  String get statusPreTransit => 'До відправлення';

  @override
  String get statusReturnToSender => 'Повернення відправнику';

  @override
  String get statusUnknown => 'Невідомо';

  @override
  String get trackersEmpty => 'Наразі не відстежується жодне відправлення.';

  @override
  String get trackersNoMatch => 'Нічого не відповідає поточним фільтрам.';

  @override
  String trackersShowing(int shown, int total) {
    return 'Показано $shown із $total';
  }

  @override
  String get unpairRevokeQueued =>
      'Відв’язано. Сервер недоступний, тому доступ цього телефона буде відкликано, щойно він знову буде в мережі.';

  @override
  String get validationDescribeIssue => 'Опишіть проблему';

  @override
  String get validationEnterAmount => 'Введіть суму';

  @override
  String get validationEnterEmail => 'Введіть електронну пошту';

  @override
  String get validationRequired => 'Обов’язково';
}
