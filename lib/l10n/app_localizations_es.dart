// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get appTitle => 'Easy-Post Mobile Companion';

  @override
  String get carrierUnknown => 'Transportista desconocido';

  @override
  String get carrierUnknownShort => 'Desconocido';

  @override
  String get claimAttachmentNote =>
      'Las reclamaciones por daño y robo necesitan una foto o factura justificativa. Preséntalas en la aplicación de escritorio, donde se pueden adjuntar documentos.';

  @override
  String get claimAttachmentSnack =>
      'Las reclamaciones por daño y robo necesitan un justificante, que solo se puede adjuntar en la aplicación de escritorio. Una reclamación por pérdida sí se puede presentar aquí.';

  @override
  String get claimStatusApproved => 'Aprobada';

  @override
  String get claimStatusApprovedPartial => 'Aprobada parcialmente';

  @override
  String get claimStatusCancelled => 'Cancelada';

  @override
  String get claimStatusInReview => 'En revisión';

  @override
  String get claimStatusNeedsAction => 'Requiere acción';

  @override
  String get claimStatusRejected => 'Rechazada';

  @override
  String get claimStatusSubmitted => 'Enviada';

  @override
  String get claimSubmit => 'Presentar reclamación';

  @override
  String get claimTypeDamage => 'Daño';

  @override
  String get claimTypeLoss => 'Pérdida';

  @override
  String get claimTypeTheft => 'Robo';

  @override
  String get claimsEmpty => 'Todavía no hay reclamaciones.';

  @override
  String get claimsFile => 'Presentar una reclamación';

  @override
  String createdLabel(String date) {
    return 'Creado $date';
  }

  @override
  String get detailClaim => 'Reclamación';

  @override
  String detailEstimatedDelivery(String date) {
    return 'Entrega estimada $date';
  }

  @override
  String get detailHistoryHeading => 'Historial';

  @override
  String get detailInsurancePolicy => 'Póliza de seguro';

  @override
  String get detailManifest => 'Manifiesto';

  @override
  String get detailMapUnavailable =>
      'Mapa no disponible para estas ubicaciones.';

  @override
  String get detailNoScanHistory => 'Todavía no hay registros de escaneo.';

  @override
  String get detailNothingFurther => 'No hay más detalles.';

  @override
  String get detailPickup => 'Recogida';

  @override
  String get detailRefund => 'Solicitud de reembolso';

  @override
  String get detailShipment => 'Envío';

  @override
  String detailViewOn(String name) {
    return 'Ver en $name';
  }

  @override
  String get detailSignature => 'Firma';

  @override
  String get detailDeliveryPhoto => 'Foto de entrega';

  @override
  String get detailEvidenceGone => 'Esta imagen ya no está disponible.';

  @override
  String detailSignedBy(String name) {
    return 'Firmado por $name';
  }

  @override
  String get drawerUnpair => 'Desvincular este dispositivo';

  @override
  String get errorForbidden =>
      'Esa acción no está permitida desde la aplicación.';

  @override
  String get errorNotPaired =>
      'Este dispositivo ya no está vinculado. Vuelve a vincularlo desde el escritorio.';

  @override
  String get errorNotPairedShort => 'Este dispositivo ya no está vinculado.';

  @override
  String get errorPairingCodeInvalid =>
      'Ese código de vinculación no es válido o ha caducado. Genera uno nuevo en el escritorio.';

  @override
  String errorRequestFailed(int code) {
    return 'La solicitud ha fallado (error $code).';
  }

  @override
  String get errorReviewCodeRejected =>
      'Ese código de revisión no se ha aceptado.';

  @override
  String get errorUnexpectedPairingResponse =>
      'Respuesta inesperada del servicio de vinculación.';

  @override
  String etaLabel(String date) {
    return 'Prev. $date';
  }

  @override
  String get fieldAmount => 'Importe';

  @override
  String get fieldAmountUsd => 'Importe (USD)';

  @override
  String get fieldCarrier => 'Transportista';

  @override
  String get fieldCarrierHint => 'Transportista (p. ej. USPS)';

  @override
  String get fieldCity => 'Ciudad';

  @override
  String get fieldContactEmail => 'Correo de contacto';

  @override
  String get fieldCost => 'Coste';

  @override
  String get fieldCountryIso => 'País (ISO, p. ej. US)';

  @override
  String get fieldCreated => 'Creado';

  @override
  String get fieldDescription => 'Descripción';

  @override
  String get fieldInsuredAmount => 'Valor asegurado (USD)';

  @override
  String get fieldLastUpdated => 'Última actualización';

  @override
  String get fieldName => 'Nombre';

  @override
  String get fieldPickupWindow => 'Franja de recogida';

  @override
  String get fieldPostcode => 'Código postal';

  @override
  String get fieldProvider => 'Proveedor';

  @override
  String get fieldReference => 'Referencia';

  @override
  String get fieldRefundStatus => 'Reembolso';

  @override
  String get fieldService => 'Servicio';

  @override
  String get fieldStateRegion => 'Estado / región';

  @override
  String get fieldStatus => 'Estado';

  @override
  String get fieldStreet => 'Calle';

  @override
  String get fieldTrackingCode => 'Número de seguimiento';

  @override
  String get fieldType => 'Tipo';

  @override
  String get filterCarrierHeading => 'Transportista';

  @override
  String get filterHideDelivered => 'Ocultar los entregados';

  @override
  String get filterReset => 'Restablecer filtros';

  @override
  String get filterStatusHeading => 'Estado';

  @override
  String get filterTooltip => 'Filtrar';

  @override
  String get historyEmpty => 'Todavía no hay envíos.';

  @override
  String htsCopied(String code) {
    return '$code copiado';
  }

  @override
  String get htsCopyTooltip => 'Copiar código';

  @override
  String get htsDisclaimer =>
      'Consulta de referencia de la U.S. International Trade Commission. La clasificación correcta sigue siendo responsabilidad del expedidor.';

  @override
  String get htsNoResults => 'No hay códigos arancelarios coincidentes.';

  @override
  String get htsPrompt => 'Busca un código arancelario arriba.';

  @override
  String htsRateGeneral(String rate) {
    return 'General $rate';
  }

  @override
  String htsRateOther(String rate) {
    return 'Otro $rate';
  }

  @override
  String htsRateSpecial(String rate) {
    return 'Especial $rate';
  }

  @override
  String get htsSearchButton => 'Buscar';

  @override
  String get htsSearchHint => 'p. ej. hilo de cobre';

  @override
  String get htsSearchLabel => 'Buscar códigos arancelarios';

  @override
  String htsUnavailable(int code) {
    return 'El servicio arancelario no está disponible (error $code). Inténtalo de nuevo.';
  }

  @override
  String get insuranceAmountRange =>
      'El valor asegurado debe estar entre 0,01 y 5.000 USD.';

  @override
  String get insuranceBuy => 'Comprar seguro';

  @override
  String get insuranceEmpty => 'Todavía no hay pólizas.';

  @override
  String get insuranceFromAddress => 'Dirección de origen';

  @override
  String get insuranceNotEnabled =>
      'Esta cuenta de EasyPost no está habilitada para el seguro independiente. Pide al soporte de EasyPost que lo habilite, o añade el seguro al comprar la etiqueta.';

  @override
  String get insuranceStatusCancelled => 'Cancelado';

  @override
  String get insuranceStatusFailed => 'Fallido';

  @override
  String get insuranceStatusNew => 'Nuevo';

  @override
  String get insuranceStatusPending => 'Pendiente';

  @override
  String get insuranceStatusPurchased => 'Contratado';

  @override
  String get insuranceToAddress => 'Dirección de destino';

  @override
  String get manifestBarcodeHeading => 'Escanear en recogida';

  @override
  String get manifestBarcodeTip =>
      'Muestre este código de barras al conductor de recogida para que lo escanee.';

  @override
  String get manifestFieldAddress => 'Dirección de origen';

  @override
  String get manifestNoTrackingCodes => 'Sin códigos de seguimiento';

  @override
  String get manifestShipmentPlural => 'envíos';

  @override
  String get manifestShipmentSingular => 'envío';

  @override
  String get manifestStatusCreated => 'Creado';

  @override
  String get manifestStatusCreating => 'Creando…';

  @override
  String get manifestStatusFailed => 'Fallido';

  @override
  String get manifestTrackingCodesHeading => 'Códigos de seguimiento';

  @override
  String get manifestsEmpty => 'Aún no hay manifiestos.';

  @override
  String get navClaims => 'Reclamaciones';

  @override
  String get navHistory => 'Historial';

  @override
  String get navHts => 'Búsqueda HTS';

  @override
  String get navInsurance => 'Seguro';

  @override
  String get navManifests => 'Manifiestos';

  @override
  String get navPickups => 'Recogidas';

  @override
  String get navRefunds => 'Reembolsos';

  @override
  String get navReports => 'Informes';

  @override
  String get navSectionManage => 'Seguimiento y gestión';

  @override
  String get navSectionShipping => 'Shipping';

  @override
  String get navSectionTools => 'Herramientas';

  @override
  String get navTracking => 'Seguimiento';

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
  String get navDashboard => 'Panel';

  @override
  String get navBatch => 'Lote';

  @override
  String get addressBookEmpty =>
      'Aún no hay direcciones guardadas. Añada una para reutilizarla al crear un envío.';

  @override
  String get addressBookAdd => 'Añadir dirección';

  @override
  String get addressBookLabel => 'Etiqueta (opcional)';

  @override
  String get addressBookSave => 'Editar dirección';

  @override
  String get addressBookDelete => 'Eliminar';

  @override
  String get addressBookVerify => 'Verificar y guardar';

  @override
  String get addressBookVerifyFailed => 'No se pudo verificar esta dirección';

  @override
  String get addressBookSaveAnyway => 'Guardar de todos modos';

  @override
  String get addressBookVerified => 'Verificada';

  @override
  String get addressBookPickFrom => 'Usar una dirección de origen guardada';

  @override
  String get addressBookPickTo => 'Usar una dirección de destino guardada';

  @override
  String get addressBookUnsaved => 'Escribir una dirección';

  @override
  String get customsHeading => 'Aduana';

  @override
  String get customsDescription => 'Contenido';

  @override
  String get customsQuantity => 'Cantidad';

  @override
  String get customsValue => 'Valor';

  @override
  String get customsSigner => 'Firmante aduanero';

  @override
  String get customsNeedSigner =>
      'Los envíos internacionales necesitan un firmante aduanero.';

  @override
  String get customsNeedItem => 'Añada al menos un artículo de aduana.';

  @override
  String get customsInternational =>
      'El destino está en otro país, así que hace falta una declaración de aduana.';

  @override
  String get fieldHsTariff => 'Arancel HS (opcional)';

  @override
  String get fieldOriginCountry => 'País de origen';

  @override
  String get unlockTitle => 'Desbloqueo de producción';

  @override
  String get unlockBody =>
      'Una compra única en Google Play desbloquea el franqueo real. El modo de prueba sigue siendo gratuito.';

  @override
  String get unlockBuy => 'Desbloquear';

  @override
  String get unlockRestore => 'Restaurar compra';

  @override
  String get unlockOwned => 'Producción desbloqueada';

  @override
  String get unlockOwnedHint =>
      'Esta tableta puede comprar etiquetas reales con una clave de API de producción.';

  @override
  String get unlockNeed =>
      'Desbloquee la producción en esta tableta antes de pasar al modo de producción.';

  @override
  String get unlockFailed =>
      'La compra no se completó. Inténtelo de nuevo o restaure una compra existente.';

  @override
  String get dashboardEmpty =>
      'Aún no hay envíos. Cree uno para ver tarifas y comprar una etiqueta.';

  @override
  String get dashboardShipments => 'Envíos';

  @override
  String get dashboardOpenTrackers => 'En tránsito';

  @override
  String get dashboardProblems => 'Requiere atención';

  @override
  String get dashboardRecent => 'Etiquetas recientes';

  @override
  String get dashboardPendingRefunds => 'Reembolsos pendientes';

  @override
  String get dashboardSpend => 'Gasto';

  @override
  String get batchEmpty => 'Aún no hay lotes.';

  @override
  String get batchCreate => 'Crear lote';

  @override
  String get batchFrom => 'Dirección de origen';

  @override
  String get batchAddRow => 'Añadir destinatario';

  @override
  String get batchBuy => 'Comprar lote';

  @override
  String get batchCreated => 'Lote creado.';

  @override
  String get batchExisting => 'Lotes existentes';

  @override
  String get pairAction => 'Vincular';

  @override
  String get pairEnterReviewCode => 'Introducir un código de revisión';

  @override
  String get pairInstructions =>
      'Abre Easy-Post Desktop, elige «Emparejar aplicación móvil» y escanea el código QR que aparece.';

  @override
  String get pairReviewCodeHint => 'Código de revisión';

  @override
  String get pairReviewDialogTitle => 'Introducir código de revisión';

  @override
  String get pairTitle => 'Vincular con el escritorio';

  @override
  String get pairingLostAction => 'Vincular de nuevo';

  @override
  String get pairingLostBody =>
      'Su acceso se revocó o ya no coincide con el escritorio. Vuelve a vincularlo para ver tus envíos.';

  @override
  String get pairingLostTitle => 'Este teléfono ya no está vinculado';

  @override
  String pickupCancelBody(String id) {
    return '¿Cancelar la recogida $id? Esta acción no se puede deshacer.';
  }

  @override
  String get pickupCancelConfirm => 'Cancelar recogida';

  @override
  String get pickupCancelDone => 'Recogida cancelada.';

  @override
  String get pickupCancelTitle => '¿Cancelar la recogida?';

  @override
  String get pickupKeep => 'Mantener';

  @override
  String get pickupStatusCanceled => 'Cancelada';

  @override
  String get pickupStatusScheduled => 'Programada';

  @override
  String get pickupsEmpty => 'Todavía no hay recogidas programadas.';

  @override
  String get refundStatusRefunded => 'Reembolsado';

  @override
  String get refundStatusRejected => 'Rechazado';

  @override
  String get refundStatusSubmitted => 'Enviado';

  @override
  String get refundsEmpty => 'Todavía no se ha solicitado ningún reembolso.';

  @override
  String get reportsByCarrier => 'Por transportista';

  @override
  String reportsCarrierShipments(int count) {
    return 'Envíos: $count';
  }

  @override
  String get reportsEmpty => 'Todavía no hay envíos comprados que informar.';

  @override
  String get reportsRefundsPending => 'Reembolsos pendientes';

  @override
  String get reportsShipments => 'Envíos';

  @override
  String get reportsTotalSpend => 'Gasto total';

  @override
  String get searchHint => 'Buscar';

  @override
  String get searchNoResults => 'Ningún resultado coincide con tu búsqueda.';

  @override
  String get sortByCarrier => 'Ordenar por transportista';

  @override
  String get sortByCode => 'Ordenar por número de seguimiento';

  @override
  String get sortByStatus => 'Ordenar por estado';

  @override
  String get sortByUpdated => 'Ordenar por actualización reciente';

  @override
  String get sortTooltip => 'Ordenar';

  @override
  String get statusAvailableForPickup => 'Disponible para recoger';

  @override
  String get statusCancelled => 'Cancelado';

  @override
  String get statusDelivered => 'Entregado';

  @override
  String get statusError => 'Error';

  @override
  String get statusFailure => 'Fallido';

  @override
  String get statusInTransit => 'En tránsito';

  @override
  String get statusOutForDelivery => 'En reparto';

  @override
  String get statusPreTransit => 'Pendiente de envío';

  @override
  String get statusReturnToSender => 'Devuelto al remitente';

  @override
  String get statusUnknown => 'Desconocido';

  @override
  String get trackersEmpty => 'Todavía no se sigue ningún envío.';

  @override
  String get trackersNoMatch => 'Nada coincide con los filtros actuales.';

  @override
  String trackersShowing(int shown, int total) {
    return 'Mostrando $shown de $total';
  }

  @override
  String get unpairRevokeQueued =>
      'Desvinculado. No se pudo conectar con el servidor, así que el acceso de este teléfono se revocará en cuanto vuelva a tener conexión.';

  @override
  String get validationDescribeIssue => 'Describe el problema';

  @override
  String get validationEnterAmount => 'Introduce un importe';

  @override
  String get validationEnterEmail => 'Introduce un correo electrónico';

  @override
  String get validationRequired => 'Obligatorio';
}
