// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get actionCancel => 'Abbrechen';

  @override
  String get appTitle => 'Easy-Post Mobile Companion';

  @override
  String get carrierUnknown => 'Unbekannter Versanddienstleister';

  @override
  String get carrierUnknownShort => 'Unbekannt';

  @override
  String get claimAttachmentNote =>
      'Bei Beschädigung und Diebstahl ist ein Foto oder eine Rechnung als Nachweis erforderlich. Melden Sie diese Fälle in der Desktop-App, wo Dokumente angehängt werden können.';

  @override
  String get claimAttachmentSnack =>
      'Bei Beschädigung und Diebstahl ist ein Nachweis erforderlich, der nur in der Desktop-App angehängt werden kann. Ein Verlustfall kann hier gemeldet werden.';

  @override
  String get claimStatusApproved => 'Genehmigt';

  @override
  String get claimStatusApprovedPartial => 'Teilweise genehmigt';

  @override
  String get claimStatusCancelled => 'Storniert';

  @override
  String get claimStatusInReview => 'In Prüfung';

  @override
  String get claimStatusNeedsAction => 'Handlung erforderlich';

  @override
  String get claimStatusRejected => 'Abgelehnt';

  @override
  String get claimStatusSubmitted => 'Eingereicht';

  @override
  String get claimSubmit => 'Schadensfall einreichen';

  @override
  String get claimTypeDamage => 'Beschädigung';

  @override
  String get claimTypeLoss => 'Verlust';

  @override
  String get claimTypeTheft => 'Diebstahl';

  @override
  String get claimsEmpty => 'Noch keine Schadensfälle.';

  @override
  String get claimsFile => 'Schadensfall melden';

  @override
  String createdLabel(String date) {
    return 'Erstellt $date';
  }

  @override
  String get detailClaim => 'Schadensfall';

  @override
  String detailEstimatedDelivery(String date) {
    return 'Voraussichtliche Zustellung $date';
  }

  @override
  String get detailHistoryHeading => 'Verlauf';

  @override
  String get detailInsurancePolicy => 'Versicherungspolice';

  @override
  String get detailManifest => 'Manifest';

  @override
  String get detailMapUnavailable =>
      'Für diese Orte ist keine Karte verfügbar.';

  @override
  String get detailNoScanHistory => 'Noch keine Scan-Ereignisse.';

  @override
  String get detailNothingFurther => 'Keine weiteren Angaben.';

  @override
  String get detailPickup => 'Abholung';

  @override
  String get detailRefund => 'Erstattungsantrag';

  @override
  String get detailShipment => 'Sendung';

  @override
  String detailViewOn(String name) {
    return 'Bei $name ansehen';
  }

  @override
  String get detailSignature => 'Unterschrift';

  @override
  String get detailDeliveryPhoto => 'Zustellfoto';

  @override
  String get detailEvidenceGone => 'Dieses Bild ist nicht mehr verfügbar.';

  @override
  String detailSignedBy(String name) {
    return 'Unterschrieben von $name';
  }

  @override
  String get drawerUnpair => 'Kopplung dieses Geräts aufheben';

  @override
  String get errorForbidden => 'Diese Aktion ist aus der App nicht zulässig.';

  @override
  String get errorNotPaired =>
      'Dieses Gerät ist nicht mehr gekoppelt. Koppeln Sie es erneut vom Desktop aus.';

  @override
  String get errorNotPairedShort => 'Dieses Gerät ist nicht mehr gekoppelt.';

  @override
  String get errorPairingCodeInvalid =>
      'Dieser Kopplungscode ist ungültig oder abgelaufen. Erzeugen Sie auf dem Desktop einen neuen.';

  @override
  String errorRequestFailed(int code) {
    return 'Anfrage fehlgeschlagen (Fehler $code).';
  }

  @override
  String get errorReviewCodeRejected =>
      'Dieser Prüfcode wurde nicht akzeptiert.';

  @override
  String get errorUnexpectedPairingResponse =>
      'Unerwartete Antwort des Kopplungsdienstes.';

  @override
  String etaLabel(String date) {
    return 'Vsl. $date';
  }

  @override
  String get fieldAmount => 'Betrag';

  @override
  String get fieldAmountUsd => 'Betrag (USD)';

  @override
  String get fieldCarrier => 'Versanddienstleister';

  @override
  String get fieldCarrierHint => 'Versanddienstleister (z. B. USPS)';

  @override
  String get fieldCity => 'Stadt';

  @override
  String get fieldContactEmail => 'Kontakt-E-Mail';

  @override
  String get fieldCost => 'Kosten';

  @override
  String get fieldCountryIso => 'Land (ISO, z. B. US)';

  @override
  String get fieldCreated => 'Erstellt';

  @override
  String get fieldDescription => 'Beschreibung';

  @override
  String get fieldInsuredAmount => 'Versicherungswert (USD)';

  @override
  String get fieldLastUpdated => 'Zuletzt aktualisiert';

  @override
  String get fieldName => 'Name';

  @override
  String get fieldPickupWindow => 'Abholzeitraum';

  @override
  String get fieldPostcode => 'Postleitzahl';

  @override
  String get fieldProvider => 'Anbieter';

  @override
  String get fieldReference => 'Referenz';

  @override
  String get fieldRefundStatus => 'Erstattung';

  @override
  String get fieldService => 'Service';

  @override
  String get fieldStateRegion => 'Bundesland / Region';

  @override
  String get fieldStatus => 'Status';

  @override
  String get fieldStreet => 'Straße';

  @override
  String get fieldTrackingCode => 'Sendungsnummer';

  @override
  String get fieldType => 'Art';

  @override
  String get filterCarrierHeading => 'Versanddienstleister';

  @override
  String get filterHideDelivered => 'Zugestellte ausblenden';

  @override
  String get filterReset => 'Filter zurücksetzen';

  @override
  String get filterStatusHeading => 'Status';

  @override
  String get filterTooltip => 'Filtern';

  @override
  String get historyEmpty => 'Noch keine Sendungen.';

  @override
  String htsCopied(String code) {
    return '$code kopiert';
  }

  @override
  String get htsCopyTooltip => 'Code kopieren';

  @override
  String get htsDisclaimer =>
      'Referenzsuche der U.S. International Trade Commission. Die richtige Einreihung bleibt Sache des Versenders.';

  @override
  String get htsNoResults => 'Keine passenden Zolltarifnummern.';

  @override
  String get htsPrompt => 'Suchen Sie oben nach einer Zolltarifnummer.';

  @override
  String htsRateGeneral(String rate) {
    return 'Allgemein $rate';
  }

  @override
  String htsRateOther(String rate) {
    return 'Andere $rate';
  }

  @override
  String htsRateSpecial(String rate) {
    return 'Sondersatz $rate';
  }

  @override
  String get htsSearchButton => 'Suchen';

  @override
  String get htsSearchHint => 'z. B. Kupferdraht';

  @override
  String get htsSearchLabel => 'Zolltarifnummern suchen';

  @override
  String htsUnavailable(int code) {
    return 'Der Zolltarifdienst ist nicht verfügbar (Fehler $code). Bitte erneut versuchen.';
  }

  @override
  String get insuranceAmountRange =>
      'Der Versicherungswert muss zwischen 0,01 und 5.000 USD liegen.';

  @override
  String get insuranceBuy => 'Versicherung abschließen';

  @override
  String get insuranceEmpty => 'Noch keine Versicherungen.';

  @override
  String get insuranceFromAddress => 'Absenderadresse';

  @override
  String get insuranceNotEnabled =>
      'Dieses EasyPost-Konto ist nicht für eigenständige Versicherungen freigeschaltet. Bitten Sie den EasyPost-Support um die Freischaltung oder fügen Sie die Versicherung stattdessen beim Kauf des Etiketts hinzu.';

  @override
  String get insuranceStatusCancelled => 'Storniert';

  @override
  String get insuranceStatusFailed => 'Fehlgeschlagen';

  @override
  String get insuranceStatusNew => 'Neu';

  @override
  String get insuranceStatusPending => 'Ausstehend';

  @override
  String get insuranceStatusPurchased => 'Abgeschlossen';

  @override
  String get insuranceToAddress => 'Empfängeradresse';

  @override
  String get manifestBarcodeHeading => 'Bei Abholung scannen';

  @override
  String get manifestBarcodeTip =>
      'Zeigen Sie diesen Barcode dem Abholfahrer zum Scannen.';

  @override
  String get manifestFieldAddress => 'Absenderadresse';

  @override
  String get manifestNoTrackingCodes => 'Keine Sendungsnummern';

  @override
  String get manifestShipmentPlural => 'Sendungen';

  @override
  String get manifestShipmentSingular => 'Sendung';

  @override
  String get manifestStatusCreated => 'Erstellt';

  @override
  String get manifestStatusCreating => 'Wird erstellt…';

  @override
  String get manifestStatusFailed => 'Fehlgeschlagen';

  @override
  String get manifestTrackingCodesHeading => 'Sendungsnummern';

  @override
  String get manifestsEmpty => 'Noch keine Manifeste.';

  @override
  String get navClaims => 'Schadensfälle';

  @override
  String get navHistory => 'Verlauf';

  @override
  String get navHts => 'HTS-Suche';

  @override
  String get navInsurance => 'Versicherung';

  @override
  String get navManifests => 'Manifeste';

  @override
  String get navPickups => 'Abholungen';

  @override
  String get navRefunds => 'Erstattungen';

  @override
  String get navReports => 'Berichte';

  @override
  String get navSectionManage => 'Verfolgen & verwalten';

  @override
  String get navSectionShipping => 'Shipping';

  @override
  String get navSectionTools => 'Werkzeuge';

  @override
  String get navTracking => 'Sendungsverfolgung';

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
  String get navDashboard => 'Übersicht';

  @override
  String get navBatch => 'Stapel';

  @override
  String get addressBookEmpty =>
      'Noch keine gespeicherten Adressen. Fügen Sie eine hinzu, um sie beim Erstellen eines Versands zu verwenden.';

  @override
  String get addressBookAdd => 'Adresse hinzufügen';

  @override
  String get addressBookLabel => 'Bezeichnung (optional)';

  @override
  String get addressBookSave => 'Adresse bearbeiten';

  @override
  String get addressBookDelete => 'Löschen';

  @override
  String get addressBookVerify => 'Prüfen und speichern';

  @override
  String get addressBookVerifyFailed =>
      'Diese Adresse konnte nicht geprüft werden';

  @override
  String get addressBookSaveAnyway => 'Trotzdem speichern';

  @override
  String get addressBookVerified => 'Geprüft';

  @override
  String get addressBookPickFrom => 'Gespeicherte Absenderadresse verwenden';

  @override
  String get addressBookPickTo => 'Gespeicherte Empfängeradresse verwenden';

  @override
  String get addressBookUnsaved => 'Adresse eingeben';

  @override
  String get customsHeading => 'Zoll';

  @override
  String get customsDescription => 'Inhalt';

  @override
  String get customsQuantity => 'Menge';

  @override
  String get customsValue => 'Wert';

  @override
  String get customsSigner => 'Zollunterzeichner';

  @override
  String get customsNeedSigner =>
      'Internationale Sendungen brauchen einen Zollunterzeichner.';

  @override
  String get customsNeedItem => 'Fügen Sie mindestens einen Zollartikel hinzu.';

  @override
  String get customsInternational =>
      'Das Ziel liegt in einem anderen Land, daher ist eine Zollerklärung erforderlich.';

  @override
  String get fieldHsTariff => 'HS-Tarif (optional)';

  @override
  String get fieldOriginCountry => 'Ursprungsland';

  @override
  String get unlockTitle => 'Produktionsfreischaltung';

  @override
  String get unlockBody =>
      'Ein einmaliger Google-Play-Kauf schaltet echtes Porto frei. Der Testmodus bleibt kostenlos.';

  @override
  String get unlockBuy => 'Freischalten';

  @override
  String get unlockRestore => 'Kauf wiederherstellen';

  @override
  String get unlockOwned => 'Produktion freigeschaltet';

  @override
  String get unlockOwnedHint =>
      'Dieses Tablet kann mit einem Produktions-API-Schlüssel echte Etiketten kaufen.';

  @override
  String get unlockNeed =>
      'Schalten Sie die Produktion auf diesem Tablet frei, bevor Sie in den Produktionsmodus wechseln.';

  @override
  String get unlockFailed =>
      'Der Kauf wurde nicht abgeschlossen. Versuchen Sie es erneut oder stellen Sie einen vorhandenen Kauf wieder her.';

  @override
  String get dashboardEmpty =>
      'Noch keine Sendungen. Erstellen Sie eine, um Preise zu sehen und ein Etikett zu kaufen.';

  @override
  String get dashboardShipments => 'Sendungen';

  @override
  String get dashboardOpenTrackers => 'Unterwegs';

  @override
  String get dashboardProblems => 'Handlungsbedarf';

  @override
  String get dashboardRecent => 'Letzte Etiketten';

  @override
  String get dashboardPendingRefunds => 'Offene Erstattungen';

  @override
  String get dashboardSpend => 'Ausgaben';

  @override
  String get batchEmpty => 'Noch keine Stapel.';

  @override
  String get batchCreate => 'Stapel erstellen';

  @override
  String get batchFrom => 'Absenderadresse';

  @override
  String get batchAddRow => 'Empfänger hinzufügen';

  @override
  String get batchBuy => 'Stapel kaufen';

  @override
  String get batchCreated => 'Stapel erstellt.';

  @override
  String get batchExisting => 'Vorhandene Stapel';

  @override
  String get pairAction => 'Koppeln';

  @override
  String get pairEnterReviewCode => 'Stattdessen Prüfcode eingeben';

  @override
  String get pairInstructions =>
      'Öffnen Sie Easy-Post Desktop, wählen Sie „Mobile App koppeln“ und scannen Sie den dort angezeigten QR-Code.';

  @override
  String get pairReviewCodeHint => 'Prüfcode';

  @override
  String get pairReviewDialogTitle => 'Prüfcode eingeben';

  @override
  String get pairTitle => 'Mit Desktop koppeln';

  @override
  String get pairingLostAction => 'Erneut koppeln';

  @override
  String get pairingLostBody =>
      'Sein Zugriff wurde widerrufen oder passt nicht mehr zum Desktop. Koppeln Sie es erneut, um Ihre Sendungen zu sehen.';

  @override
  String get pairingLostTitle => 'Dieses Telefon ist nicht mehr gekoppelt';

  @override
  String pickupCancelBody(String id) {
    return 'Abholung $id stornieren? Das kann nicht rückgängig gemacht werden.';
  }

  @override
  String get pickupCancelConfirm => 'Abholung stornieren';

  @override
  String get pickupCancelDone => 'Abholung storniert.';

  @override
  String get pickupCancelTitle => 'Abholung stornieren?';

  @override
  String get pickupKeep => 'Behalten';

  @override
  String get pickupStatusCanceled => 'Storniert';

  @override
  String get pickupStatusScheduled => 'Geplant';

  @override
  String get pickupsEmpty => 'Noch keine Abholungen geplant.';

  @override
  String get refundStatusRefunded => 'Erstattet';

  @override
  String get refundStatusRejected => 'Abgelehnt';

  @override
  String get refundStatusSubmitted => 'Eingereicht';

  @override
  String get refundsEmpty => 'Es wurden noch keine Erstattungen beantragt.';

  @override
  String get reportsByCarrier => 'Nach Versanddienstleister';

  @override
  String reportsCarrierShipments(int count) {
    return 'Sendungen: $count';
  }

  @override
  String get reportsEmpty =>
      'Noch keine gekauften Sendungen für einen Bericht.';

  @override
  String get reportsRefundsPending => 'Ausstehende Erstattungen';

  @override
  String get reportsShipments => 'Sendungen';

  @override
  String get reportsTotalSpend => 'Gesamtausgaben';

  @override
  String get searchHint => 'Suchen';

  @override
  String get searchNoResults => 'Keine Ergebnisse für Ihre Suche.';

  @override
  String get sortByCarrier => 'Nach Versanddienstleister sortieren';

  @override
  String get sortByCode => 'Nach Sendungsnummer sortieren';

  @override
  String get sortByStatus => 'Nach Status sortieren';

  @override
  String get sortByUpdated => 'Nach Aktualisierung sortieren';

  @override
  String get sortTooltip => 'Sortieren';

  @override
  String get statusAvailableForPickup => 'Zur Abholung bereit';

  @override
  String get statusCancelled => 'Storniert';

  @override
  String get statusDelivered => 'Zugestellt';

  @override
  String get statusError => 'Fehler';

  @override
  String get statusFailure => 'Fehlgeschlagen';

  @override
  String get statusInTransit => 'Unterwegs';

  @override
  String get statusOutForDelivery => 'In Zustellung';

  @override
  String get statusPreTransit => 'Vor dem Transport';

  @override
  String get statusReturnToSender => 'Rücksendung an Absender';

  @override
  String get statusUnknown => 'Unbekannt';

  @override
  String get trackersEmpty => 'Es werden noch keine Sendungen verfolgt.';

  @override
  String get trackersNoMatch => 'Nichts entspricht den aktuellen Filtern.';

  @override
  String trackersShowing(int shown, int total) {
    return '$shown von $total angezeigt';
  }

  @override
  String get unpairRevokeQueued =>
      'Kopplung aufgehoben. Der Server war nicht erreichbar. Der Zugriff dieses Telefons wird widerrufen, sobald es wieder online ist.';

  @override
  String get validationDescribeIssue => 'Beschreiben Sie das Problem';

  @override
  String get validationEnterAmount => 'Betrag eingeben';

  @override
  String get validationEnterEmail => 'E-Mail-Adresse eingeben';

  @override
  String get validationRequired => 'Erforderlich';
}
