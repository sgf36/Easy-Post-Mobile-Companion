// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get actionCancel => 'Avbryt';

  @override
  String get appTitle => 'Easy-Post Mobile Companion';

  @override
  String get carrierUnknown => 'Okänd transportör';

  @override
  String get carrierUnknownShort => 'Okänd';

  @override
  String get claimAttachmentNote =>
      'Anmälningar om skada och stöld kräver ett foto eller en faktura som underlag. Gör dem i skrivbordsappen, där dokument kan bifogas.';

  @override
  String get claimAttachmentSnack =>
      'Anmälningar om skada och stöld kräver ett underlag, som bara kan bifogas i skrivbordsappen. En förlustanmälan kan göras här.';

  @override
  String get claimStatusApproved => 'Godkänd';

  @override
  String get claimStatusApprovedPartial => 'Delvis godkänd';

  @override
  String get claimStatusCancelled => 'Avbruten';

  @override
  String get claimStatusInReview => 'Granskas';

  @override
  String get claimStatusNeedsAction => 'Åtgärd krävs';

  @override
  String get claimStatusRejected => 'Avvisad';

  @override
  String get claimStatusSubmitted => 'Skickad';

  @override
  String get claimSubmit => 'Skicka anmälan';

  @override
  String get claimTypeDamage => 'Skada';

  @override
  String get claimTypeLoss => 'Förlust';

  @override
  String get claimTypeTheft => 'Stöld';

  @override
  String get claimsEmpty => 'Inga skadeanmälningar ännu.';

  @override
  String get claimsFile => 'Gör en skadeanmälan';

  @override
  String createdLabel(String date) {
    return 'Skapad $date';
  }

  @override
  String get detailClaim => 'Skadeanmälan';

  @override
  String detailEstimatedDelivery(String date) {
    return 'Beräknad leverans $date';
  }

  @override
  String get detailHistoryHeading => 'Historik';

  @override
  String get detailInsurancePolicy => 'Försäkringsbrev';

  @override
  String get detailManifest => 'Manifest';

  @override
  String get detailMapUnavailable =>
      'Karta är inte tillgänglig för dessa platser.';

  @override
  String get detailNoScanHistory => 'Inga avläsningar ännu.';

  @override
  String get detailNothingFurther => 'Inga fler uppgifter.';

  @override
  String get detailPickup => 'Upphämtning';

  @override
  String get detailRefund => 'Begäran om återbetalning';

  @override
  String get detailShipment => 'Försändelse';

  @override
  String detailViewOn(String name) {
    return 'Visa hos $name';
  }

  @override
  String get detailSignature => 'Underskrift';

  @override
  String get detailDeliveryPhoto => 'Leveransfoto';

  @override
  String get detailEvidenceGone => 'Bilden är inte längre tillgänglig.';

  @override
  String detailSignedBy(String name) {
    return 'Signerad av $name';
  }

  @override
  String get drawerUnpair => 'Koppla bort den här enheten';

  @override
  String get errorForbidden => 'Den åtgärden är inte tillåten från appen.';

  @override
  String get errorNotPaired =>
      'Den här enheten är inte längre parkopplad. Parkoppla den igen från datorn.';

  @override
  String get errorNotPairedShort =>
      'Den här enheten är inte längre parkopplad.';

  @override
  String get errorPairingCodeInvalid =>
      'Den parkopplingskoden är ogiltig eller har gått ut. Skapa en ny på datorn.';

  @override
  String errorRequestFailed(int code) {
    return 'Begäran misslyckades (fel $code).';
  }

  @override
  String get errorReviewCodeRejected => 'Den granskningskoden godtogs inte.';

  @override
  String get errorUnexpectedPairingResponse =>
      'Oväntat svar från parkopplingstjänsten.';

  @override
  String etaLabel(String date) {
    return 'Ber. $date';
  }

  @override
  String get fieldAmount => 'Belopp';

  @override
  String get fieldAmountUsd => 'Belopp (USD)';

  @override
  String get fieldCarrier => 'Transportör';

  @override
  String get fieldCarrierHint => 'Transportör (t.ex. USPS)';

  @override
  String get fieldCity => 'Ort';

  @override
  String get fieldContactEmail => 'Kontakt-e-post';

  @override
  String get fieldCost => 'Kostnad';

  @override
  String get fieldCountryIso => 'Land (ISO, t.ex. US)';

  @override
  String get fieldCreated => 'Skapad';

  @override
  String get fieldDescription => 'Beskrivning';

  @override
  String get fieldInsuredAmount => 'Försäkrat värde (USD)';

  @override
  String get fieldLastUpdated => 'Senast uppdaterad';

  @override
  String get fieldName => 'Namn';

  @override
  String get fieldPickupWindow => 'Upphämtningsfönster';

  @override
  String get fieldPostcode => 'Postnummer';

  @override
  String get fieldProvider => 'Leverantör';

  @override
  String get fieldReference => 'Referens';

  @override
  String get fieldRefundStatus => 'Återbetalning';

  @override
  String get fieldService => 'Tjänst';

  @override
  String get fieldStateRegion => 'Delstat / region';

  @override
  String get fieldStatus => 'Status';

  @override
  String get fieldStreet => 'Gata';

  @override
  String get fieldTrackingCode => 'Spårningsnummer';

  @override
  String get fieldType => 'Typ';

  @override
  String get filterCarrierHeading => 'Transportör';

  @override
  String get filterHideDelivered => 'Dölj levererade';

  @override
  String get filterReset => 'Återställ filter';

  @override
  String get filterStatusHeading => 'Status';

  @override
  String get filterTooltip => 'Filtrera';

  @override
  String get historyEmpty => 'Inga försändelser ännu.';

  @override
  String htsCopied(String code) {
    return '$code kopierad';
  }

  @override
  String get htsCopyTooltip => 'Kopiera kod';

  @override
  String get htsDisclaimer =>
      'Referenssökning hos U.S. International Trade Commission. Rätt klassificering är fortfarande avsändarens ansvar.';

  @override
  String get htsNoResults => 'Inga matchande tullkoder.';

  @override
  String get htsPrompt => 'Sök efter en tullkod ovan.';

  @override
  String htsRateGeneral(String rate) {
    return 'Allmän $rate';
  }

  @override
  String htsRateOther(String rate) {
    return 'Övrig $rate';
  }

  @override
  String htsRateSpecial(String rate) {
    return 'Särskild $rate';
  }

  @override
  String get htsSearchButton => 'Sök';

  @override
  String get htsSearchHint => 't.ex. koppartråd';

  @override
  String get htsSearchLabel => 'Sök tullkoder';

  @override
  String htsUnavailable(int code) {
    return 'Tulltjänsten är inte tillgänglig (fel $code). Försök igen.';
  }

  @override
  String get insuranceAmountRange =>
      'Det försäkrade värdet måste ligga mellan 0,01 och 5 000 USD.';

  @override
  String get insuranceBuy => 'Köp försäkring';

  @override
  String get insuranceEmpty => 'Inga försäkringar ännu.';

  @override
  String get insuranceFromAddress => 'Avsändaradress';

  @override
  String get insuranceNotEnabled =>
      'Det här EasyPost-kontot är inte aktiverat för fristående försäkring. Be EasyPosts support att aktivera det, eller lägg till försäkring när fraktsedeln köps.';

  @override
  String get insuranceStatusCancelled => 'Avbruten';

  @override
  String get insuranceStatusFailed => 'Misslyckades';

  @override
  String get insuranceStatusNew => 'Ny';

  @override
  String get insuranceStatusPending => 'Väntande';

  @override
  String get insuranceStatusPurchased => 'Köpt';

  @override
  String get insuranceToAddress => 'Mottagaradress';

  @override
  String get manifestBarcodeHeading => 'Skanna vid upphämtning';

  @override
  String get manifestBarcodeTip =>
      'Visa streckkoden för chauffören så att den kan skannas.';

  @override
  String get manifestFieldAddress => 'Avsändaradress';

  @override
  String get manifestNoTrackingCodes => 'Inga spårningskoder';

  @override
  String get manifestShipmentPlural => 'försändelser';

  @override
  String get manifestShipmentSingular => 'försändelse';

  @override
  String get manifestStatusCreated => 'Skapad';

  @override
  String get manifestStatusCreating => 'Skapas…';

  @override
  String get manifestStatusFailed => 'Misslyckades';

  @override
  String get manifestTrackingCodesHeading => 'Spårningskoder';

  @override
  String get manifestsEmpty => 'Inga manifest ännu.';

  @override
  String get navClaims => 'Skadeanmälningar';

  @override
  String get navHistory => 'Historik';

  @override
  String get navHts => 'HTS-sökning';

  @override
  String get navInsurance => 'Försäkring';

  @override
  String get navManifests => 'Manifest';

  @override
  String get navPickups => 'Upphämtningar';

  @override
  String get navRefunds => 'Återbetalningar';

  @override
  String get navReports => 'Rapporter';

  @override
  String get navSectionManage => 'Spåra och hantera';

  @override
  String get navSectionShipping => 'Shipping';

  @override
  String get navSectionTools => 'Verktyg';

  @override
  String get navTracking => 'Spårning';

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
  String get pairAction => 'Parkoppla';

  @override
  String get pairEnterReviewCode => 'Ange en granskningskod i stället';

  @override
  String get pairInstructions =>
      'Öppna Easy-Post Desktop, välj ”Parkoppla mobilapp” och skanna QR-koden som visas där.';

  @override
  String get pairReviewCodeHint => 'Granskningskod';

  @override
  String get pairReviewDialogTitle => 'Ange granskningskod';

  @override
  String get pairTitle => 'Parkoppla med datorn';

  @override
  String get pairingLostAction => 'Parkoppla igen';

  @override
  String get pairingLostBody =>
      'Dess åtkomst har återkallats eller stämmer inte längre med datorn. Parkoppla den igen för att se dina försändelser.';

  @override
  String get pairingLostTitle => 'Den här telefonen är inte längre parkopplad';

  @override
  String pickupCancelBody(String id) {
    return 'Avbryta upphämtning $id? Det går inte att ångra.';
  }

  @override
  String get pickupCancelConfirm => 'Avbryt upphämtning';

  @override
  String get pickupCancelDone => 'Upphämtningen har avbrutits.';

  @override
  String get pickupCancelTitle => 'Avbryta upphämtningen?';

  @override
  String get pickupKeep => 'Behåll';

  @override
  String get pickupStatusCanceled => 'Avbruten';

  @override
  String get pickupStatusScheduled => 'Schemalagd';

  @override
  String get pickupsEmpty => 'Inga upphämtningar är bokade ännu.';

  @override
  String get refundStatusRefunded => 'Återbetald';

  @override
  String get refundStatusRejected => 'Avvisad';

  @override
  String get refundStatusSubmitted => 'Skickad';

  @override
  String get refundsEmpty => 'Inga återbetalningar har begärts ännu.';

  @override
  String get reportsByCarrier => 'Per transportör';

  @override
  String reportsCarrierShipments(int count) {
    return 'Försändelser: $count';
  }

  @override
  String get reportsEmpty => 'Inga köpta försändelser att rapportera ännu.';

  @override
  String get reportsRefundsPending => 'Väntande återbetalningar';

  @override
  String get reportsShipments => 'Försändelser';

  @override
  String get reportsTotalSpend => 'Totala utgifter';

  @override
  String get searchHint => 'Sök';

  @override
  String get searchNoResults => 'Inga resultat matchar din sökning.';

  @override
  String get sortByCarrier => 'Sortera efter transportör';

  @override
  String get sortByCode => 'Sortera efter spårningsnummer';

  @override
  String get sortByStatus => 'Sortera efter status';

  @override
  String get sortByUpdated => 'Sortera efter senast uppdaterad';

  @override
  String get sortTooltip => 'Sortera';

  @override
  String get statusAvailableForPickup => 'Kan hämtas';

  @override
  String get statusCancelled => 'Avbruten';

  @override
  String get statusDelivered => 'Levererad';

  @override
  String get statusError => 'Fel';

  @override
  String get statusFailure => 'Misslyckades';

  @override
  String get statusInTransit => 'Under transport';

  @override
  String get statusOutForDelivery => 'Ute för leverans';

  @override
  String get statusPreTransit => 'Före transport';

  @override
  String get statusReturnToSender => 'Retur till avsändare';

  @override
  String get statusUnknown => 'Okänd';

  @override
  String get trackersEmpty => 'Inga försändelser spåras ännu.';

  @override
  String get trackersNoMatch => 'Inget matchar de aktuella filtren.';

  @override
  String trackersShowing(int shown, int total) {
    return 'Visar $shown av $total';
  }

  @override
  String get unpairRevokeQueued =>
      'Bortkopplad. Servern gick inte att nå, så telefonens åtkomst återkallas så snart den är online igen.';

  @override
  String get validationDescribeIssue => 'Beskriv problemet';

  @override
  String get validationEnterAmount => 'Ange ett belopp';

  @override
  String get validationEnterEmail => 'Ange en e-postadress';

  @override
  String get validationRequired => 'Obligatoriskt';
}
