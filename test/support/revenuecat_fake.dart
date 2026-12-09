// RevenueCat CustomerInfo as the native SDK sends it over the
// `purchases_flutter` channel (the shape `CustomerInfo.fromJson` reads).
import 'package:terator/core/constants.dart';

Map<String, dynamic> customerInfoJson({required bool premium}) {
  final entitlement = {
    'identifier': entitlementId,
    'isActive': premium,
    'willRenew': premium,
    'latestPurchaseDate': '2026-12-01T00:00:00Z',
    'originalPurchaseDate': '2026-12-01T00:00:00Z',
    'productIdentifier': 'terator_premium_monthly',
    'isSandbox': true,
    'ownershipType': 'PURCHASED',
    'store': 'PLAY_STORE',
    'periodType': 'NORMAL',
    'verification': 'NOT_REQUESTED',
  };
  return {
    'entitlements': {
      'all': {entitlementId: entitlement},
      'active': premium ? {entitlementId: entitlement} : <String, dynamic>{},
      'verification': 'NOT_REQUESTED',
    },
    'allPurchaseDates': <String, dynamic>{},
    'activeSubscriptions': premium ? ['terator_premium_monthly'] : [],
    'allPurchasedProductIdentifiers': [],
    'nonSubscriptionTransactions': [],
    'firstSeen': '2026-12-01T00:00:00Z',
    'originalAppUserId': 'test-user',
    'allExpirationDates': <String, dynamic>{},
    'requestDate': '2026-12-09T00:00:00Z',
  };
}
