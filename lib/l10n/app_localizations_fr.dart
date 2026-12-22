// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get actionCancel => 'Annuler';

  @override
  String get appTitle => 'Easy-Post Mobile Companion';

  @override
  String get carrierUnknown => 'Transporteur inconnu';

  @override
  String get carrierUnknownShort => 'Inconnu';

  @override
  String get claimAttachmentNote =>
      'Les réclamations pour dommage et vol exigent une photo ou une facture justificative. Déposez-les depuis l’application de bureau, où des documents peuvent être joints.';

  @override
  String get claimAttachmentSnack =>
      'Les réclamations pour dommage et vol exigent un justificatif, qui ne peut être joint que depuis l’application de bureau. Une réclamation pour perte peut être déposée ici.';

  @override
  String get claimStatusApproved => 'Approuvée';

  @override
  String get claimStatusApprovedPartial => 'Approuvée partiellement';

  @override
  String get claimStatusCancelled => 'Annulée';

  @override
  String get claimStatusInReview => 'En cours d’examen';

  @override
  String get claimStatusNeedsAction => 'Action requise';

  @override
  String get claimStatusRejected => 'Refusée';

  @override
  String get claimStatusSubmitted => 'Envoyée';

  @override
  String get claimSubmit => 'Déposer la réclamation';

  @override
  String get claimTypeDamage => 'Dommage';

  @override
  String get claimTypeLoss => 'Perte';

  @override
  String get claimTypeTheft => 'Vol';

  @override
  String get claimsEmpty => 'Aucune réclamation pour le moment.';

  @override
  String get claimsFile => 'Déposer une réclamation';

  @override
  String createdLabel(String date) {
    return 'Créé le $date';
  }

  @override
  String get detailClaim => 'Réclamation';

  @override
  String detailEstimatedDelivery(String date) {
    return 'Livraison estimée le $date';
  }

  @override
  String get detailHistoryHeading => 'Historique';

  @override
  String get detailInsurancePolicy => 'Police d\'assurance';

  @override
  String get detailManifest => 'Manifeste';

  @override
  String get detailMapUnavailable => 'Carte indisponible pour ces lieux.';

  @override
  String get detailNoScanHistory => 'Aucun scan pour le moment.';

  @override
  String get detailNothingFurther => 'Aucun détail supplémentaire.';

  @override
  String get detailPickup => 'Enlèvement';

  @override
  String get detailRefund => 'Demande de remboursement';

  @override
  String get detailShipment => 'Envoi';

  @override
  String detailViewOn(String name) {
    return 'Voir sur $name';
  }

  @override
  String get detailSignature => 'Signature';

  @override
  String get detailDeliveryPhoto => 'Photo de livraison';

  @override
  String get detailEvidenceGone => 'Cette image n\'est plus disponible.';

  @override
  String detailSignedBy(String name) {
    return 'Signé par $name';
  }

  @override
  String get drawerUnpair => 'Dissocier cet appareil';

  @override
  String get errorForbidden =>
      'Cette action n’est pas autorisée depuis l’application.';

  @override
  String get errorNotPaired =>
      'Cet appareil n’est plus jumelé. Jumelez-le à nouveau depuis le bureau.';

  @override
  String get errorNotPairedShort => 'Cet appareil n’est plus jumelé.';

  @override
  String get errorPairingCodeInvalid =>
      'Ce code de jumelage est invalide ou expiré. Générez-en un nouveau sur le bureau.';

  @override
  String errorRequestFailed(int code) {
    return 'Échec de la requête (erreur $code).';
  }

  @override
  String get errorReviewCodeRejected => 'Ce code de test n’a pas été accepté.';

  @override
  String get errorUnexpectedPairingResponse =>
      'Réponse inattendue du service de jumelage.';

  @override
  String etaLabel(String date) {
    return 'Prévu $date';
  }

  @override
  String get fieldAmount => 'Montant';

  @override
  String get fieldAmountUsd => 'Montant (USD)';

  @override
  String get fieldCarrier => 'Transporteur';

  @override
  String get fieldCarrierHint => 'Transporteur (ex. USPS)';

  @override
  String get fieldCity => 'Ville';

  @override
  String get fieldContactEmail => 'E-mail de contact';

  @override
  String get fieldCost => 'Coût';

  @override
  String get fieldCountryIso => 'Pays (ISO, ex. US)';

  @override
  String get fieldCreated => 'Créé le';

  @override
  String get fieldDescription => 'Description';

  @override
  String get fieldInsuredAmount => 'Valeur assurée (USD)';

  @override
  String get fieldLastUpdated => 'Dernière mise à jour';

  @override
  String get fieldName => 'Nom';

  @override
  String get fieldPickupWindow => 'Créneau d\'enlèvement';

  @override
  String get fieldPostcode => 'Code postal';

  @override
  String get fieldProvider => 'Fournisseur';

  @override
  String get fieldReference => 'Référence';

  @override
  String get fieldRefundStatus => 'Remboursement';

  @override
  String get fieldService => 'Service';

  @override
  String get fieldStateRegion => 'État / région';

  @override
  String get fieldStatus => 'Statut';

  @override
  String get fieldStreet => 'Rue';

  @override
  String get fieldTrackingCode => 'Numéro de suivi';

  @override
  String get fieldType => 'Type';

  @override
  String get filterCarrierHeading => 'Transporteur';

  @override
  String get filterHideDelivered => 'Masquer les colis livrés';

  @override
  String get filterReset => 'Réinitialiser les filtres';

  @override
  String get filterStatusHeading => 'Statut';

  @override
  String get filterTooltip => 'Filtrer';

  @override
  String get historyEmpty => 'Aucune expédition pour le moment.';

  @override
  String htsCopied(String code) {
    return '$code copié';
  }

  @override
  String get htsCopyTooltip => 'Copier le code';

  @override
  String get htsDisclaimer =>
      'Recherche de référence auprès de la U.S. International Trade Commission. La classification correcte reste la responsabilité de l’expéditeur.';

  @override
  String get htsNoResults => 'Aucun code tarifaire correspondant.';

  @override
  String get htsPrompt => 'Recherchez un code tarifaire ci-dessus.';

  @override
  String htsRateGeneral(String rate) {
    return 'Général $rate';
  }

  @override
  String htsRateOther(String rate) {
    return 'Autre $rate';
  }

  @override
  String htsRateSpecial(String rate) {
    return 'Spécial $rate';
  }

  @override
  String get htsSearchButton => 'Rechercher';

  @override
  String get htsSearchHint => 'ex. fil de cuivre';

  @override
  String get htsSearchLabel => 'Rechercher des codes tarifaires';

  @override
  String htsUnavailable(int code) {
    return 'Le service tarifaire est indisponible (erreur $code). Veuillez réessayer.';
  }

  @override
  String get insuranceAmountRange =>
      'La valeur assurée doit être comprise entre 0,01 et 5 000 USD.';

  @override
  String get insuranceBuy => 'Souscrire une assurance';

  @override
  String get insuranceEmpty => 'Aucune assurance pour le moment.';

  @override
  String get insuranceFromAddress => 'Adresse d’expédition';

  @override
  String get insuranceNotEnabled =>
      'Ce compte EasyPost n’est pas autorisé à souscrire une assurance autonome. Demandez à l’assistance EasyPost de l’activer, ou ajoutez plutôt l’assurance lors de l’achat de l’étiquette.';

  @override
  String get insuranceStatusCancelled => 'Annulée';

  @override
  String get insuranceStatusFailed => 'Échec';

  @override
  String get insuranceStatusNew => 'Nouvelle';

  @override
  String get insuranceStatusPending => 'En attente';

  @override
  String get insuranceStatusPurchased => 'Souscrite';

  @override
  String get insuranceToAddress => 'Adresse de livraison';

  @override
  String get manifestBarcodeHeading => 'Scanner à la collecte';

  @override
  String get manifestBarcodeTip =>
      'Montrez ce code-barres au chauffeur de collecte pour qu\'il le scanne.';

  @override
  String get manifestFieldAddress => 'Adresse d\'origine';

  @override
  String get manifestNoTrackingCodes => 'Aucun code de suivi';

  @override
  String get manifestShipmentPlural => 'envois';

  @override
  String get manifestShipmentSingular => 'envoi';

  @override
  String get manifestStatusCreated => 'Créé';

  @override
  String get manifestStatusCreating => 'En cours…';

  @override
  String get manifestStatusFailed => 'Échoué';

  @override
  String get manifestTrackingCodesHeading => 'Codes de suivi';

  @override
  String get manifestsEmpty => 'Aucun manifeste pour le moment.';

  @override
  String get navClaims => 'Réclamations';

  @override
  String get navHistory => 'Historique';

  @override
  String get navHts => 'Recherche HTS';

  @override
  String get navInsurance => 'Assurance';

  @override
  String get navManifests => 'Manifestes';

  @override
  String get navPickups => 'Enlèvements';

  @override
  String get navRefunds => 'Remboursements';

  @override
  String get navReports => 'Rapports';

  @override
  String get navSectionManage => 'Suivi et gestion';

  @override
  String get navSectionShipping => 'Shipping';

  @override
  String get navSectionTools => 'Outils';

  @override
  String get navTracking => 'Suivi';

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
  String get navDashboard => 'Tableau de bord';

  @override
  String get navBatch => 'Lot';

  @override
  String get addressBookEmpty =>
      'Aucune adresse enregistrée. Ajoutez-en une pour la réutiliser à la création d’envoi.';

  @override
  String get addressBookAdd => 'Ajouter une adresse';

  @override
  String get addressBookLabel => 'Libellé (facultatif)';

  @override
  String get addressBookSave => 'Modifier l’adresse';

  @override
  String get addressBookDelete => 'Supprimer';

  @override
  String get addressBookVerify => 'Vérifier et enregistrer';

  @override
  String get addressBookVerifyFailed =>
      'Cette adresse n’a pas pu être vérifiée';

  @override
  String get addressBookSaveAnyway => 'Enregistrer quand même';

  @override
  String get addressBookVerified => 'Vérifiée';

  @override
  String get addressBookPickFrom =>
      'Utiliser une adresse d’expédition enregistrée';

  @override
  String get addressBookPickTo =>
      'Utiliser une adresse de destination enregistrée';

  @override
  String get addressBookUnsaved => 'Saisir une adresse';

  @override
  String get customsHeading => 'Douane';

  @override
  String get customsDescription => 'Contenu';

  @override
  String get customsQuantity => 'Quantité';

  @override
  String get customsValue => 'Valeur';

  @override
  String get customsSigner => 'Signataire douanier';

  @override
  String get customsNeedSigner =>
      'Les envois internationaux exigent un signataire douanier.';

  @override
  String get customsNeedItem => 'Ajoutez au moins un article de douane.';

  @override
  String get customsInternational =>
      'La destination est dans un autre pays : une déclaration en douane est obligatoire.';

  @override
  String get fieldHsTariff => 'Tarif SH (facultatif)';

  @override
  String get fieldOriginCountry => 'Pays d’origine';

  @override
  String get unlockTitle => 'Déverrouillage production';

  @override
  String get unlockBody =>
      'Un achat unique Google Play déverrouille le vrai affranchissement. Le mode test reste gratuit.';

  @override
  String get unlockBuy => 'Déverrouiller';

  @override
  String get unlockRestore => 'Restaurer l’achat';

  @override
  String get unlockOwned => 'Production déverrouillée';

  @override
  String get unlockOwnedHint =>
      'Cette tablette peut acheter de vraies étiquettes avec une clé d’API de production.';

  @override
  String get unlockNeed =>
      'Déverrouillez la production sur cette tablette avant de passer en mode production.';

  @override
  String get unlockFailed =>
      'L’achat n’a pas abouti. Réessayez, ou restaurez un achat existant.';

  @override
  String get dashboardEmpty =>
      'Aucun envoi. Créez-en un pour voir les tarifs et acheter une étiquette.';

  @override
  String get dashboardShipments => 'Envois';

  @override
  String get dashboardOpenTrackers => 'En transit';

  @override
  String get dashboardProblems => 'À traiter';

  @override
  String get dashboardRecent => 'Étiquettes récentes';

  @override
  String get dashboardPendingRefunds => 'Remboursements en attente';

  @override
  String get dashboardSpend => 'Dépenses';

  @override
  String get batchEmpty => 'Aucun lot.';

  @override
  String get batchCreate => 'Créer un lot';

  @override
  String get batchFrom => 'Adresse d’origine';

  @override
  String get batchAddRow => 'Ajouter un destinataire';

  @override
  String get batchBuy => 'Acheter le lot';

  @override
  String get batchCreated => 'Lot créé.';

  @override
  String get batchExisting => 'Lots existants';

  @override
  String get pairAction => 'Jumeler';

  @override
  String get pairEnterReviewCode => 'Saisir un code de test à la place';

  @override
  String get pairInstructions =>
      'Ouvrez Easy-Post Desktop, choisissez « Jumeler l’application mobile », puis scannez le QR code affiché.';

  @override
  String get pairReviewCodeHint => 'Code de test';

  @override
  String get pairReviewDialogTitle => 'Saisir un code de test';

  @override
  String get pairTitle => 'Jumeler avec le bureau';

  @override
  String get pairingLostAction => 'Jumeler à nouveau';

  @override
  String get pairingLostBody =>
      'Son accès a été révoqué ou ne correspond plus au bureau. Jumelez-le à nouveau pour voir vos envois.';

  @override
  String get pairingLostTitle => 'Ce téléphone n’est plus jumelé';

  @override
  String pickupCancelBody(String id) {
    return 'Annuler l’enlèvement $id ? Cette action est irréversible.';
  }

  @override
  String get pickupCancelConfirm => 'Annuler l’enlèvement';

  @override
  String get pickupCancelDone => 'Enlèvement annulé.';

  @override
  String get pickupCancelTitle => 'Annuler l’enlèvement ?';

  @override
  String get pickupKeep => 'Conserver';

  @override
  String get pickupStatusCanceled => 'Annulé';

  @override
  String get pickupStatusScheduled => 'Programmé';

  @override
  String get pickupsEmpty => 'Aucun enlèvement programmé.';

  @override
  String get refundStatusRefunded => 'Remboursée';

  @override
  String get refundStatusRejected => 'Refusée';

  @override
  String get refundStatusSubmitted => 'Envoyée';

  @override
  String get refundsEmpty => 'Aucun remboursement n\'a encore été demandé.';

  @override
  String get reportsByCarrier => 'Par transporteur';

  @override
  String reportsCarrierShipments(int count) {
    return 'Expéditions : $count';
  }

  @override
  String get reportsEmpty => 'Aucune expédition achetée à présenter.';

  @override
  String get reportsRefundsPending => 'Remboursements en attente';

  @override
  String get reportsShipments => 'Expéditions';

  @override
  String get reportsTotalSpend => 'Dépenses totales';

  @override
  String get searchHint => 'Rechercher';

  @override
  String get searchNoResults =>
      'Aucun résultat ne correspond à votre recherche.';

  @override
  String get sortByCarrier => 'Trier par transporteur';

  @override
  String get sortByCode => 'Trier par numéro de suivi';

  @override
  String get sortByStatus => 'Trier par statut';

  @override
  String get sortByUpdated => 'Trier par mise à jour récente';

  @override
  String get sortTooltip => 'Trier';

  @override
  String get statusAvailableForPickup => 'Disponible en point relais';

  @override
  String get statusCancelled => 'Annulé';

  @override
  String get statusDelivered => 'Livré';

  @override
  String get statusError => 'Erreur';

  @override
  String get statusFailure => 'Échec';

  @override
  String get statusInTransit => 'En transit';

  @override
  String get statusOutForDelivery => 'En cours de livraison';

  @override
  String get statusPreTransit => 'Avant expédition';

  @override
  String get statusReturnToSender => 'Retour à l’expéditeur';

  @override
  String get statusUnknown => 'Inconnu';

  @override
  String get trackersEmpty => 'Aucune expédition n’est encore suivie.';

  @override
  String get trackersNoMatch => 'Rien ne correspond aux filtres actuels.';

  @override
  String trackersShowing(int shown, int total) {
    return '$shown sur $total affichés';
  }

  @override
  String get unpairRevokeQueued =>
      'Appareil dissocié. Le serveur est injoignable : l’accès de ce téléphone sera révoqué dès qu’il sera de nouveau en ligne.';

  @override
  String get validationDescribeIssue => 'Décrivez le problème';

  @override
  String get validationEnterAmount => 'Saisissez un montant';

  @override
  String get validationEnterEmail => 'Saisissez une adresse e-mail';

  @override
  String get validationRequired => 'Obligatoire';
}
