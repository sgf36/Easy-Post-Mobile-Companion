// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get actionCancel => 'Annuleren';

  @override
  String get appTitle => 'Easy-Post Mobile Companion';

  @override
  String get carrierUnknown => 'Onbekende vervoerder';

  @override
  String get carrierUnknownShort => 'Onbekend';

  @override
  String get claimAttachmentNote =>
      'Claims voor schade en diefstal vereisen een foto of factuur als bewijs. Dien die in via de desktop-app, waar documenten kunnen worden toegevoegd.';

  @override
  String get claimAttachmentSnack =>
      'Claims voor schade en diefstal vereisen een bewijsstuk, dat alleen in de desktop-app kan worden toegevoegd. Een verliesclaim kan hier worden ingediend.';

  @override
  String get claimStatusApproved => 'Goedgekeurd';

  @override
  String get claimStatusApprovedPartial => 'Gedeeltelijk goedgekeurd';

  @override
  String get claimStatusCancelled => 'Geannuleerd';

  @override
  String get claimStatusInReview => 'In beoordeling';

  @override
  String get claimStatusNeedsAction => 'Actie vereist';

  @override
  String get claimStatusRejected => 'Afgewezen';

  @override
  String get claimStatusSubmitted => 'Ingediend';

  @override
  String get claimSubmit => 'Claim versturen';

  @override
  String get claimTypeDamage => 'Schade';

  @override
  String get claimTypeLoss => 'Verlies';

  @override
  String get claimTypeTheft => 'Diefstal';

  @override
  String get claimsEmpty => 'Nog geen claims.';

  @override
  String get claimsFile => 'Claim indienen';

  @override
  String createdLabel(String date) {
    return 'Aangemaakt $date';
  }

  @override
  String get detailClaim => 'Claim';

  @override
  String detailEstimatedDelivery(String date) {
    return 'Verwachte bezorging $date';
  }

  @override
  String get detailHistoryHeading => 'Geschiedenis';

  @override
  String get detailInsurancePolicy => 'Verzekeringspolis';

  @override
  String get detailManifest => 'Manifest';

  @override
  String get detailMapUnavailable =>
      'Kaart niet beschikbaar voor deze locaties.';

  @override
  String get detailNoScanHistory => 'Nog geen scangegevens.';

  @override
  String get detailNothingFurther => 'Geen verdere gegevens.';

  @override
  String get detailPickup => 'Ophaling';

  @override
  String get detailRefund => 'Terugbetalingsverzoek';

  @override
  String get detailShipment => 'Zending';

  @override
  String detailViewOn(String name) {
    return 'Bekijken bij $name';
  }

  @override
  String get detailSignature => 'Handtekening';

  @override
  String get detailDeliveryPhoto => 'Bezorgfoto';

  @override
  String get detailEvidenceGone => 'Deze afbeelding is niet meer beschikbaar.';

  @override
  String detailSignedBy(String name) {
    return 'Getekend door $name';
  }

  @override
  String get drawerUnpair => 'Dit apparaat ontkoppelen';

  @override
  String get errorForbidden => 'Die actie is niet toegestaan vanuit de app.';

  @override
  String get errorNotPaired =>
      'Dit apparaat is niet meer gekoppeld. Koppel het opnieuw vanaf de desktop.';

  @override
  String get errorNotPairedShort => 'Dit apparaat is niet meer gekoppeld.';

  @override
  String get errorPairingCodeInvalid =>
      'Die koppelcode is ongeldig of verlopen. Genereer een nieuwe op de desktop.';

  @override
  String errorRequestFailed(int code) {
    return 'Verzoek mislukt (fout $code).';
  }

  @override
  String get errorReviewCodeRejected =>
      'Die beoordelingscode is niet geaccepteerd.';

  @override
  String get errorUnexpectedPairingResponse =>
      'Onverwacht antwoord van de koppeldienst.';

  @override
  String etaLabel(String date) {
    return 'Verw. $date';
  }

  @override
  String get fieldAmount => 'Bedrag';

  @override
  String get fieldAmountUsd => 'Bedrag (USD)';

  @override
  String get fieldCarrier => 'Vervoerder';

  @override
  String get fieldCarrierHint => 'Vervoerder (bijv. USPS)';

  @override
  String get fieldCity => 'Plaats';

  @override
  String get fieldContactEmail => 'Contact-e-mail';

  @override
  String get fieldCost => 'Kosten';

  @override
  String get fieldCountryIso => 'Land (ISO, bijv. US)';

  @override
  String get fieldCreated => 'Aangemaakt';

  @override
  String get fieldDescription => 'Beschrijving';

  @override
  String get fieldInsuredAmount => 'Verzekerde waarde (USD)';

  @override
  String get fieldLastUpdated => 'Laatst bijgewerkt';

  @override
  String get fieldName => 'Naam';

  @override
  String get fieldPickupWindow => 'Ophaalvenster';

  @override
  String get fieldPostcode => 'Postcode';

  @override
  String get fieldProvider => 'Aanbieder';

  @override
  String get fieldReference => 'Referentie';

  @override
  String get fieldRefundStatus => 'Terugbetaling';

  @override
  String get fieldService => 'Service';

  @override
  String get fieldStateRegion => 'Staat / regio';

  @override
  String get fieldStatus => 'Status';

  @override
  String get fieldStreet => 'Straat';

  @override
  String get fieldTrackingCode => 'Trackingcode';

  @override
  String get fieldType => 'Type';

  @override
  String get filterCarrierHeading => 'Vervoerder';

  @override
  String get filterHideDelivered => 'Bezorgde verbergen';

  @override
  String get filterReset => 'Filters wissen';

  @override
  String get filterStatusHeading => 'Status';

  @override
  String get filterTooltip => 'Filteren';

  @override
  String get historyEmpty => 'Nog geen zendingen.';

  @override
  String htsCopied(String code) {
    return '$code gekopieerd';
  }

  @override
  String get htsCopyTooltip => 'Code kopiëren';

  @override
  String get htsDisclaimer =>
      'Referentie-opzoeking bij de U.S. International Trade Commission. De juiste indeling blijft de verantwoordelijkheid van de verzender.';

  @override
  String get htsNoResults => 'Geen overeenkomende tariefcodes.';

  @override
  String get htsPrompt => 'Zoek hierboven naar een tariefcode.';

  @override
  String htsRateGeneral(String rate) {
    return 'Algemeen $rate';
  }

  @override
  String htsRateOther(String rate) {
    return 'Overig $rate';
  }

  @override
  String htsRateSpecial(String rate) {
    return 'Speciaal $rate';
  }

  @override
  String get htsSearchButton => 'Zoeken';

  @override
  String get htsSearchHint => 'bijv. koperdraad';

  @override
  String get htsSearchLabel => 'Tariefcodes zoeken';

  @override
  String htsUnavailable(int code) {
    return 'De tariefdienst is niet beschikbaar (fout $code). Probeer het opnieuw.';
  }

  @override
  String get insuranceAmountRange =>
      'De verzekerde waarde moet tussen 0,01 en 5.000 USD liggen.';

  @override
  String get insuranceBuy => 'Verzekering afsluiten';

  @override
  String get insuranceEmpty => 'Nog geen verzekeringen.';

  @override
  String get insuranceFromAddress => 'Afzenderadres';

  @override
  String get insuranceNotEnabled =>
      'Dit EasyPost-account is niet ingeschakeld voor een losse verzekering. Vraag EasyPost-support om dit in te schakelen, of voeg de verzekering toe bij het kopen van het label.';

  @override
  String get insuranceStatusCancelled => 'Geannuleerd';

  @override
  String get insuranceStatusFailed => 'Mislukt';

  @override
  String get insuranceStatusNew => 'Nieuw';

  @override
  String get insuranceStatusPending => 'In behandeling';

  @override
  String get insuranceStatusPurchased => 'Afgesloten';

  @override
  String get insuranceToAddress => 'Bezorgadres';

  @override
  String get manifestBarcodeHeading => 'Scannen bij ophaling';

  @override
  String get manifestBarcodeTip =>
      'Toon deze barcode aan de ophaalchauffeur om te scannen.';

  @override
  String get manifestFieldAddress => 'Afzenderadres';

  @override
  String get manifestNoTrackingCodes => 'Geen trackingnummers';

  @override
  String get manifestShipmentPlural => 'zendingen';

  @override
  String get manifestShipmentSingular => 'zending';

  @override
  String get manifestStatusCreated => 'Aangemaakt';

  @override
  String get manifestStatusCreating => 'Wordt aangemaakt…';

  @override
  String get manifestStatusFailed => 'Mislukt';

  @override
  String get manifestTrackingCodesHeading => 'Trackingnummers';

  @override
  String get manifestsEmpty => 'Nog geen manifesten.';

  @override
  String get navClaims => 'Claims';

  @override
  String get navHistory => 'Geschiedenis';

  @override
  String get navHts => 'HTS-opzoeken';

  @override
  String get navInsurance => 'Verzekering';

  @override
  String get navManifests => 'Manifesten';

  @override
  String get navPickups => 'Ophalingen';

  @override
  String get navRefunds => 'Terugbetalingen';

  @override
  String get navReports => 'Rapporten';

  @override
  String get navSectionManage => 'Volgen en beheren';

  @override
  String get navSectionShipping => 'Shipping';

  @override
  String get navSectionTools => 'Hulpmiddelen';

  @override
  String get navTracking => 'Tracking';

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
  String get pairAction => 'Koppelen';

  @override
  String get pairEnterReviewCode =>
      'In plaats daarvan een beoordelingscode invoeren';

  @override
  String get pairInstructions =>
      'Open Easy-Post Desktop, kies ‘Mobiele app koppelen’ en scan de QR-code die daar wordt getoond.';

  @override
  String get pairReviewCodeHint => 'Beoordelingscode';

  @override
  String get pairReviewDialogTitle => 'Beoordelingscode invoeren';

  @override
  String get pairTitle => 'Koppelen met desktop';

  @override
  String get pairingLostAction => 'Opnieuw koppelen';

  @override
  String get pairingLostBody =>
      'De toegang is ingetrokken of komt niet meer overeen met de desktop. Koppel hem opnieuw om je zendingen te zien.';

  @override
  String get pairingLostTitle => 'Deze telefoon is niet meer gekoppeld';

  @override
  String pickupCancelBody(String id) {
    return 'Ophaling $id annuleren? Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String get pickupCancelConfirm => 'Ophaling annuleren';

  @override
  String get pickupCancelDone => 'Ophaling geannuleerd.';

  @override
  String get pickupCancelTitle => 'Ophaling annuleren?';

  @override
  String get pickupKeep => 'Behouden';

  @override
  String get pickupStatusCanceled => 'Geannuleerd';

  @override
  String get pickupStatusScheduled => 'Gepland';

  @override
  String get pickupsEmpty => 'Nog geen ophalingen gepland.';

  @override
  String get refundStatusRefunded => 'Terugbetaald';

  @override
  String get refundStatusRejected => 'Afgewezen';

  @override
  String get refundStatusSubmitted => 'Ingediend';

  @override
  String get refundsEmpty => 'Er zijn nog geen terugbetalingen aangevraagd.';

  @override
  String get reportsByCarrier => 'Per vervoerder';

  @override
  String reportsCarrierShipments(int count) {
    return 'Zendingen: $count';
  }

  @override
  String get reportsEmpty => 'Nog geen gekochte zendingen om te rapporteren.';

  @override
  String get reportsRefundsPending => 'Terugbetalingen in behandeling';

  @override
  String get reportsShipments => 'Zendingen';

  @override
  String get reportsTotalSpend => 'Totale uitgaven';

  @override
  String get searchHint => 'Zoeken';

  @override
  String get searchNoResults => 'Geen resultaten voor uw zoekopdracht.';

  @override
  String get sortByCarrier => 'Sorteren op vervoerder';

  @override
  String get sortByCode => 'Sorteren op trackingcode';

  @override
  String get sortByStatus => 'Sorteren op status';

  @override
  String get sortByUpdated => 'Sorteren op recent bijgewerkt';

  @override
  String get sortTooltip => 'Sorteren';

  @override
  String get statusAvailableForPickup => 'Klaar om af te halen';

  @override
  String get statusCancelled => 'Geannuleerd';

  @override
  String get statusDelivered => 'Bezorgd';

  @override
  String get statusError => 'Fout';

  @override
  String get statusFailure => 'Mislukt';

  @override
  String get statusInTransit => 'Onderweg';

  @override
  String get statusOutForDelivery => 'Wordt bezorgd';

  @override
  String get statusPreTransit => 'Vóór transport';

  @override
  String get statusReturnToSender => 'Retour afzender';

  @override
  String get statusUnknown => 'Onbekend';

  @override
  String get trackersEmpty => 'Er worden nog geen zendingen gevolgd.';

  @override
  String get trackersNoMatch => 'Niets komt overeen met de huidige filters.';

  @override
  String trackersShowing(int shown, int total) {
    return '$shown van $total weergegeven';
  }

  @override
  String get unpairRevokeQueued =>
      'Ontkoppeld. De server was niet bereikbaar, dus de toegang van deze telefoon wordt ingetrokken zodra hij weer online is.';

  @override
  String get validationDescribeIssue => 'Beschrijf het probleem';

  @override
  String get validationEnterAmount => 'Voer een bedrag in';

  @override
  String get validationEnterEmail => 'Voer een e-mailadres in';

  @override
  String get validationRequired => 'Verplicht';
}
