import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:purchases_ui_flutter/purchases_ui_flutter.dart';
import 'package:terator/core/constants.dart';

part 'subscription_state.dart';

class SubscriptionCubit extends Cubit<SubscriptionState> {
  SubscriptionCubit() : super(const SubscriptionState());

  /// Initialize RevenueCat SDK and check subscription status.
  /// Call this once during app startup.
  Future<void> init() async {
    // Web is only used for UI development: unlock every premium feature.
    if (kIsWeb) {
      emit(const SubscriptionState(status: SubscriptionStatus.active));
      return;
    }
    try {
      await Purchases.setLogLevel(LogLevel.debug);

      late PurchasesConfiguration configuration;
      if (Platform.isAndroid) {
        // Paywall RevenueCat selalu Bahasa Indonesia, apa pun bahasa perangkat,
        // agar ketentuan langganan tidak tampil setengah diterjemahkan.
        configuration = PurchasesConfiguration(revenueCatGoogleApiKey)
          ..preferredUILocaleOverride = 'id_ID';
      }
      // Hanya Android sesuai kebutuhan
      if (Platform.isAndroid) {
        await Purchases.configure(configuration);
      }

      // Listen to CustomerInfo updates (purchase, restore, etc.)
      Purchases.addCustomerInfoUpdateListener(_onCustomerInfoUpdated);

      // Initial status check
      await checkStatus();
    } catch (e) {
      if (kDebugMode) print('RevenueCat init error: $e');
      // Jika gagal init (misal di emulator tanpa Play Store),
      // set ke inactive agar app tetap bisa berjalan
      emit(const SubscriptionState(status: SubscriptionStatus.inactive));
    }
  }

  // Kept as a field so close() can unregister it: purchases_flutter holds
  // listeners in a static list, and an update reaching a closed cubit would
  // throw and stop the remaining listeners from being called.
  late final CustomerInfoUpdateListener _onCustomerInfoUpdated =
      _updateStatusFromCustomerInfo;

  @override
  Future<void> close() {
    Purchases.removeCustomerInfoUpdateListener(_onCustomerInfoUpdated);
    return super.close();
  }

  /// Check current subscription status from RevenueCat.
  Future<void> checkStatus() async {
    if (kIsWeb) return;
    try {
      final customerInfo = await Purchases.getCustomerInfo();
      _updateStatusFromCustomerInfo(customerInfo);
    } catch (e) {
      if (kDebugMode) print('RevenueCat checkStatus error: $e');
      // A failed re-check (e.g. offline) must not take Premium away from a
      // user already known to be Premium; only an unknown status falls back
      // to free.
      if (!state.isPremium) {
        emit(const SubscriptionState(status: SubscriptionStatus.inactive));
      }
    }
  }

  /// Update state based on CustomerInfo entitlements.
  void _updateStatusFromCustomerInfo(CustomerInfo customerInfo) {
    final isActive =
        customerInfo.entitlements.all[entitlementId]?.isActive ?? false;

    emit(SubscriptionState(
      status:
          isActive ? SubscriptionStatus.active : SubscriptionStatus.inactive,
    ));
  }

  /// Restore purchases and re-check status.
  Future<bool> restorePurchases() async {
    if (kIsWeb) return true;
    final previous = state;
    try {
      emit(state.copyWith(status: SubscriptionStatus.loading));
      final customerInfo = await Purchases.restorePurchases();
      _updateStatusFromCustomerInfo(customerInfo);
      return state.isPremium;
    } catch (e) {
      if (kDebugMode) print('RevenueCat restore error: $e');
      // A failed restore keeps the status the user had before, so a Premium
      // user is not downgraded by a network error.
      emit(previous.status == SubscriptionStatus.loading
          ? const SubscriptionState(status: SubscriptionStatus.inactive)
          : previous);
      return previous.isPremium;
    }
  }

  /// Show RevenueCat's native paywall UI.
  /// Returns true if purchase was made successfully.
  Future<bool> showPaywall() async {
    if (kIsWeb) return true;
    try {
      final result = await RevenueCatUI.presentPaywallIfNeeded(entitlementId);
      if (kDebugMode) print('Paywall result: $result');

      // Re-check status after paywall interaction
      await checkStatus();
      return state.isPremium;
    } catch (e) {
      if (kDebugMode) print('RevenueCat paywall error: $e');
      return false;
    }
  }
}
