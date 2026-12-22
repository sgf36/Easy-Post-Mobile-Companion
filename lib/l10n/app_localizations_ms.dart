// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get actionCancel => 'Batal';

  @override
  String get appTitle => 'Easy-Post Mobile Companion';

  @override
  String get carrierUnknown => 'Syarikat penghantaran tidak diketahui';

  @override
  String get carrierUnknownShort => 'Tidak diketahui';

  @override
  String get claimAttachmentNote =>
      'Tuntutan kerosakan dan kecurian memerlukan foto atau invois sebagai bukti. Failkannya dalam aplikasi desktop, tempat dokumen boleh dilampirkan.';

  @override
  String get claimAttachmentSnack =>
      'Tuntutan kerosakan dan kecurian memerlukan bukti yang hanya boleh dilampirkan dalam aplikasi desktop. Tuntutan kehilangan boleh difailkan di sini.';

  @override
  String get claimStatusApproved => 'Diluluskan';

  @override
  String get claimStatusApprovedPartial => 'Diluluskan sebahagian';

  @override
  String get claimStatusCancelled => 'Dibatalkan';

  @override
  String get claimStatusInReview => 'Dalam semakan';

  @override
  String get claimStatusNeedsAction => 'Tindakan diperlukan';

  @override
  String get claimStatusRejected => 'Ditolak';

  @override
  String get claimStatusSubmitted => 'Dihantar';

  @override
  String get claimSubmit => 'Hantar tuntutan';

  @override
  String get claimTypeDamage => 'Kerosakan';

  @override
  String get claimTypeLoss => 'Kehilangan';

  @override
  String get claimTypeTheft => 'Kecurian';

  @override
  String get claimsEmpty => 'Belum ada tuntutan.';

  @override
  String get claimsFile => 'Failkan tuntutan';

  @override
  String createdLabel(String date) {
    return 'Dicipta $date';
  }

  @override
  String get detailClaim => 'Tuntutan';

  @override
  String detailEstimatedDelivery(String date) {
    return 'Anggaran penghantaran $date';
  }

  @override
  String get detailHistoryHeading => 'Sejarah';

  @override
  String get detailInsurancePolicy => 'Polisi insurans';

  @override
  String get detailManifest => 'Manifes';

  @override
  String get detailMapUnavailable => 'Peta tidak tersedia untuk lokasi ini.';

  @override
  String get detailNoScanHistory => 'Belum ada rekod imbasan.';

  @override
  String get detailNothingFurther => 'Tiada butiran lanjut.';

  @override
  String get detailPickup => 'Pengambilan';

  @override
  String get detailRefund => 'Permohonan bayaran balik';

  @override
  String get detailShipment => 'Penghantaran';

  @override
  String detailViewOn(String name) {
    return 'Lihat di $name';
  }

  @override
  String get detailSignature => 'Tandatangan';

  @override
  String get detailDeliveryPhoto => 'Foto penghantaran';

  @override
  String get detailEvidenceGone => 'Gambar ini tidak lagi tersedia.';

  @override
  String detailSignedBy(String name) {
    return 'Ditandatangani oleh $name';
  }

  @override
  String get drawerUnpair => 'Nyahgandingkan peranti ini';

  @override
  String get errorForbidden =>
      'Tindakan itu tidak dibenarkan daripada aplikasi.';

  @override
  String get errorNotPaired =>
      'Peranti ini tidak lagi digandingkan. Gandingkannya semula dari desktop.';

  @override
  String get errorNotPairedShort => 'Peranti ini tidak lagi digandingkan.';

  @override
  String get errorPairingCodeInvalid =>
      'Kod gandingan ini tidak sah atau telah tamat tempoh. Jana yang baharu pada desktop.';

  @override
  String errorRequestFailed(int code) {
    return 'Permintaan gagal (ralat $code).';
  }

  @override
  String get errorReviewCodeRejected => 'Kod semakan ini tidak diterima.';

  @override
  String get errorUnexpectedPairingResponse =>
      'Respons tidak dijangka daripada perkhidmatan gandingan.';

  @override
  String etaLabel(String date) {
    return 'Angg. $date';
  }

  @override
  String get fieldAmount => 'Jumlah';

  @override
  String get fieldAmountUsd => 'Jumlah (USD)';

  @override
  String get fieldCarrier => 'Kurier';

  @override
  String get fieldCarrierHint => 'Syarikat penghantaran (cth. USPS)';

  @override
  String get fieldCity => 'Bandar';

  @override
  String get fieldContactEmail => 'E-mel hubungan';

  @override
  String get fieldCost => 'Kos';

  @override
  String get fieldCountryIso => 'Negara (ISO, cth. US)';

  @override
  String get fieldCreated => 'Dicipta';

  @override
  String get fieldDescription => 'Penerangan';

  @override
  String get fieldInsuredAmount => 'Nilai dilindungi (USD)';

  @override
  String get fieldLastUpdated => 'Kemas kini terakhir';

  @override
  String get fieldName => 'Nama';

  @override
  String get fieldPickupWindow => 'Tempoh pengambilan';

  @override
  String get fieldPostcode => 'Poskod';

  @override
  String get fieldProvider => 'Penyedia';

  @override
  String get fieldReference => 'Rujukan';

  @override
  String get fieldRefundStatus => 'Bayaran balik';

  @override
  String get fieldService => 'Perkhidmatan';

  @override
  String get fieldStateRegion => 'Negeri / wilayah';

  @override
  String get fieldStatus => 'Status';

  @override
  String get fieldStreet => 'Jalan';

  @override
  String get fieldTrackingCode => 'Kod penjejakan';

  @override
  String get fieldType => 'Jenis';

  @override
  String get filterCarrierHeading => 'Syarikat penghantaran';

  @override
  String get filterHideDelivered => 'Sembunyikan yang dihantar';

  @override
  String get filterReset => 'Set semula penapis';

  @override
  String get filterStatusHeading => 'Status';

  @override
  String get filterTooltip => 'Tapis';

  @override
  String get historyEmpty => 'Belum ada penghantaran.';

  @override
  String htsCopied(String code) {
    return '$code disalin';
  }

  @override
  String get htsCopyTooltip => 'Salin kod';

  @override
  String get htsDisclaimer =>
      'Carian rujukan daripada U.S. International Trade Commission. Pengelasan yang betul kekal menjadi tanggungjawab penghantar.';

  @override
  String get htsNoResults => 'Tiada kod tarif yang sepadan.';

  @override
  String get htsPrompt => 'Cari kod tarif di atas.';

  @override
  String htsRateGeneral(String rate) {
    return 'Umum $rate';
  }

  @override
  String htsRateOther(String rate) {
    return 'Lain $rate';
  }

  @override
  String htsRateSpecial(String rate) {
    return 'Khas $rate';
  }

  @override
  String get htsSearchButton => 'Cari';

  @override
  String get htsSearchHint => 'cth. dawai tembaga';

  @override
  String get htsSearchLabel => 'Cari kod tarif';

  @override
  String htsUnavailable(int code) {
    return 'Perkhidmatan tarif tidak tersedia (ralat $code). Sila cuba lagi.';
  }

  @override
  String get insuranceAmountRange =>
      'Nilai dilindungi mestilah antara 0.01 dan 5,000 USD.';

  @override
  String get insuranceBuy => 'Beli insurans';

  @override
  String get insuranceEmpty => 'Belum ada polisi.';

  @override
  String get insuranceFromAddress => 'Alamat penghantar';

  @override
  String get insuranceNotEnabled =>
      'Akaun EasyPost ini tidak didayakan untuk insurans berasingan. Minta sokongan EasyPost mendayakannya, atau tambah insurans semasa membeli label.';

  @override
  String get insuranceStatusCancelled => 'Dibatalkan';

  @override
  String get insuranceStatusFailed => 'Gagal';

  @override
  String get insuranceStatusNew => 'Baharu';

  @override
  String get insuranceStatusPending => 'Belum selesai';

  @override
  String get insuranceStatusPurchased => 'Dibeli';

  @override
  String get insuranceToAddress => 'Alamat penerima';

  @override
  String get manifestBarcodeHeading => 'Imbas semasa kutipan';

  @override
  String get manifestBarcodeTip =>
      'Tunjukkan kod bar ini kepada pemandu kutipan supaya dapat diimbas.';

  @override
  String get manifestFieldAddress => 'Alamat asal';

  @override
  String get manifestNoTrackingCodes => 'Tiada kod penjejakan';

  @override
  String get manifestShipmentPlural => 'penghantaran';

  @override
  String get manifestShipmentSingular => 'penghantaran';

  @override
  String get manifestStatusCreated => 'Dicipta';

  @override
  String get manifestStatusCreating => 'Sedang dicipta…';

  @override
  String get manifestStatusFailed => 'Gagal';

  @override
  String get manifestTrackingCodesHeading => 'Kod penjejakan';

  @override
  String get manifestsEmpty => 'Tiada manifes lagi.';

  @override
  String get navClaims => 'Tuntutan';

  @override
  String get navHistory => 'Sejarah';

  @override
  String get navHts => 'Carian HTS';

  @override
  String get navInsurance => 'Insurans';

  @override
  String get navManifests => 'Manifes';

  @override
  String get navPickups => 'Pengambilan';

  @override
  String get navRefunds => 'Bayaran balik';

  @override
  String get navReports => 'Laporan';

  @override
  String get navSectionManage => 'Jejak dan urus';

  @override
  String get navSectionShipping => 'Shipping';

  @override
  String get navSectionTools => 'Alat';

  @override
  String get navTracking => 'Penjejakan';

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
  String get pairAction => 'Gandingkan';

  @override
  String get pairEnterReviewCode => 'Masukkan kod semakan sebaliknya';

  @override
  String get pairInstructions =>
      'Buka Easy-Post Desktop, pilih «Gandingkan aplikasi mudah alih», kemudian imbas kod QR yang dipaparkan.';

  @override
  String get pairReviewCodeHint => 'Kod semakan';

  @override
  String get pairReviewDialogTitle => 'Masukkan kod semakan';

  @override
  String get pairTitle => 'Gandingkan dengan desktop';

  @override
  String get pairingLostAction => 'Gandingkan semula';

  @override
  String get pairingLostBody =>
      'Aksesnya telah dibatalkan atau tidak lagi sepadan dengan desktop. Gandingkannya semula untuk melihat penghantaran anda.';

  @override
  String get pairingLostTitle => 'Telefon ini tidak lagi digandingkan';

  @override
  String pickupCancelBody(String id) {
    return 'Batalkan pengambilan $id? Tindakan ini tidak boleh dibatalkan.';
  }

  @override
  String get pickupCancelConfirm => 'Batalkan pengambilan';

  @override
  String get pickupCancelDone => 'Pengambilan dibatalkan.';

  @override
  String get pickupCancelTitle => 'Batalkan pengambilan?';

  @override
  String get pickupKeep => 'Kekalkan';

  @override
  String get pickupStatusCanceled => 'Dibatalkan';

  @override
  String get pickupStatusScheduled => 'Dijadualkan';

  @override
  String get pickupsEmpty => 'Belum ada pengambilan dijadualkan.';

  @override
  String get refundStatusRefunded => 'Dibayar balik';

  @override
  String get refundStatusRejected => 'Ditolak';

  @override
  String get refundStatusSubmitted => 'Dihantar';

  @override
  String get refundsEmpty => 'Belum ada bayaran balik yang dipohon.';

  @override
  String get reportsByCarrier => 'Mengikut syarikat penghantaran';

  @override
  String reportsCarrierShipments(int count) {
    return 'Penghantaran: $count';
  }

  @override
  String get reportsEmpty => 'Belum ada penghantaran dibeli untuk dilaporkan.';

  @override
  String get reportsRefundsPending => 'Bayaran balik belum selesai';

  @override
  String get reportsShipments => 'Penghantaran';

  @override
  String get reportsTotalSpend => 'Jumlah perbelanjaan';

  @override
  String get searchHint => 'Cari';

  @override
  String get searchNoResults => 'Tiada hasil yang sepadan dengan carian anda.';

  @override
  String get sortByCarrier => 'Isih mengikut syarikat penghantaran';

  @override
  String get sortByCode => 'Isih mengikut kod penjejakan';

  @override
  String get sortByStatus => 'Isih mengikut status';

  @override
  String get sortByUpdated => 'Isih mengikut kemas kini terkini';

  @override
  String get sortTooltip => 'Isih';

  @override
  String get statusAvailableForPickup => 'Sedia untuk diambil';

  @override
  String get statusCancelled => 'Dibatalkan';

  @override
  String get statusDelivered => 'Dihantar';

  @override
  String get statusError => 'Ralat';

  @override
  String get statusFailure => 'Gagal';

  @override
  String get statusInTransit => 'Dalam penghantaran';

  @override
  String get statusOutForDelivery => 'Dalam penghantaran akhir';

  @override
  String get statusPreTransit => 'Sebelum penghantaran';

  @override
  String get statusReturnToSender => 'Dikembalikan kepada penghantar';

  @override
  String get statusUnknown => 'Tidak diketahui';

  @override
  String get trackersEmpty => 'Belum ada penghantaran yang dijejak.';

  @override
  String get trackersNoMatch => 'Tiada yang sepadan dengan penapis semasa.';

  @override
  String trackersShowing(int shown, int total) {
    return 'Memaparkan $shown daripada $total';
  }

  @override
  String get unpairRevokeQueued =>
      'Gandingan dinyahkan. Pelayan tidak dapat dicapai, jadi akses telefon ini akan dibatalkan sebaik sahaja ia kembali dalam talian.';

  @override
  String get validationDescribeIssue => 'Terangkan masalahnya';

  @override
  String get validationEnterAmount => 'Masukkan jumlah';

  @override
  String get validationEnterEmail => 'Masukkan e-mel';

  @override
  String get validationRequired => 'Diperlukan';
}
