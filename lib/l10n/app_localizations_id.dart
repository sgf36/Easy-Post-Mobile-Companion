// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get actionCancel => 'Batal';

  @override
  String get appTitle => 'Easy-Post Mobile Companion';

  @override
  String get carrierUnknown => 'Kurir tidak diketahui';

  @override
  String get carrierUnknownShort => 'Tidak diketahui';

  @override
  String get claimAttachmentNote =>
      'Klaim kerusakan dan pencurian memerlukan foto atau faktur sebagai bukti. Ajukan lewat aplikasi desktop, tempat dokumen dapat dilampirkan.';

  @override
  String get claimAttachmentSnack =>
      'Klaim kerusakan dan pencurian memerlukan bukti yang hanya dapat dilampirkan di aplikasi desktop. Klaim kehilangan dapat diajukan di sini.';

  @override
  String get claimStatusApproved => 'Disetujui';

  @override
  String get claimStatusApprovedPartial => 'Disetujui sebagian';

  @override
  String get claimStatusCancelled => 'Dibatalkan';

  @override
  String get claimStatusInReview => 'Sedang ditinjau';

  @override
  String get claimStatusNeedsAction => 'Perlu tindakan';

  @override
  String get claimStatusRejected => 'Ditolak';

  @override
  String get claimStatusSubmitted => 'Dikirim';

  @override
  String get claimSubmit => 'Kirim klaim';

  @override
  String get claimTypeDamage => 'Kerusakan';

  @override
  String get claimTypeLoss => 'Kehilangan';

  @override
  String get claimTypeTheft => 'Pencurian';

  @override
  String get claimsEmpty => 'Belum ada klaim.';

  @override
  String get claimsFile => 'Ajukan klaim';

  @override
  String createdLabel(String date) {
    return 'Dibuat $date';
  }

  @override
  String get detailClaim => 'Klaim';

  @override
  String detailEstimatedDelivery(String date) {
    return 'Estimasi pengiriman $date';
  }

  @override
  String get detailHistoryHeading => 'Riwayat';

  @override
  String get detailInsurancePolicy => 'Polis asuransi';

  @override
  String get detailManifest => 'Manifes';

  @override
  String get detailMapUnavailable => 'Peta tidak tersedia untuk lokasi ini.';

  @override
  String get detailNoScanHistory => 'Belum ada catatan pemindaian.';

  @override
  String get detailNothingFurther => 'Tidak ada detail lain.';

  @override
  String get detailPickup => 'Penjemputan';

  @override
  String get detailRefund => 'Permintaan pengembalian dana';

  @override
  String get detailShipment => 'Pengiriman';

  @override
  String detailViewOn(String name) {
    return 'Lihat di $name';
  }

  @override
  String get detailSignature => 'Tanda tangan';

  @override
  String get detailDeliveryPhoto => 'Foto pengiriman';

  @override
  String get detailEvidenceGone => 'Gambar ini tidak lagi tersedia.';

  @override
  String detailSignedBy(String name) {
    return 'Ditandatangani oleh $name';
  }

  @override
  String get drawerUnpair => 'Putuskan pasangan perangkat ini';

  @override
  String get errorForbidden => 'Tindakan itu tidak diizinkan dari aplikasi.';

  @override
  String get errorNotPaired =>
      'Perangkat ini tidak lagi terpasang. Pasangkan lagi dari desktop.';

  @override
  String get errorNotPairedShort => 'Perangkat ini tidak lagi terpasang.';

  @override
  String get errorPairingCodeInvalid =>
      'Kode pemasangan ini tidak valid atau telah kedaluwarsa. Buat yang baru di desktop.';

  @override
  String errorRequestFailed(int code) {
    return 'Permintaan gagal (kesalahan $code).';
  }

  @override
  String get errorReviewCodeRejected => 'Kode peninjauan ini tidak diterima.';

  @override
  String get errorUnexpectedPairingResponse =>
      'Respons tak terduga dari layanan pemasangan.';

  @override
  String etaLabel(String date) {
    return 'Perk. $date';
  }

  @override
  String get fieldAmount => 'Jumlah';

  @override
  String get fieldAmountUsd => 'Jumlah (USD)';

  @override
  String get fieldCarrier => 'Kurir';

  @override
  String get fieldCarrierHint => 'Kurir (mis. USPS)';

  @override
  String get fieldCity => 'Kota';

  @override
  String get fieldContactEmail => 'Email kontak';

  @override
  String get fieldCost => 'Biaya';

  @override
  String get fieldCountryIso => 'Negara (ISO, mis. US)';

  @override
  String get fieldCreated => 'Dibuat';

  @override
  String get fieldDescription => 'Deskripsi';

  @override
  String get fieldInsuredAmount => 'Nilai pertanggungan (USD)';

  @override
  String get fieldLastUpdated => 'Terakhir diperbarui';

  @override
  String get fieldName => 'Nama';

  @override
  String get fieldPickupWindow => 'Jendela penjemputan';

  @override
  String get fieldPostcode => 'Kode pos';

  @override
  String get fieldProvider => 'Penyedia';

  @override
  String get fieldReference => 'Referensi';

  @override
  String get fieldRefundStatus => 'Pengembalian dana';

  @override
  String get fieldService => 'Layanan';

  @override
  String get fieldStateRegion => 'Negara bagian / wilayah';

  @override
  String get fieldStatus => 'Status';

  @override
  String get fieldStreet => 'Jalan';

  @override
  String get fieldTrackingCode => 'Nomor resi';

  @override
  String get fieldType => 'Jenis';

  @override
  String get filterCarrierHeading => 'Kurir';

  @override
  String get filterHideDelivered => 'Sembunyikan yang terkirim';

  @override
  String get filterReset => 'Atur ulang filter';

  @override
  String get filterStatusHeading => 'Status';

  @override
  String get filterTooltip => 'Filter';

  @override
  String get historyEmpty => 'Belum ada pengiriman.';

  @override
  String htsCopied(String code) {
    return '$code disalin';
  }

  @override
  String get htsCopyTooltip => 'Salin kode';

  @override
  String get htsDisclaimer =>
      'Pencarian rujukan dari U.S. International Trade Commission. Klasifikasi yang benar tetap menjadi tanggung jawab pengirim.';

  @override
  String get htsNoResults => 'Tidak ada kode tarif yang cocok.';

  @override
  String get htsPrompt => 'Cari kode tarif di atas.';

  @override
  String htsRateGeneral(String rate) {
    return 'Umum $rate';
  }

  @override
  String htsRateOther(String rate) {
    return 'Lainnya $rate';
  }

  @override
  String htsRateSpecial(String rate) {
    return 'Khusus $rate';
  }

  @override
  String get htsSearchButton => 'Cari';

  @override
  String get htsSearchHint => 'mis. kawat tembaga';

  @override
  String get htsSearchLabel => 'Cari kode tarif';

  @override
  String htsUnavailable(int code) {
    return 'Layanan tarif tidak tersedia (kesalahan $code). Silakan coba lagi.';
  }

  @override
  String get insuranceAmountRange =>
      'Nilai pertanggungan harus antara 0,01 dan 5.000 USD.';

  @override
  String get insuranceBuy => 'Beli asuransi';

  @override
  String get insuranceEmpty => 'Belum ada polis.';

  @override
  String get insuranceFromAddress => 'Alamat pengirim';

  @override
  String get insuranceNotEnabled =>
      'Akun EasyPost ini tidak diaktifkan untuk asuransi mandiri. Minta dukungan EasyPost mengaktifkannya, atau tambahkan asuransi saat membeli label.';

  @override
  String get insuranceStatusCancelled => 'Dibatalkan';

  @override
  String get insuranceStatusFailed => 'Gagal';

  @override
  String get insuranceStatusNew => 'Baru';

  @override
  String get insuranceStatusPending => 'Tertunda';

  @override
  String get insuranceStatusPurchased => 'Dibeli';

  @override
  String get insuranceToAddress => 'Alamat penerima';

  @override
  String get manifestBarcodeHeading => 'Pindai saat pengambilan';

  @override
  String get manifestBarcodeTip =>
      'Tunjukkan kode batang ini kepada pengemudi penjemputan agar dapat dipindai.';

  @override
  String get manifestFieldAddress => 'Alamat asal';

  @override
  String get manifestNoTrackingCodes => 'Tidak ada kode pelacakan';

  @override
  String get manifestShipmentPlural => 'kiriman';

  @override
  String get manifestShipmentSingular => 'kiriman';

  @override
  String get manifestStatusCreated => 'Dibuat';

  @override
  String get manifestStatusCreating => 'Sedang dibuat…';

  @override
  String get manifestStatusFailed => 'Gagal';

  @override
  String get manifestTrackingCodesHeading => 'Kode pelacakan';

  @override
  String get manifestsEmpty => 'Belum ada manifes.';

  @override
  String get navClaims => 'Klaim';

  @override
  String get navHistory => 'Riwayat';

  @override
  String get navHts => 'Pencarian HTS';

  @override
  String get navInsurance => 'Asuransi';

  @override
  String get navManifests => 'Manifes';

  @override
  String get navPickups => 'Penjemputan';

  @override
  String get navRefunds => 'Pengembalian dana';

  @override
  String get navReports => 'Laporan';

  @override
  String get navSectionManage => 'Lacak dan kelola';

  @override
  String get navSectionShipping => 'Shipping';

  @override
  String get navSectionTools => 'Alat';

  @override
  String get navTracking => 'Pelacakan';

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
  String get pairAction => 'Pasangkan';

  @override
  String get pairEnterReviewCode => 'Masukkan kode peninjauan saja';

  @override
  String get pairInstructions =>
      'Buka Easy-Post Desktop, pilih «Pasangkan aplikasi seluler», lalu pindai kode QR yang ditampilkan.';

  @override
  String get pairReviewCodeHint => 'Kode peninjauan';

  @override
  String get pairReviewDialogTitle => 'Masukkan kode peninjauan';

  @override
  String get pairTitle => 'Pasangkan dengan desktop';

  @override
  String get pairingLostAction => 'Pasangkan lagi';

  @override
  String get pairingLostBody =>
      'Aksesnya telah dicabut atau tidak lagi cocok dengan desktop. Pasangkan lagi untuk melihat pengiriman Anda.';

  @override
  String get pairingLostTitle => 'Ponsel ini tidak lagi terpasang';

  @override
  String pickupCancelBody(String id) {
    return 'Batalkan penjemputan $id? Tindakan ini tidak dapat dibatalkan.';
  }

  @override
  String get pickupCancelConfirm => 'Batalkan penjemputan';

  @override
  String get pickupCancelDone => 'Penjemputan dibatalkan.';

  @override
  String get pickupCancelTitle => 'Batalkan penjemputan?';

  @override
  String get pickupKeep => 'Pertahankan';

  @override
  String get pickupStatusCanceled => 'Dibatalkan';

  @override
  String get pickupStatusScheduled => 'Terjadwal';

  @override
  String get pickupsEmpty => 'Belum ada penjemputan terjadwal.';

  @override
  String get refundStatusRefunded => 'Dikembalikan';

  @override
  String get refundStatusRejected => 'Ditolak';

  @override
  String get refundStatusSubmitted => 'Dikirim';

  @override
  String get refundsEmpty => 'Belum ada pengembalian dana yang diminta.';

  @override
  String get reportsByCarrier => 'Per kurir';

  @override
  String reportsCarrierShipments(int count) {
    return 'Pengiriman: $count';
  }

  @override
  String get reportsEmpty => 'Belum ada pengiriman terbeli untuk dilaporkan.';

  @override
  String get reportsRefundsPending => 'Pengembalian dana tertunda';

  @override
  String get reportsShipments => 'Pengiriman';

  @override
  String get reportsTotalSpend => 'Total pengeluaran';

  @override
  String get searchHint => 'Cari';

  @override
  String get searchNoResults =>
      'Tidak ada hasil yang cocok dengan pencarian Anda.';

  @override
  String get sortByCarrier => 'Urutkan menurut kurir';

  @override
  String get sortByCode => 'Urutkan menurut nomor resi';

  @override
  String get sortByStatus => 'Urutkan menurut status';

  @override
  String get sortByUpdated => 'Urutkan menurut pembaruan terbaru';

  @override
  String get sortTooltip => 'Urutkan';

  @override
  String get statusAvailableForPickup => 'Siap diambil';

  @override
  String get statusCancelled => 'Dibatalkan';

  @override
  String get statusDelivered => 'Terkirim';

  @override
  String get statusError => 'Kesalahan';

  @override
  String get statusFailure => 'Gagal';

  @override
  String get statusInTransit => 'Dalam pengiriman';

  @override
  String get statusOutForDelivery => 'Sedang diantar';

  @override
  String get statusPreTransit => 'Sebelum pengiriman';

  @override
  String get statusReturnToSender => 'Dikembalikan ke pengirim';

  @override
  String get statusUnknown => 'Tidak diketahui';

  @override
  String get trackersEmpty => 'Belum ada pengiriman yang dilacak.';

  @override
  String get trackersNoMatch => 'Tidak ada yang cocok dengan filter saat ini.';

  @override
  String trackersShowing(int shown, int total) {
    return 'Menampilkan $shown dari $total';
  }

  @override
  String get unpairRevokeQueued =>
      'Pasangan diputus. Server tidak dapat dijangkau, jadi akses ponsel ini akan dicabut begitu kembali online.';

  @override
  String get validationDescribeIssue => 'Jelaskan masalahnya';

  @override
  String get validationEnterAmount => 'Masukkan jumlah';

  @override
  String get validationEnterEmail => 'Masukkan email';

  @override
  String get validationRequired => 'Wajib diisi';
}
