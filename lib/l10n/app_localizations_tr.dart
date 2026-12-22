// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get actionCancel => 'İptal';

  @override
  String get appTitle => 'Easy-Post Mobile Companion';

  @override
  String get carrierUnknown => 'Bilinmeyen kargo şirketi';

  @override
  String get carrierUnknownShort => 'Bilinmiyor';

  @override
  String get claimAttachmentNote =>
      'Hasar ve hırsızlık talepleri için fotoğraf veya fatura gibi bir belge gerekir. Bunları belge eklenebilen masaüstü uygulamasından oluşturun.';

  @override
  String get claimAttachmentSnack =>
      'Hasar ve hırsızlık talepleri için yalnızca masaüstü uygulamasında eklenebilen bir belge gerekir. Kayıp talebi burada oluşturulabilir.';

  @override
  String get claimStatusApproved => 'Onaylandı';

  @override
  String get claimStatusApprovedPartial => 'Kısmen onaylandı';

  @override
  String get claimStatusCancelled => 'İptal edildi';

  @override
  String get claimStatusInReview => 'İnceleniyor';

  @override
  String get claimStatusNeedsAction => 'İşlem gerekli';

  @override
  String get claimStatusRejected => 'Reddedildi';

  @override
  String get claimStatusSubmitted => 'Gönderildi';

  @override
  String get claimSubmit => 'Talebi gönder';

  @override
  String get claimTypeDamage => 'Hasar';

  @override
  String get claimTypeLoss => 'Kayıp';

  @override
  String get claimTypeTheft => 'Hırsızlık';

  @override
  String get claimsEmpty => 'Henüz talep yok.';

  @override
  String get claimsFile => 'Talep oluştur';

  @override
  String createdLabel(String date) {
    return '$date oluşturuldu';
  }

  @override
  String get detailClaim => 'Talep';

  @override
  String detailEstimatedDelivery(String date) {
    return 'Tahmini teslimat $date';
  }

  @override
  String get detailHistoryHeading => 'Geçmiş';

  @override
  String get detailInsurancePolicy => 'Sigorta poliçesi';

  @override
  String get detailManifest => 'Manifesto';

  @override
  String get detailMapUnavailable => 'Bu konumlar için harita kullanılamıyor.';

  @override
  String get detailNoScanHistory => 'Henüz okutma kaydı yok.';

  @override
  String get detailNothingFurther => 'Başka ayrıntı yok.';

  @override
  String get detailPickup => 'Alım';

  @override
  String get detailRefund => 'İade talebi';

  @override
  String get detailShipment => 'Gönderi';

  @override
  String detailViewOn(String name) {
    return '$name sitesinde görüntüle';
  }

  @override
  String get detailSignature => 'İmza';

  @override
  String get detailDeliveryPhoto => 'Teslimat fotoğrafı';

  @override
  String get detailEvidenceGone => 'Bu görsel artık kullanılamıyor.';

  @override
  String detailSignedBy(String name) {
    return 'İmzalayan: $name';
  }

  @override
  String get drawerUnpair => 'Bu cihazın eşleşmesini kaldır';

  @override
  String get errorForbidden => 'Bu işleme uygulamadan izin verilmiyor.';

  @override
  String get errorNotPaired =>
      'Bu cihaz artık eşleşmiş değil. Masaüstünden yeniden eşleştirin.';

  @override
  String get errorNotPairedShort => 'Bu cihaz artık eşleşmiş değil.';

  @override
  String get errorPairingCodeInvalid =>
      'Bu eşleştirme kodu geçersiz veya süresi dolmuş. Masaüstünde yenisini oluşturun.';

  @override
  String errorRequestFailed(int code) {
    return 'İstek başarısız oldu (hata $code).';
  }

  @override
  String get errorReviewCodeRejected => 'Bu inceleme kodu kabul edilmedi.';

  @override
  String get errorUnexpectedPairingResponse =>
      'Eşleştirme hizmetinden beklenmeyen yanıt.';

  @override
  String etaLabel(String date) {
    return 'Tahmini $date';
  }

  @override
  String get fieldAmount => 'Tutar';

  @override
  String get fieldAmountUsd => 'Tutar (USD)';

  @override
  String get fieldCarrier => 'Taşıyıcı';

  @override
  String get fieldCarrierHint => 'Kargo şirketi (ör. USPS)';

  @override
  String get fieldCity => 'Şehir';

  @override
  String get fieldContactEmail => 'İletişim e-postası';

  @override
  String get fieldCost => 'Maliyet';

  @override
  String get fieldCountryIso => 'Ülke (ISO, ör. US)';

  @override
  String get fieldCreated => 'Oluşturuldu';

  @override
  String get fieldDescription => 'Açıklama';

  @override
  String get fieldInsuredAmount => 'Sigorta tutarı (USD)';

  @override
  String get fieldLastUpdated => 'Son güncelleme';

  @override
  String get fieldName => 'Ad';

  @override
  String get fieldPickupWindow => 'Alım zaman aralığı';

  @override
  String get fieldPostcode => 'Posta kodu';

  @override
  String get fieldProvider => 'Sağlayıcı';

  @override
  String get fieldReference => 'Referans';

  @override
  String get fieldRefundStatus => 'İade';

  @override
  String get fieldService => 'Hizmet';

  @override
  String get fieldStateRegion => 'Eyalet / bölge';

  @override
  String get fieldStatus => 'Durum';

  @override
  String get fieldStreet => 'Sokak';

  @override
  String get fieldTrackingCode => 'Takip numarası';

  @override
  String get fieldType => 'Tür';

  @override
  String get filterCarrierHeading => 'Kargo şirketi';

  @override
  String get filterHideDelivered => 'Teslim edilenleri gizle';

  @override
  String get filterReset => 'Filtreleri sıfırla';

  @override
  String get filterStatusHeading => 'Durum';

  @override
  String get filterTooltip => 'Filtrele';

  @override
  String get historyEmpty => 'Henüz gönderi yok.';

  @override
  String htsCopied(String code) {
    return '$code kopyalandı';
  }

  @override
  String get htsCopyTooltip => 'Kodu kopyala';

  @override
  String get htsDisclaimer =>
      'U.S. International Trade Commission kaynaklı referans arama. Doğru sınıflandırma göndericinin sorumluluğundadır.';

  @override
  String get htsNoResults => 'Eşleşen gümrük tarife kodu yok.';

  @override
  String get htsPrompt => 'Yukarıdan bir gümrük tarife kodu arayın.';

  @override
  String htsRateGeneral(String rate) {
    return 'Genel $rate';
  }

  @override
  String htsRateOther(String rate) {
    return 'Diğer $rate';
  }

  @override
  String htsRateSpecial(String rate) {
    return 'Özel $rate';
  }

  @override
  String get htsSearchButton => 'Ara';

  @override
  String get htsSearchHint => 'ör. bakır tel';

  @override
  String get htsSearchLabel => 'Gümrük tarife kodu ara';

  @override
  String htsUnavailable(int code) {
    return 'Tarife hizmeti kullanılamıyor (hata $code). Lütfen tekrar deneyin.';
  }

  @override
  String get insuranceAmountRange =>
      'Sigorta tutarı 0,01 ile 5.000 USD arasında olmalıdır.';

  @override
  String get insuranceBuy => 'Sigorta satın al';

  @override
  String get insuranceEmpty => 'Henüz poliçe yok.';

  @override
  String get insuranceFromAddress => 'Gönderici adresi';

  @override
  String get insuranceNotEnabled =>
      'Bu EasyPost hesabı bağımsız sigorta için etkin değil. EasyPost desteğinden etkinleştirmesini isteyin veya etiketi satın alırken sigorta ekleyin.';

  @override
  String get insuranceStatusCancelled => 'İptal edildi';

  @override
  String get insuranceStatusFailed => 'Başarısız';

  @override
  String get insuranceStatusNew => 'Yeni';

  @override
  String get insuranceStatusPending => 'Beklemede';

  @override
  String get insuranceStatusPurchased => 'Satın alındı';

  @override
  String get insuranceToAddress => 'Alıcı adresi';

  @override
  String get manifestBarcodeHeading => 'Teslim alımda tarat';

  @override
  String get manifestBarcodeTip =>
      'Taratabilmesi için bu barkodu teslim alan sürücüye gösterin.';

  @override
  String get manifestFieldAddress => 'Çıkış adresi';

  @override
  String get manifestNoTrackingCodes => 'Takip kodu yok';

  @override
  String get manifestShipmentPlural => 'gönderi';

  @override
  String get manifestShipmentSingular => 'gönderi';

  @override
  String get manifestStatusCreated => 'Oluşturuldu';

  @override
  String get manifestStatusCreating => 'Oluşturuluyor…';

  @override
  String get manifestStatusFailed => 'Başarısız';

  @override
  String get manifestTrackingCodesHeading => 'Takip kodları';

  @override
  String get manifestsEmpty => 'Henüz manifesto yok.';

  @override
  String get navClaims => 'Hasar/kayıp talepleri';

  @override
  String get navHistory => 'Geçmiş';

  @override
  String get navHts => 'HTS arama';

  @override
  String get navInsurance => 'Sigorta';

  @override
  String get navManifests => 'Manifestolar';

  @override
  String get navPickups => 'Kargo alımları';

  @override
  String get navRefunds => 'İadeler';

  @override
  String get navReports => 'Raporlar';

  @override
  String get navSectionManage => 'Takip ve yönetim';

  @override
  String get navSectionShipping => 'Shipping';

  @override
  String get navSectionTools => 'Araçlar';

  @override
  String get navTracking => 'Takip';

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
  String get pairAction => 'Eşleştir';

  @override
  String get pairEnterReviewCode => 'Bunun yerine inceleme kodu gir';

  @override
  String get pairInstructions =>
      'Easy-Post Desktop’ı açın, “Mobil uygulamayı eşleştir” seçeneğini seçin ve orada görünen QR kodunu okutun.';

  @override
  String get pairReviewCodeHint => 'İnceleme kodu';

  @override
  String get pairReviewDialogTitle => 'İnceleme kodunu girin';

  @override
  String get pairTitle => 'Masaüstüyle eşleştir';

  @override
  String get pairingLostAction => 'Yeniden eşleştir';

  @override
  String get pairingLostBody =>
      'Erişimi iptal edildi ya da artık masaüstüyle eşleşmiyor. Gönderilerinizi görmek için yeniden eşleştirin.';

  @override
  String get pairingLostTitle => 'Bu telefon artık eşleşmiş değil';

  @override
  String pickupCancelBody(String id) {
    return '$id kargo alımı iptal edilsin mi? Bu işlem geri alınamaz.';
  }

  @override
  String get pickupCancelConfirm => 'Kargo alımını iptal et';

  @override
  String get pickupCancelDone => 'Kargo alımı iptal edildi.';

  @override
  String get pickupCancelTitle => 'Kargo alımı iptal edilsin mi?';

  @override
  String get pickupKeep => 'Vazgeç';

  @override
  String get pickupStatusCanceled => 'İptal edildi';

  @override
  String get pickupStatusScheduled => 'Planlandı';

  @override
  String get pickupsEmpty => 'Henüz planlanmış kargo alımı yok.';

  @override
  String get refundStatusRefunded => 'İade edildi';

  @override
  String get refundStatusRejected => 'Reddedildi';

  @override
  String get refundStatusSubmitted => 'Gönderildi';

  @override
  String get refundsEmpty => 'Henüz iade talep edilmedi.';

  @override
  String get reportsByCarrier => 'Kargo şirketine göre';

  @override
  String reportsCarrierShipments(int count) {
    return 'Gönderi: $count';
  }

  @override
  String get reportsEmpty => 'Raporlanacak satın alınmış gönderi yok.';

  @override
  String get reportsRefundsPending => 'Bekleyen iadeler';

  @override
  String get reportsShipments => 'Gönderiler';

  @override
  String get reportsTotalSpend => 'Toplam harcama';

  @override
  String get searchHint => 'Ara';

  @override
  String get searchNoResults => 'Aramanızla eşleşen sonuç yok.';

  @override
  String get sortByCarrier => 'Kargo şirketine göre sırala';

  @override
  String get sortByCode => 'Takip numarasına göre sırala';

  @override
  String get sortByStatus => 'Duruma göre sırala';

  @override
  String get sortByUpdated => 'Son güncellemeye göre sırala';

  @override
  String get sortTooltip => 'Sırala';

  @override
  String get statusAvailableForPickup => 'Teslim alınabilir';

  @override
  String get statusCancelled => 'İptal edildi';

  @override
  String get statusDelivered => 'Teslim edildi';

  @override
  String get statusError => 'Hata';

  @override
  String get statusFailure => 'Başarısız';

  @override
  String get statusInTransit => 'Yolda';

  @override
  String get statusOutForDelivery => 'Dağıtımda';

  @override
  String get statusPreTransit => 'Taşımadan önce';

  @override
  String get statusReturnToSender => 'Göndericiye iade';

  @override
  String get statusUnknown => 'Bilinmiyor';

  @override
  String get trackersEmpty => 'Henüz takip edilen gönderi yok.';

  @override
  String get trackersNoMatch => 'Geçerli filtrelerle eşleşen bir şey yok.';

  @override
  String trackersShowing(int shown, int total) {
    return '$total gönderiden $shown tanesi gösteriliyor';
  }

  @override
  String get unpairRevokeQueued =>
      'Eşleşme kaldırıldı. Sunucuya ulaşılamadı; bu telefonun erişimi yeniden çevrimiçi olduğunda iptal edilecek.';

  @override
  String get validationDescribeIssue => 'Sorunu açıklayın';

  @override
  String get validationEnterAmount => 'Bir tutar girin';

  @override
  String get validationEnterEmail => 'Bir e-posta girin';

  @override
  String get validationRequired => 'Zorunlu';
}
