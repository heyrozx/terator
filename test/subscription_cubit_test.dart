// SubscriptionCubit against a fake RevenueCat native side: the
// `purchases_flutter` and `purchases_ui_flutter` method channels are
// answered here, so the real purchases_flutter Dart code (CustomerInfo
// parsing, entitlement lookup) runs. Purchases.configure is Android-only in
// the cubit and is skipped on the test host.
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:terator/core/constants.dart';
import 'package:terator/persentations/subscription/cubit/subscription_cubit.dart';

import 'support/revenuecat_fake.dart';

/// What the fake native SDK answers. A null response throws
/// PlatformException, like a store/network error.
bool? _customerInfo;
bool? _restore;
String? _paywall;
bool _purchaseActivates = false;
final List<String> _calls = [];

void _install() {
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  messenger.setMockMethodCallHandler(const MethodChannel('purchases_flutter'),
      (call) async {
    _calls.add(call.method);
    Map<String, dynamic> answer(bool? premium) {
      if (premium == null) {
        throw PlatformException(code: 'NETWORK_ERROR', message: 'offline');
      }
      return customerInfoJson(premium: premium);
    }

    switch (call.method) {
      case 'getCustomerInfo':
        return answer(_customerInfo);
      case 'restorePurchases':
        return answer(_restore);
      default:
        return null;
    }
  });
  messenger.setMockMethodCallHandler(
      const MethodChannel('purchases_ui_flutter'), (call) async {
    _calls.add(call.method);
    if (call.method != 'presentPaywallIfNeeded') return null;
    expect((call.arguments as Map)['requiredEntitlementIdentifier'],
        entitlementId);
    if (_paywall == null) {
      throw PlatformException(code: 'ERROR', message: 'paywall failed');
    }
    if (_purchaseActivates) _customerInfo = true;
    return _paywall;
  });
}

/// Simulates the SDK pushing a CustomerInfo update (e.g. a purchase
/// finished in the background).
Future<void> _pushCustomerInfo({required bool premium}) async {
  const codec = StandardMethodCodec();
  await TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .handlePlatformMessage(
    'purchases_flutter',
    codec.encodeMethodCall(MethodCall('Purchases-CustomerInfoUpdated',
        customerInfoJson(premium: premium))),
    (_) {},
  );
}

Future<SubscriptionCubit> _initialized({required bool? premium}) async {
  _customerInfo = premium;
  final cubit = SubscriptionCubit();
  await cubit.init();
  return cubit;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    _customerInfo = false;
    _restore = false;
    _paywall = 'CANCELLED';
    _purchaseActivates = false;
    _calls.clear();
    _install();
  });

  test('starts in loading, so nothing premium-gated flashes', () {
    expect(SubscriptionCubit().state.status, SubscriptionStatus.loading);
    expect(SubscriptionCubit().state.isPremium, isFalse);
  });

  test('active "Terator Premium" entitlement → premium', () async {
    final cubit = await _initialized(premium: true);
    expect(cubit.state.status, SubscriptionStatus.active);
    expect(cubit.state.isPremium, isTrue);
    expect(_calls, containsAllInOrder(['setLogLevel', 'getCustomerInfo']));
  });

  test('inactive entitlement → free', () async {
    final cubit = await _initialized(premium: false);
    expect(cubit.state.status, SubscriptionStatus.inactive);
    expect(cubit.state.isPremium, isFalse);
  });

  test('status unknown and the store unreachable → free, not stuck loading',
      () async {
    final cubit = await _initialized(premium: null);
    expect(cubit.state.status, SubscriptionStatus.inactive);
  });

  test('a failed re-check keeps a premium user premium', () async {
    final cubit = await _initialized(premium: true);
    _customerInfo = null;
    await cubit.checkStatus();
    expect(cubit.state.isPremium, isTrue);
  });

  test('a re-check that finds the subscription ended → free', () async {
    final cubit = await _initialized(premium: true);
    _customerInfo = false;
    await cubit.checkStatus();
    expect(cubit.state.isPremium, isFalse);
  });

  group('restorePurchases', () {
    test('success with an active entitlement → premium, returns true',
        () async {
      final cubit = await _initialized(premium: false);
      _restore = true;
      expect(await cubit.restorePurchases(), isTrue);
      expect(cubit.state.status, SubscriptionStatus.active);
    });

    test('nothing to restore → free, returns false', () async {
      final cubit = await _initialized(premium: false);
      _restore = false;
      expect(await cubit.restorePurchases(), isFalse);
      expect(cubit.state.status, SubscriptionStatus.inactive);
    });

    test('error while premium → stays premium, returns true', () async {
      final cubit = await _initialized(premium: true);
      _restore = null;
      expect(await cubit.restorePurchases(), isTrue);
      expect(cubit.state.status, SubscriptionStatus.active);
    });

    test('error while free → stays free, returns false', () async {
      final cubit = await _initialized(premium: false);
      _restore = null;
      expect(await cubit.restorePurchases(), isFalse);
      expect(cubit.state.status, SubscriptionStatus.inactive);
    });

    test('error before the status was known → free, not stuck loading',
        () async {
      final cubit = SubscriptionCubit();
      _restore = null;
      expect(await cubit.restorePurchases(), isFalse);
      expect(cubit.state.status, SubscriptionStatus.inactive);
    });

    test('reports loading while the store answers', () async {
      final cubit = await _initialized(premium: false);
      _restore = true;
      final states = <SubscriptionStatus>[];
      final sub = cubit.stream.listen((s) => states.add(s.status));
      await cubit.restorePurchases();
      await Future<void>.delayed(Duration.zero);
      await sub.cancel();
      expect(states,
          [SubscriptionStatus.loading, SubscriptionStatus.active]);
    });
  });

  group('showPaywall', () {
    test('purchase in the paywall → re-checked, premium, true', () async {
      final cubit = await _initialized(premium: false);
      _paywall = 'PURCHASED';
      _purchaseActivates = true;
      expect(await cubit.showPaywall(), isTrue);
      expect(cubit.state.isPremium, isTrue);
      expect(_calls.where((c) => c == 'getCustomerInfo'), hasLength(2));
    });

    test('cancelled → still free, false', () async {
      final cubit = await _initialized(premium: false);
      _paywall = 'CANCELLED';
      expect(await cubit.showPaywall(), isFalse);
      expect(cubit.state.isPremium, isFalse);
    });

    test('result is taken from the entitlement, not the paywall result',
        () async {
      // E.g. RESTORED inside the paywall, or a purchase still pending.
      final cubit = await _initialized(premium: false);
      _paywall = 'PURCHASED';
      _purchaseActivates = false;
      expect(await cubit.showPaywall(), isFalse);
      expect(cubit.state.isPremium, isFalse);
    });

    test('paywall error → false, status unchanged', () async {
      final cubit = await _initialized(premium: false);
      _paywall = null;
      expect(await cubit.showPaywall(), isFalse);
      expect(cubit.state.status, SubscriptionStatus.inactive);
    });

    test('already premium: paywall not needed, true', () async {
      final cubit = await _initialized(premium: true);
      _paywall = 'NOT_PRESENTED';
      expect(await cubit.showPaywall(), isTrue);
    });
  });

  test('a CustomerInfo update pushed by the SDK switches the status',
      () async {
    final cubit = await _initialized(premium: false);
    await _pushCustomerInfo(premium: true);
    expect(cubit.state.isPremium, isTrue);
    await _pushCustomerInfo(premium: false);
    expect(cubit.state.isPremium, isFalse);
  });

  test('a closed cubit no longer listens to SDK updates', () async {
    final closed = await _initialized(premium: false);
    await closed.close();
    final open = await _initialized(premium: false);
    // Would throw "Cannot emit new states after calling close" and stop
    // before reaching `open` if the closed cubit were still registered.
    await _pushCustomerInfo(premium: true);
    expect(open.state.isPremium, isTrue);
    await open.close();
    // The SDK replays the last update to new listeners; leave it at free.
    await _pushCustomerInfo(premium: false);
  });
}
