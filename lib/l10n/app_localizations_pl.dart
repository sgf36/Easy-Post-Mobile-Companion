// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get actionCancel => 'Anuluj';

  @override
  String get appTitle => 'Easy-Post Mobile Companion';

  @override
  String get carrierUnknown => 'Nieznany przewoźnik';

  @override
  String get carrierUnknownShort => 'Nieznany';

  @override
  String get claimAttachmentNote =>
      'Roszczenia z tytułu uszkodzenia i kradzieży wymagają zdjęcia lub faktury jako dowodu. Złóż je w aplikacji na komputer, gdzie można dołączyć dokumenty.';

  @override
  String get claimAttachmentSnack =>
      'Roszczenia z tytułu uszkodzenia i kradzieży wymagają dowodu, który można dołączyć tylko w aplikacji na komputer. Roszczenie z tytułu zagubienia można złożyć tutaj.';

  @override
  String get claimStatusApproved => 'Zatwierdzone';

  @override
  String get claimStatusApprovedPartial => 'Częściowo zatwierdzone';

  @override
  String get claimStatusCancelled => 'Anulowane';

  @override
  String get claimStatusInReview => 'W trakcie rozpatrywania';

  @override
  String get claimStatusNeedsAction => 'Wymaga działania';

  @override
  String get claimStatusRejected => 'Odrzucone';

  @override
  String get claimStatusSubmitted => 'Wysłane';

  @override
  String get claimSubmit => 'Wyślij roszczenie';

  @override
  String get claimTypeDamage => 'Uszkodzenie';

  @override
  String get claimTypeLoss => 'Zagubienie';

  @override
  String get claimTypeTheft => 'Kradzież';

  @override
  String get claimsEmpty => 'Brak roszczeń.';

  @override
  String get claimsFile => 'Złóż roszczenie';

  @override
  String createdLabel(String date) {
    return 'Utworzono $date';
  }

  @override
  String get detailClaim => 'Roszczenie';

  @override
  String detailEstimatedDelivery(String date) {
    return 'Przewidywane doręczenie $date';
  }

  @override
  String get detailHistoryHeading => 'Historia';

  @override
  String get detailInsurancePolicy => 'Polisa ubezpieczeniowa';

  @override
  String get detailManifest => 'Manifest';

  @override
  String get detailMapUnavailable => 'Mapa niedostępna dla tych lokalizacji.';

  @override
  String get detailNoScanHistory => 'Brak zarejestrowanych skanów.';

  @override
  String get detailNothingFurther => 'Brak dalszych szczegółów.';

  @override
  String get detailPickup => 'Odbiór';

  @override
  String get detailRefund => 'Wniosek o zwrot';

  @override
  String get detailShipment => 'Przesyłka';

  @override
  String detailViewOn(String name) {
    return 'Zobacz na stronie $name';
  }

  @override
  String get detailSignature => 'Podpis';

  @override
  String get detailDeliveryPhoto => 'Zdjęcie doręczenia';

  @override
  String get detailEvidenceGone => 'To zdjęcie nie jest już dostępne.';

  @override
  String detailSignedBy(String name) {
    return 'Podpisano przez $name';
  }

  @override
  String get drawerUnpair => 'Odłącz to urządzenie';

  @override
  String get errorForbidden =>
      'Ta operacja nie jest dozwolona z poziomu aplikacji.';

  @override
  String get errorNotPaired =>
      'To urządzenie nie jest już sparowane. Sparuj je ponownie z komputera.';

  @override
  String get errorNotPairedShort => 'To urządzenie nie jest już sparowane.';

  @override
  String get errorPairingCodeInvalid =>
      'Ten kod parowania jest nieprawidłowy lub wygasł. Wygeneruj nowy na komputerze.';

  @override
  String errorRequestFailed(int code) {
    return 'Żądanie nie powiodło się (błąd $code).';
  }

  @override
  String get errorReviewCodeRejected =>
      'Ten kod recenzenta nie został przyjęty.';

  @override
  String get errorUnexpectedPairingResponse =>
      'Nieoczekiwana odpowiedź usługi parowania.';

  @override
  String etaLabel(String date) {
    return 'Przew. $date';
  }

  @override
  String get fieldAmount => 'Kwota';

  @override
  String get fieldAmountUsd => 'Kwota (USD)';

  @override
  String get fieldCarrier => 'Przewoźnik';

  @override
  String get fieldCarrierHint => 'Przewoźnik (np. USPS)';

  @override
  String get fieldCity => 'Miasto';

  @override
  String get fieldContactEmail => 'E-mail kontaktowy';

  @override
  String get fieldCost => 'Koszt';

  @override
  String get fieldCountryIso => 'Kraj (ISO, np. US)';

  @override
  String get fieldCreated => 'Utworzono';

  @override
  String get fieldDescription => 'Opis';

  @override
  String get fieldInsuredAmount => 'Suma ubezpieczenia (USD)';

  @override
  String get fieldLastUpdated => 'Ostatnia aktualizacja';

  @override
  String get fieldName => 'Nazwa';

  @override
  String get fieldPickupWindow => 'Okno odbioru';

  @override
  String get fieldPostcode => 'Kod pocztowy';

  @override
  String get fieldProvider => 'Dostawca';

  @override
  String get fieldReference => 'Numer referencyjny';

  @override
  String get fieldRefundStatus => 'Zwrot';

  @override
  String get fieldService => 'Usługa';

  @override
  String get fieldStateRegion => 'Stan / region';

  @override
  String get fieldStatus => 'Status';

  @override
  String get fieldStreet => 'Ulica';

  @override
  String get fieldTrackingCode => 'Numer śledzenia';

  @override
  String get fieldType => 'Typ';

  @override
  String get filterCarrierHeading => 'Przewoźnik';

  @override
  String get filterHideDelivered => 'Ukryj doręczone';

  @override
  String get filterReset => 'Wyczyść filtry';

  @override
  String get filterStatusHeading => 'Status';

  @override
  String get filterTooltip => 'Filtruj';

  @override
  String get historyEmpty => 'Brak przesyłek.';

  @override
  String htsCopied(String code) {
    return 'Skopiowano $code';
  }

  @override
  String get htsCopyTooltip => 'Kopiuj kod';

  @override
  String get htsDisclaimer =>
      'Wyszukiwanie referencyjne w U.S. International Trade Commission. Prawidłowa klasyfikacja pozostaje obowiązkiem nadawcy.';

  @override
  String get htsNoResults => 'Brak pasujących kodów taryfowych.';

  @override
  String get htsPrompt => 'Wyszukaj kod taryfowy powyżej.';

  @override
  String htsRateGeneral(String rate) {
    return 'Ogólna $rate';
  }

  @override
  String htsRateOther(String rate) {
    return 'Inna $rate';
  }

  @override
  String htsRateSpecial(String rate) {
    return 'Preferencyjna $rate';
  }

  @override
  String get htsSearchButton => 'Szukaj';

  @override
  String get htsSearchHint => 'np. drut miedziany';

  @override
  String get htsSearchLabel => 'Szukaj kodów taryfowych';

  @override
  String htsUnavailable(int code) {
    return 'Usługa taryfowa jest niedostępna (błąd $code). Spróbuj ponownie.';
  }

  @override
  String get insuranceAmountRange =>
      'Suma ubezpieczenia musi mieścić się między 0,01 a 5000 USD.';

  @override
  String get insuranceBuy => 'Kup ubezpieczenie';

  @override
  String get insuranceEmpty => 'Brak polis.';

  @override
  String get insuranceFromAddress => 'Adres nadawcy';

  @override
  String get insuranceNotEnabled =>
      'To konto EasyPost nie ma włączonego samodzielnego ubezpieczenia. Poproś pomoc techniczną EasyPost o włączenie tej opcji lub dodaj ubezpieczenie przy zakupie etykiety.';

  @override
  String get insuranceStatusCancelled => 'Anulowane';

  @override
  String get insuranceStatusFailed => 'Nieudane';

  @override
  String get insuranceStatusNew => 'Nowe';

  @override
  String get insuranceStatusPending => 'Oczekujące';

  @override
  String get insuranceStatusPurchased => 'Zakupione';

  @override
  String get insuranceToAddress => 'Adres odbiorcy';

  @override
  String get manifestBarcodeHeading => 'Zeskanuj przy odbiorze';

  @override
  String get manifestBarcodeTip =>
      'Pokaż ten kod kreskowy kierowcy, aby mógł go zeskanować.';

  @override
  String get manifestFieldAddress => 'Adres nadania';

  @override
  String get manifestNoTrackingCodes => 'Brak numerów śledzenia';

  @override
  String get manifestShipmentPlural => 'przesyłek';

  @override
  String get manifestShipmentSingular => 'przesyłka';

  @override
  String get manifestStatusCreated => 'Utworzono';

  @override
  String get manifestStatusCreating => 'Tworzenie…';

  @override
  String get manifestStatusFailed => 'Niepowodzenie';

  @override
  String get manifestTrackingCodesHeading => 'Numery śledzenia';

  @override
  String get manifestsEmpty => 'Brak manifestów.';

  @override
  String get navClaims => 'Roszczenia';

  @override
  String get navHistory => 'Historia';

  @override
  String get navHts => 'Wyszukiwanie HTS';

  @override
  String get navInsurance => 'Ubezpieczenie';

  @override
  String get navManifests => 'Manifesty';

  @override
  String get navPickups => 'Odbiory';

  @override
  String get navRefunds => 'Zwroty';

  @override
  String get navReports => 'Raporty';

  @override
  String get navSectionManage => 'Śledzenie i zarządzanie';

  @override
  String get navSectionShipping => 'Shipping';

  @override
  String get navSectionTools => 'Narzędzia';

  @override
  String get navTracking => 'Śledzenie';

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
  String get pairAction => 'Sparuj';

  @override
  String get pairEnterReviewCode => 'Zamiast tego wpisz kod recenzenta';

  @override
  String get pairInstructions =>
      'Otwórz Easy-Post Desktop, wybierz „Sparuj aplikację mobilną” i zeskanuj wyświetlony kod QR.';

  @override
  String get pairReviewCodeHint => 'Kod recenzenta';

  @override
  String get pairReviewDialogTitle => 'Wpisz kod recenzenta';

  @override
  String get pairTitle => 'Sparuj z komputerem';

  @override
  String get pairingLostAction => 'Sparuj ponownie';

  @override
  String get pairingLostBody =>
      'Jego dostęp został cofnięty lub nie odpowiada już komputerowi. Sparuj go ponownie, aby zobaczyć przesyłki.';

  @override
  String get pairingLostTitle => 'Ten telefon nie jest już sparowany';

  @override
  String pickupCancelBody(String id) {
    return 'Anulować odbiór $id? Tej operacji nie można cofnąć.';
  }

  @override
  String get pickupCancelConfirm => 'Anuluj odbiór';

  @override
  String get pickupCancelDone => 'Odbiór anulowany.';

  @override
  String get pickupCancelTitle => 'Anulować odbiór?';

  @override
  String get pickupKeep => 'Zachowaj';

  @override
  String get pickupStatusCanceled => 'Anulowany';

  @override
  String get pickupStatusScheduled => 'Zaplanowany';

  @override
  String get pickupsEmpty => 'Nie zaplanowano jeszcze żadnych odbiorów.';

  @override
  String get refundStatusRefunded => 'Zwrócono';

  @override
  String get refundStatusRejected => 'Odrzucono';

  @override
  String get refundStatusSubmitted => 'Wysłano';

  @override
  String get refundsEmpty => 'Nie zażądano jeszcze żadnych zwrotów.';

  @override
  String get reportsByCarrier => 'Według przewoźnika';

  @override
  String reportsCarrierShipments(int count) {
    return 'Przesyłki: $count';
  }

  @override
  String get reportsEmpty => 'Brak zakupionych przesyłek do zaraportowania.';

  @override
  String get reportsRefundsPending => 'Oczekujące zwroty';

  @override
  String get reportsShipments => 'Przesyłki';

  @override
  String get reportsTotalSpend => 'Łączne wydatki';

  @override
  String get searchHint => 'Szukaj';

  @override
  String get searchNoResults => 'Brak wyników dla tego wyszukiwania.';

  @override
  String get sortByCarrier => 'Sortuj według przewoźnika';

  @override
  String get sortByCode => 'Sortuj według numeru śledzenia';

  @override
  String get sortByStatus => 'Sortuj według statusu';

  @override
  String get sortByUpdated => 'Sortuj według ostatniej aktualizacji';

  @override
  String get sortTooltip => 'Sortuj';

  @override
  String get statusAvailableForPickup => 'Do odbioru';

  @override
  String get statusCancelled => 'Anulowano';

  @override
  String get statusDelivered => 'Doręczono';

  @override
  String get statusError => 'Błąd';

  @override
  String get statusFailure => 'Niepowodzenie';

  @override
  String get statusInTransit => 'W drodze';

  @override
  String get statusOutForDelivery => 'W doręczeniu';

  @override
  String get statusPreTransit => 'Przed wysyłką';

  @override
  String get statusReturnToSender => 'Zwrot do nadawcy';

  @override
  String get statusUnknown => 'Nieznane';

  @override
  String get trackersEmpty => 'Żadna przesyłka nie jest jeszcze śledzona.';

  @override
  String get trackersNoMatch => 'Nic nie pasuje do bieżących filtrów.';

  @override
  String trackersShowing(int shown, int total) {
    return 'Widoczne $shown z $total';
  }

  @override
  String get unpairRevokeQueued =>
      'Odłączono. Serwer był nieosiągalny, więc dostęp tego telefonu zostanie cofnięty, gdy tylko wróci do sieci.';

  @override
  String get validationDescribeIssue => 'Opisz problem';

  @override
  String get validationEnterAmount => 'Podaj kwotę';

  @override
  String get validationEnterEmail => 'Podaj adres e-mail';

  @override
  String get validationRequired => 'Wymagane';
}
