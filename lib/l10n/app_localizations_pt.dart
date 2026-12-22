// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get appTitle => 'Easy-Post Mobile Companion';

  @override
  String get carrierUnknown => 'Transportadora desconhecida';

  @override
  String get carrierUnknownShort => 'Desconhecida';

  @override
  String get claimAttachmentNote =>
      'Reclamações de dano e roubo exigem uma foto ou nota fiscal como comprovante. Registre-as no aplicativo de desktop, onde é possível anexar documentos.';

  @override
  String get claimAttachmentSnack =>
      'Reclamações de dano e roubo exigem um comprovante, que só pode ser anexado no aplicativo de desktop. Uma reclamação de perda pode ser registrada aqui.';

  @override
  String get claimStatusApproved => 'Aprovada';

  @override
  String get claimStatusApprovedPartial => 'Aprovada parcialmente';

  @override
  String get claimStatusCancelled => 'Cancelada';

  @override
  String get claimStatusInReview => 'Em análise';

  @override
  String get claimStatusNeedsAction => 'Ação necessária';

  @override
  String get claimStatusRejected => 'Recusada';

  @override
  String get claimStatusSubmitted => 'Enviada';

  @override
  String get claimSubmit => 'Registrar reclamação';

  @override
  String get claimTypeDamage => 'Dano';

  @override
  String get claimTypeLoss => 'Perda';

  @override
  String get claimTypeTheft => 'Roubo';

  @override
  String get claimsEmpty => 'Ainda não há reclamações.';

  @override
  String get claimsFile => 'Abrir uma reclamação';

  @override
  String createdLabel(String date) {
    return 'Criado $date';
  }

  @override
  String get detailClaim => 'Reclamação';

  @override
  String detailEstimatedDelivery(String date) {
    return 'Entrega estimada $date';
  }

  @override
  String get detailHistoryHeading => 'Histórico';

  @override
  String get detailInsurancePolicy => 'Apólice de seguro';

  @override
  String get detailManifest => 'Manifesto';

  @override
  String get detailMapUnavailable => 'Mapa indisponível para estes locais.';

  @override
  String get detailNoScanHistory => 'Ainda sem registros de leitura.';

  @override
  String get detailNothingFurther => 'Sem mais detalhes.';

  @override
  String get detailPickup => 'Recolha';

  @override
  String get detailRefund => 'Pedido de reembolso';

  @override
  String get detailShipment => 'Envio';

  @override
  String detailViewOn(String name) {
    return 'Ver em $name';
  }

  @override
  String get detailSignature => 'Assinatura';

  @override
  String get detailDeliveryPhoto => 'Foto da entrega';

  @override
  String get detailEvidenceGone => 'Esta imagem já não está disponível.';

  @override
  String detailSignedBy(String name) {
    return 'Assinado por $name';
  }

  @override
  String get drawerUnpair => 'Desparear este dispositivo';

  @override
  String get errorForbidden => 'Essa ação não é permitida pelo aplicativo.';

  @override
  String get errorNotPaired =>
      'Este dispositivo não está mais pareado. Pareie-o novamente pelo desktop.';

  @override
  String get errorNotPairedShort => 'Este dispositivo não está mais pareado.';

  @override
  String get errorPairingCodeInvalid =>
      'Esse código de pareamento é inválido ou expirou. Gere um novo no desktop.';

  @override
  String errorRequestFailed(int code) {
    return 'A solicitação falhou (erro $code).';
  }

  @override
  String get errorReviewCodeRejected =>
      'Esse código de revisão não foi aceito.';

  @override
  String get errorUnexpectedPairingResponse =>
      'Resposta inesperada do serviço de pareamento.';

  @override
  String etaLabel(String date) {
    return 'Prev. $date';
  }

  @override
  String get fieldAmount => 'Valor';

  @override
  String get fieldAmountUsd => 'Valor (USD)';

  @override
  String get fieldCarrier => 'Transportadora';

  @override
  String get fieldCarrierHint => 'Transportadora (ex.: USPS)';

  @override
  String get fieldCity => 'Cidade';

  @override
  String get fieldContactEmail => 'E-mail de contato';

  @override
  String get fieldCost => 'Custo';

  @override
  String get fieldCountryIso => 'País (ISO, ex.: US)';

  @override
  String get fieldCreated => 'Criado';

  @override
  String get fieldDescription => 'Descrição';

  @override
  String get fieldInsuredAmount => 'Valor segurado (USD)';

  @override
  String get fieldLastUpdated => 'Última atualização';

  @override
  String get fieldName => 'Nome';

  @override
  String get fieldPickupWindow => 'Janela de recolha';

  @override
  String get fieldPostcode => 'CEP';

  @override
  String get fieldProvider => 'Fornecedor';

  @override
  String get fieldReference => 'Referência';

  @override
  String get fieldRefundStatus => 'Reembolso';

  @override
  String get fieldService => 'Serviço';

  @override
  String get fieldStateRegion => 'Estado / região';

  @override
  String get fieldStatus => 'Estado';

  @override
  String get fieldStreet => 'Rua';

  @override
  String get fieldTrackingCode => 'Código de rastreamento';

  @override
  String get fieldType => 'Tipo';

  @override
  String get filterCarrierHeading => 'Transportadora';

  @override
  String get filterHideDelivered => 'Ocultar entregues';

  @override
  String get filterReset => 'Redefinir filtros';

  @override
  String get filterStatusHeading => 'Status';

  @override
  String get filterTooltip => 'Filtrar';

  @override
  String get historyEmpty => 'Ainda não há envios.';

  @override
  String htsCopied(String code) {
    return '$code copiado';
  }

  @override
  String get htsCopyTooltip => 'Copiar código';

  @override
  String get htsDisclaimer =>
      'Consulta de referência da U.S. International Trade Commission. A classificação correta continua sendo responsabilidade do expedidor.';

  @override
  String get htsNoResults => 'Nenhum código tarifário correspondente.';

  @override
  String get htsPrompt => 'Pesquise um código tarifário acima.';

  @override
  String htsRateGeneral(String rate) {
    return 'Geral $rate';
  }

  @override
  String htsRateOther(String rate) {
    return 'Outra $rate';
  }

  @override
  String htsRateSpecial(String rate) {
    return 'Especial $rate';
  }

  @override
  String get htsSearchButton => 'Pesquisar';

  @override
  String get htsSearchHint => 'ex.: fio de cobre';

  @override
  String get htsSearchLabel => 'Pesquisar códigos tarifários';

  @override
  String htsUnavailable(int code) {
    return 'O serviço tarifário está indisponível (erro $code). Tente novamente.';
  }

  @override
  String get insuranceAmountRange =>
      'O valor segurado deve estar entre 0,01 e 5.000 USD.';

  @override
  String get insuranceBuy => 'Comprar seguro';

  @override
  String get insuranceEmpty => 'Ainda não há apólices.';

  @override
  String get insuranceFromAddress => 'Endereço de origem';

  @override
  String get insuranceNotEnabled =>
      'Esta conta EasyPost não está habilitada para seguro avulso. Peça ao suporte da EasyPost para habilitar, ou adicione o seguro ao comprar a etiqueta.';

  @override
  String get insuranceStatusCancelled => 'Cancelado';

  @override
  String get insuranceStatusFailed => 'Falhou';

  @override
  String get insuranceStatusNew => 'Novo';

  @override
  String get insuranceStatusPending => 'Pendente';

  @override
  String get insuranceStatusPurchased => 'Contratado';

  @override
  String get insuranceToAddress => 'Endereço de destino';

  @override
  String get manifestBarcodeHeading => 'Digitalizar na recolha';

  @override
  String get manifestBarcodeTip =>
      'Mostre este código de barras ao motorista de recolha para digitalizar.';

  @override
  String get manifestFieldAddress => 'Morada de origem';

  @override
  String get manifestNoTrackingCodes => 'Sem códigos de rastreio';

  @override
  String get manifestShipmentPlural => 'envios';

  @override
  String get manifestShipmentSingular => 'envio';

  @override
  String get manifestStatusCreated => 'Criado';

  @override
  String get manifestStatusCreating => 'A criar…';

  @override
  String get manifestStatusFailed => 'Falhou';

  @override
  String get manifestTrackingCodesHeading => 'Códigos de rastreio';

  @override
  String get manifestsEmpty => 'Nenhum manifesto ainda.';

  @override
  String get navClaims => 'Reclamações';

  @override
  String get navHistory => 'Histórico';

  @override
  String get navHts => 'Consulta HTS';

  @override
  String get navInsurance => 'Seguro';

  @override
  String get navManifests => 'Manifestos';

  @override
  String get navPickups => 'Coletas';

  @override
  String get navRefunds => 'Reembolsos';

  @override
  String get navReports => 'Relatórios';

  @override
  String get navSectionManage => 'Rastrear e gerenciar';

  @override
  String get navSectionShipping => 'Shipping';

  @override
  String get navSectionTools => 'Ferramentas';

  @override
  String get navTracking => 'Rastreamento';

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
  String get pairAction => 'Parear';

  @override
  String get pairEnterReviewCode => 'Inserir um código de revisão';

  @override
  String get pairInstructions =>
      'Abra o Easy-Post Desktop, escolha «Parear aplicativo móvel» e leia o código QR exibido.';

  @override
  String get pairReviewCodeHint => 'Código de revisão';

  @override
  String get pairReviewDialogTitle => 'Inserir código de revisão';

  @override
  String get pairTitle => 'Parear com o desktop';

  @override
  String get pairingLostAction => 'Parear novamente';

  @override
  String get pairingLostBody =>
      'O acesso dele foi revogado ou não corresponde mais ao desktop. Pareie-o novamente para ver seus envios.';

  @override
  String get pairingLostTitle => 'Este telefone não está mais pareado';

  @override
  String pickupCancelBody(String id) {
    return 'Cancelar a coleta $id? Esta ação não pode ser desfeita.';
  }

  @override
  String get pickupCancelConfirm => 'Cancelar coleta';

  @override
  String get pickupCancelDone => 'Coleta cancelada.';

  @override
  String get pickupCancelTitle => 'Cancelar a coleta?';

  @override
  String get pickupKeep => 'Manter';

  @override
  String get pickupStatusCanceled => 'Cancelada';

  @override
  String get pickupStatusScheduled => 'Agendada';

  @override
  String get pickupsEmpty => 'Ainda não há coletas agendadas.';

  @override
  String get refundStatusRefunded => 'Reembolsado';

  @override
  String get refundStatusRejected => 'Recusado';

  @override
  String get refundStatusSubmitted => 'Enviado';

  @override
  String get refundsEmpty => 'Ainda não foi solicitado nenhum reembolso.';

  @override
  String get reportsByCarrier => 'Por transportadora';

  @override
  String reportsCarrierShipments(int count) {
    return 'Envios: $count';
  }

  @override
  String get reportsEmpty => 'Ainda não há envios comprados para relatar.';

  @override
  String get reportsRefundsPending => 'Reembolsos pendentes';

  @override
  String get reportsShipments => 'Envios';

  @override
  String get reportsTotalSpend => 'Gasto total';

  @override
  String get searchHint => 'Pesquisar';

  @override
  String get searchNoResults => 'Nenhum resultado corresponde à sua pesquisa.';

  @override
  String get sortByCarrier => 'Ordenar por transportadora';

  @override
  String get sortByCode => 'Ordenar por código de rastreamento';

  @override
  String get sortByStatus => 'Ordenar por status';

  @override
  String get sortByUpdated => 'Ordenar por atualização recente';

  @override
  String get sortTooltip => 'Ordenar';

  @override
  String get statusAvailableForPickup => 'Disponível para retirada';

  @override
  String get statusCancelled => 'Cancelado';

  @override
  String get statusDelivered => 'Entregue';

  @override
  String get statusError => 'Erro';

  @override
  String get statusFailure => 'Falhou';

  @override
  String get statusInTransit => 'Em trânsito';

  @override
  String get statusOutForDelivery => 'Saiu para entrega';

  @override
  String get statusPreTransit => 'Antes do transporte';

  @override
  String get statusReturnToSender => 'Devolvido ao remetente';

  @override
  String get statusUnknown => 'Desconhecido';

  @override
  String get trackersEmpty => 'Nenhum envio está sendo rastreado ainda.';

  @override
  String get trackersNoMatch => 'Nada corresponde aos filtros atuais.';

  @override
  String trackersShowing(int shown, int total) {
    return 'Mostrando $shown de $total';
  }

  @override
  String get unpairRevokeQueued =>
      'Despareado. Não foi possível acessar o servidor, então o acesso deste telefone será revogado assim que ele voltar a ficar online.';

  @override
  String get validationDescribeIssue => 'Descreva o problema';

  @override
  String get validationEnterAmount => 'Informe um valor';

  @override
  String get validationEnterEmail => 'Informe um e-mail';

  @override
  String get validationRequired => 'Obrigatório';
}
