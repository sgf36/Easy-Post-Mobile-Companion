// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get actionCancel => 'Cancel';

  @override
  String get appTitle => 'Easy-Post Mobile Companion';

  @override
  String get carrierUnknown => 'Unknown carrier';

  @override
  String get carrierUnknownShort => 'Unknown';

  @override
  String get claimAttachmentNote =>
      'Damage and theft claims need a supporting photo or invoice. File those on the desktop app, where documents can be attached.';

  @override
  String get claimAttachmentSnack =>
      'Damage and theft claims need a supporting photo or invoice, which has to be attached on the desktop app. A loss claim can be filed here.';

  @override
  String get claimStatusApproved => 'Approved';

  @override
  String get claimStatusApprovedPartial => 'Partly approved';

  @override
  String get claimStatusCancelled => 'Cancelled';

  @override
  String get claimStatusInReview => 'In review';

  @override
  String get claimStatusNeedsAction => 'Action needed';

  @override
  String get claimStatusRejected => 'Rejected';

  @override
  String get claimStatusSubmitted => 'Submitted';

  @override
  String get claimSubmit => 'File claim';

  @override
  String get claimTypeDamage => 'Damage';

  @override
  String get claimTypeLoss => 'Loss';

  @override
  String get claimTypeTheft => 'Theft';

  @override
  String get claimsEmpty => 'No claims filed yet.';

  @override
  String get claimsFile => 'File a claim';

  @override
  String createdLabel(String date) {
    return 'Created $date';
  }

  @override
  String get detailClaim => 'Claim';

  @override
  String detailEstimatedDelivery(String date) {
    return 'Estimated delivery $date';
  }

  @override
  String get detailHistoryHeading => 'History';

  @override
  String get detailInsurancePolicy => 'Insurance policy';

  @override
  String get detailManifest => 'Manifest';

  @override
  String get detailMapUnavailable => 'Map unavailable for these locations.';

  @override
  String get detailNoScanHistory => 'No scan history yet.';

  @override
  String get detailNothingFurther => 'No further details.';

  @override
  String get detailPickup => 'Pickup';

  @override
  String get detailRefund => 'Refund request';

  @override
  String get detailShipment => 'Shipment';

  @override
  String detailViewOn(String name) {
    return 'View on $name';
  }

  @override
  String get detailSignature => 'Signature';

  @override
  String get detailDeliveryPhoto => 'Delivery photo';

  @override
  String get detailEvidenceGone => 'This picture is no longer available.';

  @override
  String detailSignedBy(String name) {
    return 'Signed by $name';
  }

  @override
  String get drawerUnpair => 'Unpair this device';

  @override
  String get errorForbidden => 'That action is not permitted from the app.';

  @override
  String get errorNotPaired =>
      'This device is no longer paired. Pair again from the desktop.';

  @override
  String get errorNotPairedShort => 'This device is no longer paired.';

  @override
  String get errorPairingCodeInvalid =>
      'That pairing code is invalid or has expired. Generate a fresh one on the desktop.';

  @override
  String errorRequestFailed(int code) {
    return 'Request failed (error $code).';
  }

  @override
  String get errorReviewCodeRejected => 'That review code was not accepted.';

  @override
  String get errorUnexpectedPairingResponse =>
      'Unexpected response from the pairing service.';

  @override
  String etaLabel(String date) {
    return 'ETA $date';
  }

  @override
  String get fieldAmount => 'Amount';

  @override
  String get fieldAmountUsd => 'Amount (USD)';

  @override
  String get fieldCarrier => 'Carrier';

  @override
  String get fieldCarrierHint => 'Carrier (e.g. USPS)';

  @override
  String get fieldCity => 'City';

  @override
  String get fieldContactEmail => 'Contact email';

  @override
  String get fieldCost => 'Cost';

  @override
  String get fieldCountryIso => 'Country (ISO, e.g. US)';

  @override
  String get fieldCreated => 'Created';

  @override
  String get fieldDescription => 'Description';

  @override
  String get fieldInsuredAmount => 'Insured amount (USD)';

  @override
  String get fieldLastUpdated => 'Last updated';

  @override
  String get fieldName => 'Name';

  @override
  String get fieldPickupWindow => 'Pickup window';

  @override
  String get fieldPostcode => 'Postcode';

  @override
  String get fieldProvider => 'Provider';

  @override
  String get fieldReference => 'Reference';

  @override
  String get fieldRefundStatus => 'Refund';

  @override
  String get fieldService => 'Service';

  @override
  String get fieldStateRegion => 'State / region';

  @override
  String get fieldStatus => 'Status';

  @override
  String get fieldStreet => 'Street';

  @override
  String get fieldTrackingCode => 'Tracking code';

  @override
  String get fieldType => 'Type';

  @override
  String get filterCarrierHeading => 'Carrier';

  @override
  String get filterHideDelivered => 'Hide delivered';

  @override
  String get filterReset => 'Reset filters';

  @override
  String get filterStatusHeading => 'Status';

  @override
  String get filterTooltip => 'Filter';

  @override
  String get historyEmpty => 'No shipments yet.';

  @override
  String htsCopied(String code) {
    return 'Copied $code';
  }

  @override
  String get htsCopyTooltip => 'Copy code';

  @override
  String get htsDisclaimer =>
      'Reference lookup from the U.S. International Trade Commission. Correct classification remains the shipper’s responsibility.';

  @override
  String get htsNoResults => 'No matching tariff codes.';

  @override
  String get htsPrompt => 'Search for a tariff code above.';

  @override
  String htsRateGeneral(String rate) {
    return 'General $rate';
  }

  @override
  String htsRateOther(String rate) {
    return 'Other $rate';
  }

  @override
  String htsRateSpecial(String rate) {
    return 'Special $rate';
  }

  @override
  String get htsSearchButton => 'Search';

  @override
  String get htsSearchHint => 'e.g. copper wire';

  @override
  String get htsSearchLabel => 'Search tariff codes';

  @override
  String htsUnavailable(int code) {
    return 'The tariff service is unavailable (error $code). Please try again.';
  }

  @override
  String get insuranceAmountRange =>
      'Insured amount must be between \$0.01 and \$5,000 USD.';

  @override
  String get insuranceBuy => 'Buy insurance';

  @override
  String get insuranceEmpty => 'No insurance policies yet.';

  @override
  String get insuranceFromAddress => 'From address';

  @override
  String get insuranceNotEnabled =>
      'This EasyPost account is not enabled for standalone insurance. Ask EasyPost support to enable it, or add insurance when buying the label instead.';

  @override
  String get insuranceStatusCancelled => 'Cancelled';

  @override
  String get insuranceStatusFailed => 'Failed';

  @override
  String get insuranceStatusNew => 'New';

  @override
  String get insuranceStatusPending => 'Pending';

  @override
  String get insuranceStatusPurchased => 'Purchased';

  @override
  String get insuranceToAddress => 'To address';

  @override
  String get manifestBarcodeHeading => 'Scan at collection';

  @override
  String get manifestBarcodeTip =>
      'Show this barcode to the pickup driver so they can scan it.';

  @override
  String get manifestFieldAddress => 'Origin address';

  @override
  String get manifestNoTrackingCodes => 'No tracking codes';

  @override
  String get manifestShipmentPlural => 'shipments';

  @override
  String get manifestShipmentSingular => 'shipment';

  @override
  String get manifestStatusCreated => 'Created';

  @override
  String get manifestStatusCreating => 'Creating…';

  @override
  String get manifestStatusFailed => 'Failed';

  @override
  String get manifestTrackingCodesHeading => 'Tracking codes';

  @override
  String get manifestsEmpty => 'No manifests yet.';

  @override
  String get navClaims => 'Claims';

  @override
  String get navHistory => 'History';

  @override
  String get navHts => 'HTS Lookup';

  @override
  String get navInsurance => 'Insurance';

  @override
  String get navManifests => 'Manifests';

  @override
  String get navPickups => 'Pickups';

  @override
  String get navRefunds => 'Refunds';

  @override
  String get navReports => 'Reports';

  @override
  String get navSectionManage => 'Track & manage';

  @override
  String get navSectionShipping => 'Shipping';

  @override
  String get navSectionTools => 'Tools';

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
  String get pairAction => 'Pair';

  @override
  String get pairEnterReviewCode => 'Enter review code instead';

  @override
  String get pairInstructions =>
      'Open Easy-Post Desktop, choose “Pair mobile app”, and scan the QR code shown there.';

  @override
  String get pairReviewCodeHint => 'Review code';

  @override
  String get pairReviewDialogTitle => 'Enter review code';

  @override
  String get pairTitle => 'Pair with desktop';

  @override
  String get pairingLostAction => 'Pair again';

  @override
  String get pairingLostBody =>
      'Its access was revoked or no longer matches the desktop. Pair it again to see your shipments.';

  @override
  String get pairingLostTitle => 'This phone is no longer paired';

  @override
  String pickupCancelBody(String id) {
    return 'Cancel pickup $id? This cannot be undone.';
  }

  @override
  String get pickupCancelConfirm => 'Cancel pickup';

  @override
  String get pickupCancelDone => 'Pickup cancelled.';

  @override
  String get pickupCancelTitle => 'Cancel pickup?';

  @override
  String get pickupKeep => 'Keep';

  @override
  String get pickupStatusCanceled => 'Cancelled';

  @override
  String get pickupStatusScheduled => 'Scheduled';

  @override
  String get pickupsEmpty => 'No pickups scheduled yet.';

  @override
  String get refundStatusRefunded => 'Refunded';

  @override
  String get refundStatusRejected => 'Rejected';

  @override
  String get refundStatusSubmitted => 'Submitted';

  @override
  String get refundsEmpty => 'No refunds have been requested yet.';

  @override
  String get reportsByCarrier => 'By carrier';

  @override
  String reportsCarrierShipments(int count) {
    return 'Shipments: $count';
  }

  @override
  String get reportsEmpty => 'No purchased shipments to report yet.';

  @override
  String get reportsRefundsPending => 'Refunds pending';

  @override
  String get reportsShipments => 'Shipments';

  @override
  String get reportsTotalSpend => 'Total spend';

  @override
  String get searchHint => 'Search';

  @override
  String get searchNoResults => 'No results match your search.';

  @override
  String get sortByCarrier => 'Sort by carrier';

  @override
  String get sortByCode => 'Sort by tracking code';

  @override
  String get sortByStatus => 'Sort by status';

  @override
  String get sortByUpdated => 'Sort by recently updated';

  @override
  String get sortTooltip => 'Sort';

  @override
  String get statusAvailableForPickup => 'Available for pickup';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get statusDelivered => 'Delivered';

  @override
  String get statusError => 'Error';

  @override
  String get statusFailure => 'Failed';

  @override
  String get statusInTransit => 'In transit';

  @override
  String get statusOutForDelivery => 'Out for delivery';

  @override
  String get statusPreTransit => 'Pre-transit';

  @override
  String get statusReturnToSender => 'Return to sender';

  @override
  String get statusUnknown => 'Unknown';

  @override
  String get trackersEmpty => 'No shipments are being tracked yet.';

  @override
  String get trackersNoMatch => 'Nothing matches the current filters.';

  @override
  String trackersShowing(int shown, int total) {
    return 'Showing $shown of $total';
  }

  @override
  String get unpairRevokeQueued =>
      'Unpaired. The server could not be reached, so this phone’s access will be revoked as soon as it is back online.';

  @override
  String get validationDescribeIssue => 'Describe the issue';

  @override
  String get validationEnterAmount => 'Enter an amount';

  @override
  String get validationEnterEmail => 'Enter an email';

  @override
  String get validationRequired => 'Required';
}
