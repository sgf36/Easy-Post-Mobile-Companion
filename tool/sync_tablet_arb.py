# -*- coding: utf-8 -*-
"""Copy new English ARB keys into every locale, with translations where we have them."""
import json
import os

ROOT = os.path.join(os.path.dirname(__file__), "..", "lib", "l10n")

TRANSLATIONS = {
    "de": {
        "navDashboard": "Übersicht",
        "navBatch": "Stapel",
        "addressBookEmpty": "Noch keine gespeicherten Adressen. Fügen Sie eine hinzu, um sie beim Erstellen eines Versands zu verwenden.",
        "addressBookAdd": "Adresse hinzufügen",
        "addressBookLabel": "Bezeichnung (optional)",
        "addressBookSave": "Adresse bearbeiten",
        "addressBookDelete": "Löschen",
        "addressBookVerify": "Prüfen und speichern",
        "addressBookVerifyFailed": "Diese Adresse konnte nicht geprüft werden",
        "addressBookSaveAnyway": "Trotzdem speichern",
        "addressBookVerified": "Geprüft",
        "addressBookPickFrom": "Gespeicherte Absenderadresse verwenden",
        "addressBookPickTo": "Gespeicherte Empfängeradresse verwenden",
        "addressBookUnsaved": "Adresse eingeben",
        "customsHeading": "Zoll",
        "customsDescription": "Inhalt",
        "customsQuantity": "Menge",
        "customsValue": "Wert",
        "customsSigner": "Zollunterzeichner",
        "customsNeedSigner": "Internationale Sendungen brauchen einen Zollunterzeichner.",
        "customsNeedItem": "Fügen Sie mindestens einen Zollartikel hinzu.",
        "customsInternational": "Das Ziel liegt in einem anderen Land, daher ist eine Zollerklärung erforderlich.",
        "fieldHsTariff": "HS-Tarif (optional)",
        "fieldOriginCountry": "Ursprungsland",
        "unlockTitle": "Produktionsfreischaltung",
        "unlockBody": "Ein einmaliger Google-Play-Kauf schaltet echtes Porto frei. Der Testmodus bleibt kostenlos.",
        "unlockBuy": "Freischalten",
        "unlockRestore": "Kauf wiederherstellen",
        "unlockOwned": "Produktion freigeschaltet",
        "unlockOwnedHint": "Dieses Tablet kann mit einem Produktions-API-Schlüssel echte Etiketten kaufen.",
        "unlockNeed": "Schalten Sie die Produktion auf diesem Tablet frei, bevor Sie in den Produktionsmodus wechseln.",
        "unlockFailed": "Der Kauf wurde nicht abgeschlossen. Versuchen Sie es erneut oder stellen Sie einen vorhandenen Kauf wieder her.",
        "dashboardEmpty": "Noch keine Sendungen. Erstellen Sie eine, um Preise zu sehen und ein Etikett zu kaufen.",
        "dashboardShipments": "Sendungen",
        "dashboardOpenTrackers": "Unterwegs",
        "dashboardProblems": "Handlungsbedarf",
        "dashboardRecent": "Letzte Etiketten",
        "dashboardPendingRefunds": "Offene Erstattungen",
        "dashboardSpend": "Ausgaben",
        "batchEmpty": "Noch keine Stapel.",
        "batchCreate": "Stapel erstellen",
        "batchFrom": "Absenderadresse",
        "batchAddRow": "Empfänger hinzufügen",
        "batchBuy": "Stapel kaufen",
        "batchCreated": "Stapel erstellt.",
        "batchExisting": "Vorhandene Stapel",
    },
    "fr": {
        "navDashboard": "Tableau de bord",
        "navBatch": "Lot",
        "addressBookEmpty": "Aucune adresse enregistrée. Ajoutez-en une pour la réutiliser à la création d’envoi.",
        "addressBookAdd": "Ajouter une adresse",
        "addressBookLabel": "Libellé (facultatif)",
        "addressBookSave": "Modifier l’adresse",
        "addressBookDelete": "Supprimer",
        "addressBookVerify": "Vérifier et enregistrer",
        "addressBookVerifyFailed": "Cette adresse n’a pas pu être vérifiée",
        "addressBookSaveAnyway": "Enregistrer quand même",
        "addressBookVerified": "Vérifiée",
        "addressBookPickFrom": "Utiliser une adresse d’expédition enregistrée",
        "addressBookPickTo": "Utiliser une adresse de destination enregistrée",
        "addressBookUnsaved": "Saisir une adresse",
        "customsHeading": "Douane",
        "customsDescription": "Contenu",
        "customsQuantity": "Quantité",
        "customsValue": "Valeur",
        "customsSigner": "Signataire douanier",
        "customsNeedSigner": "Les envois internationaux exigent un signataire douanier.",
        "customsNeedItem": "Ajoutez au moins un article de douane.",
        "customsInternational": "La destination est dans un autre pays : une déclaration en douane est obligatoire.",
        "fieldHsTariff": "Tarif SH (facultatif)",
        "fieldOriginCountry": "Pays d’origine",
        "unlockTitle": "Déverrouillage production",
        "unlockBody": "Un achat unique Google Play déverrouille le vrai affranchissement. Le mode test reste gratuit.",
        "unlockBuy": "Déverrouiller",
        "unlockRestore": "Restaurer l’achat",
        "unlockOwned": "Production déverrouillée",
        "unlockOwnedHint": "Cette tablette peut acheter de vraies étiquettes avec une clé d’API de production.",
        "unlockNeed": "Déverrouillez la production sur cette tablette avant de passer en mode production.",
        "unlockFailed": "L’achat n’a pas abouti. Réessayez, ou restaurez un achat existant.",
        "dashboardEmpty": "Aucun envoi. Créez-en un pour voir les tarifs et acheter une étiquette.",
        "dashboardShipments": "Envois",
        "dashboardOpenTrackers": "En transit",
        "dashboardProblems": "À traiter",
        "dashboardRecent": "Étiquettes récentes",
        "dashboardPendingRefunds": "Remboursements en attente",
        "dashboardSpend": "Dépenses",
        "batchEmpty": "Aucun lot.",
        "batchCreate": "Créer un lot",
        "batchFrom": "Adresse d’origine",
        "batchAddRow": "Ajouter un destinataire",
        "batchBuy": "Acheter le lot",
        "batchCreated": "Lot créé.",
        "batchExisting": "Lots existants",
    },
    "es": {
        "navDashboard": "Panel",
        "navBatch": "Lote",
        "addressBookEmpty": "Aún no hay direcciones guardadas. Añada una para reutilizarla al crear un envío.",
        "addressBookAdd": "Añadir dirección",
        "addressBookLabel": "Etiqueta (opcional)",
        "addressBookSave": "Editar dirección",
        "addressBookDelete": "Eliminar",
        "addressBookVerify": "Verificar y guardar",
        "addressBookVerifyFailed": "No se pudo verificar esta dirección",
        "addressBookSaveAnyway": "Guardar de todos modos",
        "addressBookVerified": "Verificada",
        "addressBookPickFrom": "Usar una dirección de origen guardada",
        "addressBookPickTo": "Usar una dirección de destino guardada",
        "addressBookUnsaved": "Escribir una dirección",
        "customsHeading": "Aduana",
        "customsDescription": "Contenido",
        "customsQuantity": "Cantidad",
        "customsValue": "Valor",
        "customsSigner": "Firmante aduanero",
        "customsNeedSigner": "Los envíos internacionales necesitan un firmante aduanero.",
        "customsNeedItem": "Añada al menos un artículo de aduana.",
        "customsInternational": "El destino está en otro país, así que hace falta una declaración de aduana.",
        "fieldHsTariff": "Arancel HS (opcional)",
        "fieldOriginCountry": "País de origen",
        "unlockTitle": "Desbloqueo de producción",
        "unlockBody": "Una compra única en Google Play desbloquea el franqueo real. El modo de prueba sigue siendo gratuito.",
        "unlockBuy": "Desbloquear",
        "unlockRestore": "Restaurar compra",
        "unlockOwned": "Producción desbloqueada",
        "unlockOwnedHint": "Esta tableta puede comprar etiquetas reales con una clave de API de producción.",
        "unlockNeed": "Desbloquee la producción en esta tableta antes de pasar al modo de producción.",
        "unlockFailed": "La compra no se completó. Inténtelo de nuevo o restaure una compra existente.",
        "dashboardEmpty": "Aún no hay envíos. Cree uno para ver tarifas y comprar una etiqueta.",
        "dashboardShipments": "Envíos",
        "dashboardOpenTrackers": "En tránsito",
        "dashboardProblems": "Requiere atención",
        "dashboardRecent": "Etiquetas recientes",
        "dashboardPendingRefunds": "Reembolsos pendientes",
        "dashboardSpend": "Gasto",
        "batchEmpty": "Aún no hay lotes.",
        "batchCreate": "Crear lote",
        "batchFrom": "Dirección de origen",
        "batchAddRow": "Añadir destinatario",
        "batchBuy": "Comprar lote",
        "batchCreated": "Lote creado.",
        "batchExisting": "Lotes existentes",
    },
    "ja": {
        "navDashboard": "ダッシュボード",
        "navBatch": "一括",
        "addressBookEmpty": "保存された住所はまだありません。出荷作成で再利用するために追加してください。",
        "addressBookAdd": "住所を追加",
        "addressBookLabel": "ラベル（任意）",
        "addressBookSave": "住所を編集",
        "addressBookDelete": "削除",
        "addressBookVerify": "確認して保存",
        "addressBookVerifyFailed": "この住所を確認できませんでした",
        "addressBookSaveAnyway": "このまま保存",
        "addressBookVerified": "確認済み",
        "addressBookPickFrom": "保存済みの差出人住所を使う",
        "addressBookPickTo": "保存済みの宛先住所を使う",
        "addressBookUnsaved": "住所を入力",
        "customsHeading": "税関",
        "customsDescription": "内容品",
        "customsQuantity": "数量",
        "customsValue": "価格",
        "customsSigner": "税関署名者",
        "customsNeedSigner": "国際貨物には税関署名者が必要です。",
        "customsNeedItem": "税関品目を少なくとも1件追加してください。",
        "customsInternational": "宛先が別の国のため、税関申告が必要です。",
        "fieldHsTariff": "HSコード（任意）",
        "fieldOriginCountry": "原産国",
        "unlockTitle": "本番のロック解除",
        "unlockBody": "Google Playの一回限りの購入で実際の郵便料金が使えます。テストモードは無料のままです。",
        "unlockBuy": "ロック解除",
        "unlockRestore": "購入を復元",
        "unlockOwned": "本番はロック解除済み",
        "unlockOwnedHint": "このタブレットは本番APIキーで実際のラベルを購入できます。",
        "unlockNeed": "本番モードに切り替える前に、このタブレットで本番をロック解除してください。",
        "unlockFailed": "購入が完了しませんでした。再試行するか、既存の購入を復元してください。",
        "dashboardEmpty": "出荷はまだありません。作成して料金を確認し、ラベルを購入してください。",
        "dashboardShipments": "出荷",
        "dashboardOpenTrackers": "輸送中",
        "dashboardProblems": "要確認",
        "dashboardRecent": "最近のラベル",
        "dashboardPendingRefunds": "保留中の払い戻し",
        "dashboardSpend": "支出",
        "batchEmpty": "一括はまだありません。",
        "batchCreate": "一括を作成",
        "batchFrom": "差出人住所",
        "batchAddRow": "宛先を追加",
        "batchBuy": "一括を購入",
        "batchCreated": "一括を作成しました。",
        "batchExisting": "既存の一括",
    },
}


def load(path):
    with open(path, encoding="utf-8") as f:
        return json.load(f)


def dump(path, data):
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        json.dump(data, f, ensure_ascii=False, indent=2)
        f.write("\n")


def main():
    en = load(os.path.join(ROOT, "app_en.arb"))
    keys = [k for k in en if not k.startswith("@")]
    for name in os.listdir(ROOT):
        if not name.startswith("app_") or not name.endswith(".arb"):
            continue
        if name == "app_en.arb":
            continue
        code = name[4:-4]
        path = os.path.join(ROOT, name)
        data = load(path)
        trans = TRANSLATIONS.get(code, {})
        for k in keys:
            if k not in data:
                data[k] = trans.get(k, en[k])
        extra = [k for k in data if not k.startswith("@") and k not in en]
        for k in extra:
            del data[k]
        dump(path, data)
        print(name)


if __name__ == "__main__":
    main()
