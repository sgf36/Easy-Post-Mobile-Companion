import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_he.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('cs'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('he'),
    Locale('hi'),
    Locale('hr'),
    Locale('hu'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('ms'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('ru'),
    Locale('sv'),
    Locale('th'),
    Locale('tr'),
    Locale('uk'),
    Locale('vi'),
    Locale('zh'),
  ];

  /// No description provided for @actionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// Product name. A brand, so it is identical in every language.
  ///
  /// In en, this message translates to:
  /// **'Easy-Post Mobile Companion'**
  String get appTitle;

  /// No description provided for @carrierUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown carrier'**
  String get carrierUnknown;

  /// No description provided for @carrierUnknownShort.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get carrierUnknownShort;

  /// No description provided for @claimAttachmentNote.
  ///
  /// In en, this message translates to:
  /// **'Damage and theft claims need a supporting photo or invoice. File those on the desktop app, where documents can be attached.'**
  String get claimAttachmentNote;

  /// No description provided for @claimAttachmentSnack.
  ///
  /// In en, this message translates to:
  /// **'Damage and theft claims need a supporting photo or invoice, which has to be attached on the desktop app. A loss claim can be filed here.'**
  String get claimAttachmentSnack;

  /// Insurance claim status: approved in full.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get claimStatusApproved;

  /// Insurance claim status: approved for less than was claimed.
  ///
  /// In en, this message translates to:
  /// **'Partly approved'**
  String get claimStatusApprovedPartial;

  /// Insurance claim status: withdrawn or cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get claimStatusCancelled;

  /// Insurance claim status: being assessed.
  ///
  /// In en, this message translates to:
  /// **'In review'**
  String get claimStatusInReview;

  /// Insurance claim status: the claims team is waiting on the shipper for more information.
  ///
  /// In en, this message translates to:
  /// **'Action needed'**
  String get claimStatusNeedsAction;

  /// Insurance claim status: denied.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get claimStatusRejected;

  /// Insurance claim status: filed, not yet reviewed.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get claimStatusSubmitted;

  /// No description provided for @claimSubmit.
  ///
  /// In en, this message translates to:
  /// **'File claim'**
  String get claimSubmit;

  /// No description provided for @claimTypeDamage.
  ///
  /// In en, this message translates to:
  /// **'Damage'**
  String get claimTypeDamage;

  /// No description provided for @claimTypeLoss.
  ///
  /// In en, this message translates to:
  /// **'Loss'**
  String get claimTypeLoss;

  /// No description provided for @claimTypeTheft.
  ///
  /// In en, this message translates to:
  /// **'Theft'**
  String get claimTypeTheft;

  /// No description provided for @claimsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No claims filed yet.'**
  String get claimsEmpty;

  /// No description provided for @claimsFile.
  ///
  /// In en, this message translates to:
  /// **'File a claim'**
  String get claimsFile;

  /// When the label was bought, on a tracker row, abbreviated to fit beside the estimated delivery date.
  ///
  /// In en, this message translates to:
  /// **'Created {date}'**
  String createdLabel(String date);

  /// Title of the claim detail page.
  ///
  /// In en, this message translates to:
  /// **'Claim'**
  String get detailClaim;

  /// No description provided for @detailEstimatedDelivery.
  ///
  /// In en, this message translates to:
  /// **'Estimated delivery {date}'**
  String detailEstimatedDelivery(String date);

  /// Heading above the scan events of one shipment.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get detailHistoryHeading;

  /// Title of the insurance policy detail page.
  ///
  /// In en, this message translates to:
  /// **'Insurance policy'**
  String get detailInsurancePolicy;

  /// No description provided for @detailManifest.
  ///
  /// In en, this message translates to:
  /// **'Manifest'**
  String get detailManifest;

  /// No description provided for @detailMapUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Map unavailable for these locations.'**
  String get detailMapUnavailable;

  /// No description provided for @detailNoScanHistory.
  ///
  /// In en, this message translates to:
  /// **'No scan history yet.'**
  String get detailNoScanHistory;

  /// Shown when a record carries no fields worth listing.
  ///
  /// In en, this message translates to:
  /// **'No further details.'**
  String get detailNothingFurther;

  /// Title of the scheduled pickup detail page.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get detailPickup;

  /// Title of the screen showing one refund request in full.
  ///
  /// In en, this message translates to:
  /// **'Refund request'**
  String get detailRefund;

  /// Title of the shipment detail page, opened from History.
  ///
  /// In en, this message translates to:
  /// **'Shipment'**
  String get detailShipment;

  /// No description provided for @detailViewOn.
  ///
  /// In en, this message translates to:
  /// **'View on {name}'**
  String detailViewOn(String name);

  /// No description provided for @detailSignature.
  ///
  /// In en, this message translates to:
  /// **'Signature'**
  String get detailSignature;

  /// No description provided for @detailDeliveryPhoto.
  ///
  /// In en, this message translates to:
  /// **'Delivery photo'**
  String get detailDeliveryPhoto;

  /// No description provided for @detailEvidenceGone.
  ///
  /// In en, this message translates to:
  /// **'This picture is no longer available.'**
  String get detailEvidenceGone;

  /// No description provided for @detailSignedBy.
  ///
  /// In en, this message translates to:
  /// **'Signed by {name}'**
  String detailSignedBy(String name);

  /// No description provided for @drawerUnpair.
  ///
  /// In en, this message translates to:
  /// **'Unpair this device'**
  String get drawerUnpair;

  /// No description provided for @errorForbidden.
  ///
  /// In en, this message translates to:
  /// **'That action is not permitted from the app.'**
  String get errorForbidden;

  /// No description provided for @errorNotPaired.
  ///
  /// In en, this message translates to:
  /// **'This device is no longer paired. Pair again from the desktop.'**
  String get errorNotPaired;

  /// No description provided for @errorNotPairedShort.
  ///
  /// In en, this message translates to:
  /// **'This device is no longer paired.'**
  String get errorNotPairedShort;

  /// No description provided for @errorPairingCodeInvalid.
  ///
  /// In en, this message translates to:
  /// **'That pairing code is invalid or has expired. Generate a fresh one on the desktop.'**
  String get errorPairingCodeInvalid;

  /// No description provided for @errorRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'Request failed (error {code}).'**
  String errorRequestFailed(int code);

  /// No description provided for @errorReviewCodeRejected.
  ///
  /// In en, this message translates to:
  /// **'That review code was not accepted.'**
  String get errorReviewCodeRejected;

  /// No description provided for @errorUnexpectedPairingResponse.
  ///
  /// In en, this message translates to:
  /// **'Unexpected response from the pairing service.'**
  String get errorUnexpectedPairingResponse;

  /// Estimated delivery date on a tracker row, abbreviated to fit.
  ///
  /// In en, this message translates to:
  /// **'ETA {date}'**
  String etaLabel(String date);

  /// Field label: an insured or claimed amount of money.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get fieldAmount;

  /// No description provided for @fieldAmountUsd.
  ///
  /// In en, this message translates to:
  /// **'Amount (USD)'**
  String get fieldAmountUsd;

  /// Field label: the carrier brand, e.g. USPS. The value is never translated.
  ///
  /// In en, this message translates to:
  /// **'Carrier'**
  String get fieldCarrier;

  /// USPS is a carrier name and stays in English.
  ///
  /// In en, this message translates to:
  /// **'Carrier (e.g. USPS)'**
  String get fieldCarrierHint;

  /// No description provided for @fieldCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get fieldCity;

  /// No description provided for @fieldContactEmail.
  ///
  /// In en, this message translates to:
  /// **'Contact email'**
  String get fieldContactEmail;

  /// Field label: what a shipment cost to buy.
  ///
  /// In en, this message translates to:
  /// **'Cost'**
  String get fieldCost;

  /// No description provided for @fieldCountryIso.
  ///
  /// In en, this message translates to:
  /// **'Country (ISO, e.g. US)'**
  String get fieldCountryIso;

  /// Field label: when the record was created.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get fieldCreated;

  /// No description provided for @fieldDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get fieldDescription;

  /// No description provided for @fieldInsuredAmount.
  ///
  /// In en, this message translates to:
  /// **'Insured amount (USD)'**
  String get fieldInsuredAmount;

  /// Field label: when the shipment record last changed. Shown beside a refund state because EasyPost keeps no date for the refund itself; never label this as the refund date, since any change moves it.
  ///
  /// In en, this message translates to:
  /// **'Last updated'**
  String get fieldLastUpdated;

  /// No description provided for @fieldName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get fieldName;

  /// Field label: the time window a carrier will collect within.
  ///
  /// In en, this message translates to:
  /// **'Pickup window'**
  String get fieldPickupWindow;

  /// No description provided for @fieldPostcode.
  ///
  /// In en, this message translates to:
  /// **'Postcode'**
  String get fieldPostcode;

  /// Field label: the insurance provider.
  ///
  /// In en, this message translates to:
  /// **'Provider'**
  String get fieldProvider;

  /// Field label: the user's own reference for a pickup.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get fieldReference;

  /// Field label for how far a refund request has got. Sits beside the parcel’s own status, which is a different thing, so keep the two distinguishable.
  ///
  /// In en, this message translates to:
  /// **'Refund'**
  String get fieldRefundStatus;

  /// Field label: the carrier's service level.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get fieldService;

  /// No description provided for @fieldStateRegion.
  ///
  /// In en, this message translates to:
  /// **'State / region'**
  String get fieldStateRegion;

  /// Field label: the status of a shipment, claim or pickup.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get fieldStatus;

  /// No description provided for @fieldStreet.
  ///
  /// In en, this message translates to:
  /// **'Street'**
  String get fieldStreet;

  /// No description provided for @fieldTrackingCode.
  ///
  /// In en, this message translates to:
  /// **'Tracking code'**
  String get fieldTrackingCode;

  /// No description provided for @fieldType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get fieldType;

  /// No description provided for @filterCarrierHeading.
  ///
  /// In en, this message translates to:
  /// **'Carrier'**
  String get filterCarrierHeading;

  /// No description provided for @filterHideDelivered.
  ///
  /// In en, this message translates to:
  /// **'Hide delivered'**
  String get filterHideDelivered;

  /// No description provided for @filterReset.
  ///
  /// In en, this message translates to:
  /// **'Reset filters'**
  String get filterReset;

  /// No description provided for @filterStatusHeading.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get filterStatusHeading;

  /// No description provided for @filterTooltip.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filterTooltip;

  /// No description provided for @historyEmpty.
  ///
  /// In en, this message translates to:
  /// **'No shipments yet.'**
  String get historyEmpty;

  /// No description provided for @htsCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied {code}'**
  String htsCopied(String code);

  /// No description provided for @htsCopyTooltip.
  ///
  /// In en, this message translates to:
  /// **'Copy code'**
  String get htsCopyTooltip;

  /// No description provided for @htsDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Reference lookup from the U.S. International Trade Commission. Correct classification remains the shipper’s responsibility.'**
  String get htsDisclaimer;

  /// No description provided for @htsNoResults.
  ///
  /// In en, this message translates to:
  /// **'No matching tariff codes.'**
  String get htsNoResults;

  /// No description provided for @htsPrompt.
  ///
  /// In en, this message translates to:
  /// **'Search for a tariff code above.'**
  String get htsPrompt;

  /// No description provided for @htsRateGeneral.
  ///
  /// In en, this message translates to:
  /// **'General {rate}'**
  String htsRateGeneral(String rate);

  /// No description provided for @htsRateOther.
  ///
  /// In en, this message translates to:
  /// **'Other {rate}'**
  String htsRateOther(String rate);

  /// No description provided for @htsRateSpecial.
  ///
  /// In en, this message translates to:
  /// **'Special {rate}'**
  String htsRateSpecial(String rate);

  /// No description provided for @htsSearchButton.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get htsSearchButton;

  /// No description provided for @htsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. copper wire'**
  String get htsSearchHint;

  /// No description provided for @htsSearchLabel.
  ///
  /// In en, this message translates to:
  /// **'Search tariff codes'**
  String get htsSearchLabel;

  /// No description provided for @htsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The tariff service is unavailable (error {code}). Please try again.'**
  String htsUnavailable(int code);

  /// EasyPost caps declared insurance at 5,000 US dollars and always reads the amount as USD, so the currency is not localised.
  ///
  /// In en, this message translates to:
  /// **'Insured amount must be between \$0.01 and \$5,000 USD.'**
  String get insuranceAmountRange;

  /// No description provided for @insuranceBuy.
  ///
  /// In en, this message translates to:
  /// **'Buy insurance'**
  String get insuranceBuy;

  /// No description provided for @insuranceEmpty.
  ///
  /// In en, this message translates to:
  /// **'No insurance policies yet.'**
  String get insuranceEmpty;

  /// No description provided for @insuranceFromAddress.
  ///
  /// In en, this message translates to:
  /// **'From address'**
  String get insuranceFromAddress;

  /// No description provided for @insuranceNotEnabled.
  ///
  /// In en, this message translates to:
  /// **'This EasyPost account is not enabled for standalone insurance. Ask EasyPost support to enable it, or add insurance when buying the label instead.'**
  String get insuranceNotEnabled;

  /// Insurance policy status: the policy was cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get insuranceStatusCancelled;

  /// Insurance policy status: the purchase did not go through.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get insuranceStatusFailed;

  /// Insurance policy status: created, not yet processed.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get insuranceStatusNew;

  /// Insurance policy status: waiting to be purchased, usually for the parcel to be tracked.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get insuranceStatusPending;

  /// Insurance policy status: cover is in force.
  ///
  /// In en, this message translates to:
  /// **'Purchased'**
  String get insuranceStatusPurchased;

  /// No description provided for @insuranceToAddress.
  ///
  /// In en, this message translates to:
  /// **'To address'**
  String get insuranceToAddress;

  /// No description provided for @manifestBarcodeHeading.
  ///
  /// In en, this message translates to:
  /// **'Scan at collection'**
  String get manifestBarcodeHeading;

  /// No description provided for @manifestBarcodeTip.
  ///
  /// In en, this message translates to:
  /// **'Show this barcode to the pickup driver so they can scan it.'**
  String get manifestBarcodeTip;

  /// No description provided for @manifestFieldAddress.
  ///
  /// In en, this message translates to:
  /// **'Origin address'**
  String get manifestFieldAddress;

  /// No description provided for @manifestNoTrackingCodes.
  ///
  /// In en, this message translates to:
  /// **'No tracking codes'**
  String get manifestNoTrackingCodes;

  /// No description provided for @manifestShipmentPlural.
  ///
  /// In en, this message translates to:
  /// **'shipments'**
  String get manifestShipmentPlural;

  /// No description provided for @manifestShipmentSingular.
  ///
  /// In en, this message translates to:
  /// **'shipment'**
  String get manifestShipmentSingular;

  /// No description provided for @manifestStatusCreated.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get manifestStatusCreated;

  /// No description provided for @manifestStatusCreating.
  ///
  /// In en, this message translates to:
  /// **'Creating…'**
  String get manifestStatusCreating;

  /// No description provided for @manifestStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get manifestStatusFailed;

  /// No description provided for @manifestTrackingCodesHeading.
  ///
  /// In en, this message translates to:
  /// **'Tracking codes'**
  String get manifestTrackingCodesHeading;

  /// No description provided for @manifestsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No manifests yet.'**
  String get manifestsEmpty;

  /// No description provided for @navClaims.
  ///
  /// In en, this message translates to:
  /// **'Claims'**
  String get navClaims;

  /// Sidebar section: past shipments.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get navHistory;

  /// Harmonized Tariff Schedule lookup. HTS stays as the acronym.
  ///
  /// In en, this message translates to:
  /// **'HTS Lookup'**
  String get navHts;

  /// No description provided for @navInsurance.
  ///
  /// In en, this message translates to:
  /// **'Insurance'**
  String get navInsurance;

  /// Sidebar section: Royal Mail manifests (ScanForms).
  ///
  /// In en, this message translates to:
  /// **'Manifests'**
  String get navManifests;

  /// No description provided for @navPickups.
  ///
  /// In en, this message translates to:
  /// **'Pickups'**
  String get navPickups;

  /// Navigation label for the section listing refund requests on bought labels.
  ///
  /// In en, this message translates to:
  /// **'Refunds'**
  String get navRefunds;

  /// No description provided for @navReports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get navReports;

  /// No description provided for @navSectionManage.
  ///
  /// In en, this message translates to:
  /// **'Track & manage'**
  String get navSectionManage;

  /// No description provided for @navSectionShipping.
  ///
  /// In en, this message translates to:
  /// **'Shipping'**
  String get navSectionShipping;

  /// No description provided for @navSectionTools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get navSectionTools;

  /// Sidebar section: the list of tracked shipments.
  ///
  /// In en, this message translates to:
  /// **'Tracking'**
  String get navTracking;

  /// No description provided for @navCreateShipment.
  ///
  /// In en, this message translates to:
  /// **'Create Shipment'**
  String get navCreateShipment;

  /// No description provided for @navAddressBook.
  ///
  /// In en, this message translates to:
  /// **'Address Book'**
  String get navAddressBook;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @setupTitle.
  ///
  /// In en, this message translates to:
  /// **'Easy-Post for Tablets'**
  String get setupTitle;

  /// No description provided for @setupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Paste your EasyPost API keys. They stay in this tablet’s keystore. Test mode is free; production buys real labels.'**
  String get setupSubtitle;

  /// No description provided for @setupTestKey.
  ///
  /// In en, this message translates to:
  /// **'Test API key'**
  String get setupTestKey;

  /// No description provided for @setupProductionKey.
  ///
  /// In en, this message translates to:
  /// **'Production API key (optional)'**
  String get setupProductionKey;

  /// No description provided for @setupContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get setupContinue;

  /// No description provided for @setupNeedOneKey.
  ///
  /// In en, this message translates to:
  /// **'Add a test key or a production key to continue.'**
  String get setupNeedOneKey;

  /// No description provided for @setupFindKeys.
  ///
  /// In en, this message translates to:
  /// **'Find your keys at easypost.com'**
  String get setupFindKeys;

  /// No description provided for @modeTest.
  ///
  /// In en, this message translates to:
  /// **'Test mode'**
  String get modeTest;

  /// No description provided for @modeTestHint.
  ///
  /// In en, this message translates to:
  /// **'Free. Labels are not valid for postage.'**
  String get modeTestHint;

  /// No description provided for @modeProduction.
  ///
  /// In en, this message translates to:
  /// **'Production mode'**
  String get modeProduction;

  /// No description provided for @modeProductionHint.
  ///
  /// In en, this message translates to:
  /// **'Real labels, real postage. Confirm before every purchase.'**
  String get modeProductionHint;

  /// No description provided for @modeProductionBanner.
  ///
  /// In en, this message translates to:
  /// **'Production mode — buying a rate spends real money.'**
  String get modeProductionBanner;

  /// No description provided for @settingsNeedProdKey.
  ///
  /// In en, this message translates to:
  /// **'Add a production API key before switching to production.'**
  String get settingsNeedProdKey;

  /// No description provided for @settingsClearKeys.
  ///
  /// In en, this message translates to:
  /// **'Remove keys from this tablet'**
  String get settingsClearKeys;

  /// No description provided for @createFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get createFrom;

  /// No description provided for @createTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get createTo;

  /// No description provided for @createParcel.
  ///
  /// In en, this message translates to:
  /// **'Parcel'**
  String get createParcel;

  /// No description provided for @createNeedWeight.
  ///
  /// In en, this message translates to:
  /// **'Enter a weight in ounces.'**
  String get createNeedWeight;

  /// No description provided for @fieldWeightOz.
  ///
  /// In en, this message translates to:
  /// **'Weight (oz)'**
  String get fieldWeightOz;

  /// No description provided for @fieldLength.
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get fieldLength;

  /// No description provided for @fieldWidth.
  ///
  /// In en, this message translates to:
  /// **'Width'**
  String get fieldWidth;

  /// No description provided for @fieldHeight.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get fieldHeight;

  /// No description provided for @getRates.
  ///
  /// In en, this message translates to:
  /// **'Get rates'**
  String get getRates;

  /// No description provided for @ratesHeading.
  ///
  /// In en, this message translates to:
  /// **'Rates, cheapest first'**
  String get ratesHeading;

  /// No description provided for @buyLabel.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get buyLabel;

  /// No description provided for @buyConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Buy this label?'**
  String get buyConfirmTitle;

  /// No description provided for @buyConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This spends real postage on your EasyPost production account.'**
  String get buyConfirmBody;

  /// No description provided for @labelBought.
  ///
  /// In en, this message translates to:
  /// **'Label bought.'**
  String get labelBought;

  /// No description provided for @openLabel.
  ///
  /// In en, this message translates to:
  /// **'Open label'**
  String get openLabel;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get days;

  /// No description provided for @addressBookInline.
  ///
  /// In en, this message translates to:
  /// **'Enter from and to addresses on Create Shipment. A saved address book is next.'**
  String get addressBookInline;

  /// No description provided for @navDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get navDashboard;

  /// No description provided for @navBatch.
  ///
  /// In en, this message translates to:
  /// **'Batch'**
  String get navBatch;

  /// No description provided for @addressBookEmpty.
  ///
  /// In en, this message translates to:
  /// **'No saved addresses yet. Add one to reuse it on Create Shipment.'**
  String get addressBookEmpty;

  /// No description provided for @addressBookAdd.
  ///
  /// In en, this message translates to:
  /// **'Add address'**
  String get addressBookAdd;

  /// No description provided for @addressBookLabel.
  ///
  /// In en, this message translates to:
  /// **'Label (optional)'**
  String get addressBookLabel;

  /// No description provided for @addressBookSave.
  ///
  /// In en, this message translates to:
  /// **'Edit address'**
  String get addressBookSave;

  /// No description provided for @addressBookDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get addressBookDelete;

  /// No description provided for @addressBookVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify and save'**
  String get addressBookVerify;

  /// No description provided for @addressBookVerifyFailed.
  ///
  /// In en, this message translates to:
  /// **'This address could not be verified'**
  String get addressBookVerifyFailed;

  /// No description provided for @addressBookSaveAnyway.
  ///
  /// In en, this message translates to:
  /// **'Save anyway'**
  String get addressBookSaveAnyway;

  /// No description provided for @addressBookVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get addressBookVerified;

  /// No description provided for @addressBookPickFrom.
  ///
  /// In en, this message translates to:
  /// **'Use a saved from address'**
  String get addressBookPickFrom;

  /// No description provided for @addressBookPickTo.
  ///
  /// In en, this message translates to:
  /// **'Use a saved to address'**
  String get addressBookPickTo;

  /// No description provided for @addressBookUnsaved.
  ///
  /// In en, this message translates to:
  /// **'Type an address'**
  String get addressBookUnsaved;

  /// No description provided for @customsHeading.
  ///
  /// In en, this message translates to:
  /// **'Customs'**
  String get customsHeading;

  /// No description provided for @customsDescription.
  ///
  /// In en, this message translates to:
  /// **'Contents'**
  String get customsDescription;

  /// No description provided for @customsQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get customsQuantity;

  /// No description provided for @customsValue.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get customsValue;

  /// No description provided for @customsSigner.
  ///
  /// In en, this message translates to:
  /// **'Customs signer'**
  String get customsSigner;

  /// No description provided for @customsNeedSigner.
  ///
  /// In en, this message translates to:
  /// **'International shipments need a customs signer.'**
  String get customsNeedSigner;

  /// No description provided for @customsNeedItem.
  ///
  /// In en, this message translates to:
  /// **'Add at least one customs item.'**
  String get customsNeedItem;

  /// No description provided for @customsInternational.
  ///
  /// In en, this message translates to:
  /// **'The destination is in another country, so a customs declaration is required.'**
  String get customsInternational;

  /// No description provided for @fieldHsTariff.
  ///
  /// In en, this message translates to:
  /// **'HS tariff (optional)'**
  String get fieldHsTariff;

  /// No description provided for @fieldOriginCountry.
  ///
  /// In en, this message translates to:
  /// **'Origin country'**
  String get fieldOriginCountry;

  /// No description provided for @unlockTitle.
  ///
  /// In en, this message translates to:
  /// **'Production unlock'**
  String get unlockTitle;

  /// No description provided for @unlockBody.
  ///
  /// In en, this message translates to:
  /// **'A one-time Google Play purchase unlocks real postage. Test mode stays free.'**
  String get unlockBody;

  /// No description provided for @unlockBuy.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get unlockBuy;

  /// No description provided for @unlockRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore purchase'**
  String get unlockRestore;

  /// No description provided for @unlockOwned.
  ///
  /// In en, this message translates to:
  /// **'Production unlocked'**
  String get unlockOwned;

  /// No description provided for @unlockOwnedHint.
  ///
  /// In en, this message translates to:
  /// **'This tablet can buy real labels with a production API key.'**
  String get unlockOwnedHint;

  /// No description provided for @unlockNeed.
  ///
  /// In en, this message translates to:
  /// **'Unlock production on this tablet before switching to production mode.'**
  String get unlockNeed;

  /// No description provided for @unlockFailed.
  ///
  /// In en, this message translates to:
  /// **'The purchase did not complete. Try again, or restore an existing purchase.'**
  String get unlockFailed;

  /// No description provided for @dashboardEmpty.
  ///
  /// In en, this message translates to:
  /// **'No shipments yet. Create one to see live rates and buy a label.'**
  String get dashboardEmpty;

  /// No description provided for @dashboardShipments.
  ///
  /// In en, this message translates to:
  /// **'Shipments'**
  String get dashboardShipments;

  /// No description provided for @dashboardOpenTrackers.
  ///
  /// In en, this message translates to:
  /// **'In transit'**
  String get dashboardOpenTrackers;

  /// No description provided for @dashboardProblems.
  ///
  /// In en, this message translates to:
  /// **'Needs attention'**
  String get dashboardProblems;

  /// No description provided for @dashboardRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent labels'**
  String get dashboardRecent;

  /// No description provided for @dashboardPendingRefunds.
  ///
  /// In en, this message translates to:
  /// **'Refunds pending'**
  String get dashboardPendingRefunds;

  /// No description provided for @dashboardSpend.
  ///
  /// In en, this message translates to:
  /// **'Spend'**
  String get dashboardSpend;

  /// No description provided for @batchEmpty.
  ///
  /// In en, this message translates to:
  /// **'No batches yet.'**
  String get batchEmpty;

  /// No description provided for @batchCreate.
  ///
  /// In en, this message translates to:
  /// **'Create batch'**
  String get batchCreate;

  /// No description provided for @batchFrom.
  ///
  /// In en, this message translates to:
  /// **'Origin address'**
  String get batchFrom;

  /// No description provided for @batchAddRow.
  ///
  /// In en, this message translates to:
  /// **'Add recipient'**
  String get batchAddRow;

  /// No description provided for @batchBuy.
  ///
  /// In en, this message translates to:
  /// **'Buy batch'**
  String get batchBuy;

  /// No description provided for @batchCreated.
  ///
  /// In en, this message translates to:
  /// **'Batch created.'**
  String get batchCreated;

  /// No description provided for @batchExisting.
  ///
  /// In en, this message translates to:
  /// **'Existing batches'**
  String get batchExisting;

  /// No description provided for @pairAction.
  ///
  /// In en, this message translates to:
  /// **'Pair'**
  String get pairAction;

  /// No description provided for @pairEnterReviewCode.
  ///
  /// In en, this message translates to:
  /// **'Enter review code instead'**
  String get pairEnterReviewCode;

  /// No description provided for @pairInstructions.
  ///
  /// In en, this message translates to:
  /// **'Open Easy-Post Desktop, choose “Pair mobile app”, and scan the QR code shown there.'**
  String get pairInstructions;

  /// No description provided for @pairReviewCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Review code'**
  String get pairReviewCodeHint;

  /// No description provided for @pairReviewDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter review code'**
  String get pairReviewDialogTitle;

  /// No description provided for @pairTitle.
  ///
  /// In en, this message translates to:
  /// **'Pair with desktop'**
  String get pairTitle;

  /// Button that unpairs the phone and opens the pairing scanner.
  ///
  /// In en, this message translates to:
  /// **'Pair again'**
  String get pairingLostAction;

  /// Explanation under pairingLostTitle.
  ///
  /// In en, this message translates to:
  /// **'Its access was revoked or no longer matches the desktop. Pair it again to see your shipments.'**
  String get pairingLostBody;

  /// Heading of the screen shown when the server refuses this phone's pairing (revoked, or no longer matching the desktop).
  ///
  /// In en, this message translates to:
  /// **'This phone is no longer paired'**
  String get pairingLostTitle;

  /// No description provided for @pickupCancelBody.
  ///
  /// In en, this message translates to:
  /// **'Cancel pickup {id}? This cannot be undone.'**
  String pickupCancelBody(String id);

  /// No description provided for @pickupCancelConfirm.
  ///
  /// In en, this message translates to:
  /// **'Cancel pickup'**
  String get pickupCancelConfirm;

  /// Confirmation after a pickup was cancelled.
  ///
  /// In en, this message translates to:
  /// **'Pickup cancelled.'**
  String get pickupCancelDone;

  /// No description provided for @pickupCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel pickup?'**
  String get pickupCancelTitle;

  /// No description provided for @pickupKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get pickupKeep;

  /// Pickup status: the collection was cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get pickupStatusCanceled;

  /// Pickup status: a carrier collection is booked.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get pickupStatusScheduled;

  /// No description provided for @pickupsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No pickups scheduled yet.'**
  String get pickupsEmpty;

  /// Refund state: the carrier agreed and credited the label.
  ///
  /// In en, this message translates to:
  /// **'Refunded'**
  String get refundStatusRefunded;

  /// Refund state: the carrier refused, usually because the label was used.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get refundStatusRejected;

  /// Refund state: asked for, and the carrier has not answered yet.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get refundStatusSubmitted;

  /// Shown when no label in the account has had a refund requested.
  ///
  /// In en, this message translates to:
  /// **'No refunds have been requested yet.'**
  String get refundsEmpty;

  /// No description provided for @reportsByCarrier.
  ///
  /// In en, this message translates to:
  /// **'By carrier'**
  String get reportsByCarrier;

  /// Subtitle under a carrier in the Reports breakdown. Written as a label and a number rather than a counted noun, so no locale needs a plural rule for it.
  ///
  /// In en, this message translates to:
  /// **'Shipments: {count}'**
  String reportsCarrierShipments(int count);

  /// No description provided for @reportsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No purchased shipments to report yet.'**
  String get reportsEmpty;

  /// Reports card: the value of labels with a refund requested but not yet settled. Still counted in total spend.
  ///
  /// In en, this message translates to:
  /// **'Refunds pending'**
  String get reportsRefundsPending;

  /// No description provided for @reportsShipments.
  ///
  /// In en, this message translates to:
  /// **'Shipments'**
  String get reportsShipments;

  /// No description provided for @reportsTotalSpend.
  ///
  /// In en, this message translates to:
  /// **'Total spend'**
  String get reportsTotalSpend;

  /// Placeholder in the search bar shown on list screens.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchHint;

  /// Shown when a search query filters out every item in a list.
  ///
  /// In en, this message translates to:
  /// **'No results match your search.'**
  String get searchNoResults;

  /// No description provided for @sortByCarrier.
  ///
  /// In en, this message translates to:
  /// **'Sort by carrier'**
  String get sortByCarrier;

  /// No description provided for @sortByCode.
  ///
  /// In en, this message translates to:
  /// **'Sort by tracking code'**
  String get sortByCode;

  /// No description provided for @sortByStatus.
  ///
  /// In en, this message translates to:
  /// **'Sort by status'**
  String get sortByStatus;

  /// No description provided for @sortByUpdated.
  ///
  /// In en, this message translates to:
  /// **'Sort by recently updated'**
  String get sortByUpdated;

  /// No description provided for @sortTooltip.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get sortTooltip;

  /// No description provided for @statusAvailableForPickup.
  ///
  /// In en, this message translates to:
  /// **'Available for pickup'**
  String get statusAvailableForPickup;

  /// No description provided for @statusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get statusCancelled;

  /// No description provided for @statusDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get statusDelivered;

  /// No description provided for @statusError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get statusError;

  /// No description provided for @statusFailure.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get statusFailure;

  /// No description provided for @statusInTransit.
  ///
  /// In en, this message translates to:
  /// **'In transit'**
  String get statusInTransit;

  /// No description provided for @statusOutForDelivery.
  ///
  /// In en, this message translates to:
  /// **'Out for delivery'**
  String get statusOutForDelivery;

  /// EasyPost tracker status. Statuses are prose and translate; carrier names never do.
  ///
  /// In en, this message translates to:
  /// **'Pre-transit'**
  String get statusPreTransit;

  /// No description provided for @statusReturnToSender.
  ///
  /// In en, this message translates to:
  /// **'Return to sender'**
  String get statusReturnToSender;

  /// No description provided for @statusUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get statusUnknown;

  /// No description provided for @trackersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No shipments are being tracked yet.'**
  String get trackersEmpty;

  /// No description provided for @trackersNoMatch.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches the current filters.'**
  String get trackersNoMatch;

  /// Count line above a filtered tracker list.
  ///
  /// In en, this message translates to:
  /// **'Showing {shown} of {total}'**
  String trackersShowing(int shown, int total);

  /// Shown after unpairing while offline. The phone is already unpaired on the device; the server will be told to revoke its access on a later launch or return to the app.
  ///
  /// In en, this message translates to:
  /// **'Unpaired. The server could not be reached, so this phone’s access will be revoked as soon as it is back online.'**
  String get unpairRevokeQueued;

  /// No description provided for @validationDescribeIssue.
  ///
  /// In en, this message translates to:
  /// **'Describe the issue'**
  String get validationDescribeIssue;

  /// No description provided for @validationEnterAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount'**
  String get validationEnterAmount;

  /// No description provided for @validationEnterEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter an email'**
  String get validationEnterEmail;

  /// No description provided for @validationRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get validationRequired;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'cs',
    'de',
    'el',
    'en',
    'es',
    'fr',
    'he',
    'hi',
    'hr',
    'hu',
    'id',
    'it',
    'ja',
    'ko',
    'ms',
    'nl',
    'pl',
    'pt',
    'ro',
    'ru',
    'sv',
    'th',
    'tr',
    'uk',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'cs':
      return AppLocalizationsCs();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'he':
      return AppLocalizationsHe();
    case 'hi':
      return AppLocalizationsHi();
    case 'hr':
      return AppLocalizationsHr();
    case 'hu':
      return AppLocalizationsHu();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'ms':
      return AppLocalizationsMs();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sv':
      return AppLocalizationsSv();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
