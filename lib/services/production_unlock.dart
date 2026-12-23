import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

/// One-time Play Billing add-on that unlocks EasyPost production.
///
/// Same product id as the Microsoft Store and Mac App Store builds:
/// `production_unlock`. A pasted Paddle licence is forbidden on Play.
const productionUnlockProductId = 'production_unlock';

abstract class ProductionUnlock {
  Future<bool> isUnlocked();
  Future<String?> priceLabel();
  Future<bool> buy();
  Future<bool> restore();
}

/// Debug and widget tests: production is allowed once a production key exists.
class OpenProductionUnlock implements ProductionUnlock {
  const OpenProductionUnlock();

  @override
  Future<bool> isUnlocked() async => true;

  @override
  Future<String?> priceLabel() async => null;

  @override
  Future<bool> buy() async => true;

  @override
  Future<bool> restore() async => true;
}

/// Play Billing non-consumable. Release tablet builds only.
class PlayProductionUnlock implements ProductionUnlock {
  PlayProductionUnlock({
    InAppPurchase? iap,
    FlutterSecureStorage? storage,
  })  : _iap = iap ?? InAppPurchase.instance,
        _storage = storage ?? const FlutterSecureStorage() {
    _sub = _iap.purchaseStream.listen((purchases) async {
      for (final p in purchases) {
        if (p.productID != productionUnlockProductId) continue;
        if (p.status != PurchaseStatus.purchased &&
            p.status != PurchaseStatus.restored) {
          continue;
        }
        if (p.pendingCompletePurchase) {
          await _iap.completePurchase(p);
        }
        await markOwned();
      }
    });
  }

  final InAppPurchase _iap;
  final FlutterSecureStorage _storage;
  StreamSubscription<List<PurchaseDetails>>? _sub;

  static const _cacheKey = 'production_unlock_owned';

  @override
  Future<bool> isUnlocked() async {
    if (await _storage.read(key: _cacheKey) == '1') return true;
    if (!await _iap.isAvailable()) return false;
    try {
      await _iap.restorePurchases();
    } catch (_) {
      // Restore is best-effort; query the stream cache next.
    }
    return await _storage.read(key: _cacheKey) == '1';
  }

  @override
  Future<String?> priceLabel() async {
    if (!await _iap.isAvailable()) return null;
    final response =
        await _iap.queryProductDetails({productionUnlockProductId});
    if (response.productDetails.isEmpty) return null;
    return response.productDetails.first.price;
  }

  @override
  Future<bool> buy() async {
    if (!await _iap.isAvailable()) return false;
    final response =
        await _iap.queryProductDetails({productionUnlockProductId});
    if (response.productDetails.isEmpty) return false;
    final product = response.productDetails.first;
    final done = _iap.purchaseStream.firstWhere((purchases) => purchases.any(
        (p) =>
            p.productID == productionUnlockProductId &&
            (p.status == PurchaseStatus.purchased ||
                p.status == PurchaseStatus.restored)));
    final sent = await _iap.buyNonConsumable(
      purchaseParam: PurchaseParam(productDetails: product),
    );
    if (!sent) return false;
    try {
      final purchases = await done.timeout(const Duration(minutes: 2));
      final hit = purchases.firstWhere((p) =>
          p.productID == productionUnlockProductId &&
          (p.status == PurchaseStatus.purchased ||
              p.status == PurchaseStatus.restored));
      if (hit.pendingCompletePurchase) {
        await _iap.completePurchase(hit);
      }
      await _storage.write(key: _cacheKey, value: '1');
      return true;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<bool> restore() async {
    if (!await _iap.isAvailable()) return false;
    try {
      await _iap.restorePurchases();
    } catch (_) {
      return false;
    }
    return await _storage.read(key: _cacheKey) == '1';
  }

  /// Completes a purchase the Play stream delivered outside [buy].
  Future<void> markOwned() => _storage.write(key: _cacheKey, value: '1');

  void dispose() {
    _sub?.cancel();
  }
}

ProductionUnlock defaultProductionUnlock() =>
    kReleaseMode ? PlayProductionUnlock() : const OpenProductionUnlock();
