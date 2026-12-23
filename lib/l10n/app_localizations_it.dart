// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get actionCancel => 'Annulla';

  @override
  String get appTitle => 'Easy-Post Mobile Companion';

  @override
  String get carrierUnknown => 'Corriere sconosciuto';

  @override
  String get carrierUnknownShort => 'Sconosciuto';

  @override
  String get claimAttachmentNote =>
      'I reclami per danno e furto richiedono una foto o una fattura a supporto. Presentali dall’app desktop, dove è possibile allegare documenti.';

  @override
  String get claimAttachmentSnack =>
      'I reclami per danno e furto richiedono un documento di supporto, allegabile solo dall’app desktop. Un reclamo per smarrimento può essere presentato qui.';

  @override
  String get claimStatusApproved => 'Approvato';

  @override
  String get claimStatusApprovedPartial => 'Approvato in parte';

  @override
  String get claimStatusCancelled => 'Annullato';

  @override
  String get claimStatusInReview => 'In revisione';

  @override
  String get claimStatusNeedsAction => 'Azione richiesta';

  @override
  String get claimStatusRejected => 'Rifiutato';

  @override
  String get claimStatusSubmitted => 'Inviato';

  @override
  String get claimSubmit => 'Presenta reclamo';

  @override
  String get claimTypeDamage => 'Danno';

  @override
  String get claimTypeLoss => 'Smarrimento';

  @override
  String get claimTypeTheft => 'Furto';

  @override
  String get claimsEmpty => 'Ancora nessun reclamo.';

  @override
  String get claimsFile => 'Presenta un reclamo';

  @override
  String createdLabel(String date) {
    return 'Creato $date';
  }

  @override
  String get detailClaim => 'Reclamo';

  @override
  String detailEstimatedDelivery(String date) {
    return 'Consegna stimata $date';
  }

  @override
  String get detailHistoryHeading => 'Cronologia';

  @override
  String get detailInsurancePolicy => 'Polizza assicurativa';

  @override
  String get detailManifest => 'Manifesto';

  @override
  String get detailMapUnavailable =>
      'Mappa non disponibile per queste località.';

  @override
  String get detailNoScanHistory => 'Ancora nessuna scansione.';

  @override
  String get detailNothingFurther => 'Nessun altro dettaglio.';

  @override
  String get detailPickup => 'Ritiro';

  @override
  String get detailRefund => 'Richiesta di rimborso';

  @override
  String get detailShipment => 'Spedizione';

  @override
  String detailViewOn(String name) {
    return 'Vedi su $name';
  }

  @override
  String get detailSignature => 'Firma';

  @override
  String get detailDeliveryPhoto => 'Foto della consegna';

  @override
  String get detailEvidenceGone => 'Questa immagine non è più disponibile.';

  @override
  String detailSignedBy(String name) {
    return 'Firmato da $name';
  }

  @override
  String get drawerUnpair => 'Scollega questo dispositivo';

  @override
  String get errorForbidden => 'Questa azione non è consentita dall’app.';

  @override
  String get errorNotPaired =>
      'Questo dispositivo non è più associato. Associalo di nuovo dal desktop.';

  @override
  String get errorNotPairedShort => 'Questo dispositivo non è più associato.';

  @override
  String get errorPairingCodeInvalid =>
      'Questo codice di associazione non è valido o è scaduto. Generane uno nuovo sul desktop.';

  @override
  String errorRequestFailed(int code) {
    return 'Richiesta non riuscita (errore $code).';
  }

  @override
  String get errorReviewCodeRejected =>
      'Questo codice di revisione non è stato accettato.';

  @override
  String get errorUnexpectedPairingResponse =>
      'Risposta inattesa dal servizio di associazione.';

  @override
  String etaLabel(String date) {
    return 'Prev. $date';
  }

  @override
  String get fieldAmount => 'Importo';

  @override
  String get fieldAmountUsd => 'Importo (USD)';

  @override
  String get fieldCarrier => 'Corriere';

  @override
  String get fieldCarrierHint => 'Corriere (es. USPS)';

  @override
  String get fieldCity => 'Città';

  @override
  String get fieldContactEmail => 'Email di contatto';

  @override
  String get fieldCost => 'Costo';

  @override
  String get fieldCountryIso => 'Paese (ISO, es. US)';

  @override
  String get fieldCreated => 'Creato';

  @override
  String get fieldDescription => 'Descrizione';

  @override
  String get fieldInsuredAmount => 'Valore assicurato (USD)';

  @override
  String get fieldLastUpdated => 'Ultimo aggiornamento';

  @override
  String get fieldName => 'Nome';

  @override
  String get fieldPickupWindow => 'Finestra di ritiro';

  @override
  String get fieldPostcode => 'CAP';

  @override
  String get fieldProvider => 'Fornitore';

  @override
  String get fieldReference => 'Riferimento';

  @override
  String get fieldRefundStatus => 'Rimborso';

  @override
  String get fieldService => 'Servizio';

  @override
  String get fieldStateRegion => 'Stato / regione';

  @override
  String get fieldStatus => 'Stato';

  @override
  String get fieldStreet => 'Via';

  @override
  String get fieldTrackingCode => 'Numero di tracciamento';

  @override
  String get fieldType => 'Tipo';

  @override
  String get filterCarrierHeading => 'Corriere';

  @override
  String get filterHideDelivered => 'Nascondi i consegnati';

  @override
  String get filterReset => 'Reimposta i filtri';

  @override
  String get filterStatusHeading => 'Stato';

  @override
  String get filterTooltip => 'Filtra';

  @override
  String get historyEmpty => 'Ancora nessuna spedizione.';

  @override
  String htsCopied(String code) {
    return '$code copiato';
  }

  @override
  String get htsCopyTooltip => 'Copia codice';

  @override
  String get htsDisclaimer =>
      'Ricerca di riferimento della U.S. International Trade Commission. La corretta classificazione resta responsabilità del mittente.';

  @override
  String get htsNoResults => 'Nessun codice tariffario corrispondente.';

  @override
  String get htsPrompt => 'Cerca un codice tariffario qui sopra.';

  @override
  String htsRateGeneral(String rate) {
    return 'Generale $rate';
  }

  @override
  String htsRateOther(String rate) {
    return 'Altro $rate';
  }

  @override
  String htsRateSpecial(String rate) {
    return 'Speciale $rate';
  }

  @override
  String get htsSearchButton => 'Cerca';

  @override
  String get htsSearchHint => 'es. filo di rame';

  @override
  String get htsSearchLabel => 'Cerca codici tariffari';

  @override
  String htsUnavailable(int code) {
    return 'Il servizio tariffario non è disponibile (errore $code). Riprova.';
  }

  @override
  String get insuranceAmountRange =>
      'Il valore assicurato deve essere compreso tra 0,01 e 5.000 USD.';

  @override
  String get insuranceBuy => 'Acquista assicurazione';

  @override
  String get insuranceEmpty => 'Ancora nessuna polizza.';

  @override
  String get insuranceFromAddress => 'Indirizzo del mittente';

  @override
  String get insuranceNotEnabled =>
      'Questo account EasyPost non è abilitato all’assicurazione indipendente. Chiedi al supporto EasyPost di abilitarla, oppure aggiungi l’assicurazione al momento dell’acquisto dell’etichetta.';

  @override
  String get insuranceStatusCancelled => 'Annullata';

  @override
  String get insuranceStatusFailed => 'Non riuscita';

  @override
  String get insuranceStatusNew => 'Nuova';

  @override
  String get insuranceStatusPending => 'In attesa';

  @override
  String get insuranceStatusPurchased => 'Acquistata';

  @override
  String get insuranceToAddress => 'Indirizzo del destinatario';

  @override
  String get manifestBarcodeHeading => 'Scansiona al ritiro';

  @override
  String get manifestBarcodeTip =>
      'Mostra questo codice a barre al corriere per la scansione.';

  @override
  String get manifestFieldAddress => 'Indirizzo di origine';

  @override
  String get manifestNoTrackingCodes => 'Nessun codice di tracciamento';

  @override
  String get manifestShipmentPlural => 'spedizioni';

  @override
  String get manifestShipmentSingular => 'spedizione';

  @override
  String get manifestStatusCreated => 'Creato';

  @override
  String get manifestStatusCreating => 'In creazione…';

  @override
  String get manifestStatusFailed => 'Fallito';

  @override
  String get manifestTrackingCodesHeading => 'Codici di tracciamento';

  @override
  String get manifestsEmpty => 'Nessun manifesto ancora.';

  @override
  String get navClaims => 'Reclami';

  @override
  String get navHistory => 'Cronologia';

  @override
  String get navHts => 'Ricerca HTS';

  @override
  String get navInsurance => 'Assicurazione';

  @override
  String get navManifests => 'Manifesti';

  @override
  String get navPickups => 'Ritiri';

  @override
  String get navRefunds => 'Rimborsi';

  @override
  String get navReports => 'Report';

  @override
  String get navSectionManage => 'Traccia e gestisci';

  @override
  String get navSectionShipping => 'Shipping';

  @override
  String get navSectionTools => 'Strumenti';

  @override
  String get navTracking => 'Tracciamento';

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
  String get pairAction => 'Associa';

  @override
  String get pairEnterReviewCode => 'Inserisci invece un codice di revisione';

  @override
  String get pairInstructions =>
      'Apri Easy-Post Desktop, scegli «Associa app mobile» e inquadra il codice QR mostrato.';

  @override
  String get pairReviewCodeHint => 'Codice di revisione';

  @override
  String get pairReviewDialogTitle => 'Inserisci il codice di revisione';

  @override
  String get pairTitle => 'Associa al desktop';

  @override
  String get pairingLostAction => 'Associa di nuovo';

  @override
  String get pairingLostBody =>
      'Il suo accesso è stato revocato o non corrisponde più al desktop. Associalo di nuovo per vedere le tue spedizioni.';

  @override
  String get pairingLostTitle => 'Questo telefono non è più associato';

  @override
  String pickupCancelBody(String id) {
    return 'Annullare il ritiro $id? L’operazione non può essere annullata.';
  }

  @override
  String get pickupCancelConfirm => 'Annulla ritiro';

  @override
  String get pickupCancelDone => 'Ritiro annullato.';

  @override
  String get pickupCancelTitle => 'Annullare il ritiro?';

  @override
  String get pickupKeep => 'Mantieni';

  @override
  String get pickupStatusCanceled => 'Annullato';

  @override
  String get pickupStatusScheduled => 'Programmato';

  @override
  String get pickupsEmpty => 'Nessun ritiro programmato.';

  @override
  String get refundStatusRefunded => 'Rimborsata';

  @override
  String get refundStatusRejected => 'Rifiutata';

  @override
  String get refundStatusSubmitted => 'Inviata';

  @override
  String get refundsEmpty => 'Nessun rimborso richiesto finora.';

  @override
  String get reportsByCarrier => 'Per corriere';

  @override
  String reportsCarrierShipments(int count) {
    return 'Spedizioni: $count';
  }

  @override
  String get reportsEmpty =>
      'Ancora nessuna spedizione acquistata da riportare.';

  @override
  String get reportsRefundsPending => 'Rimborsi in attesa';

  @override
  String get reportsShipments => 'Spedizioni';

  @override
  String get reportsTotalSpend => 'Spesa totale';

  @override
  String get searchHint => 'Cerca';

  @override
  String get searchNoResults => 'Nessun risultato per la tua ricerca.';

  @override
  String get sortByCarrier => 'Ordina per corriere';

  @override
  String get sortByCode => 'Ordina per numero di tracciamento';

  @override
  String get sortByStatus => 'Ordina per stato';

  @override
  String get sortByUpdated => 'Ordina per aggiornamento recente';

  @override
  String get sortTooltip => 'Ordina';

  @override
  String get statusAvailableForPickup => 'Disponibile al ritiro';

  @override
  String get statusCancelled => 'Annullato';

  @override
  String get statusDelivered => 'Consegnato';

  @override
  String get statusError => 'Errore';

  @override
  String get statusFailure => 'Non riuscito';

  @override
  String get statusInTransit => 'In transito';

  @override
  String get statusOutForDelivery => 'In consegna';

  @override
  String get statusPreTransit => 'In preparazione';

  @override
  String get statusReturnToSender => 'Restituito al mittente';

  @override
  String get statusUnknown => 'Sconosciuto';

  @override
  String get trackersEmpty => 'Nessuna spedizione è ancora tracciata.';

  @override
  String get trackersNoMatch => 'Nessun risultato per i filtri attuali.';

  @override
  String trackersShowing(int shown, int total) {
    return 'Visualizzati $shown di $total';
  }

  @override
  String get unpairRevokeQueued =>
      'Dispositivo scollegato. Il server non è raggiungibile, quindi l’accesso di questo telefono verrà revocato appena tornerà online.';

  @override
  String get validationDescribeIssue => 'Descrivi il problema';

  @override
  String get validationEnterAmount => 'Inserisci un importo';

  @override
  String get validationEnterEmail => 'Inserisci un indirizzo email';

  @override
  String get validationRequired => 'Obbligatorio';
}
