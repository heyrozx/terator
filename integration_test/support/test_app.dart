// Shared harness for the integration tests. The tests run headless on
// flutter-tester, where no native plugin exists, so every plugin the app
// touches is replaced here:
// - sqflite: sqflite_common_ffi on the host's libsqlite3, real SQL, fresh
//   database file per test;
// - SharedPreferences: in-memory mock store;
// - RevenueCat: a fake backend on the `purchases_flutter` /
//   `purchases_ui_flutter` channels, so the real SubscriptionCubit runs and
//   premium is decided by the entitlement it reads (see [FakeRevenueCat]);
// - google_mobile_ads, html-to-pdf, path_provider, package_info,
//   url_launcher, fluttertoast, share: fakes or method-channel mocks.
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:terator/data/letter_categories.dart';
import 'package:terator/data/letter_data.dart';
import 'package:terator/main.dart';
import 'package:terator/persentations/home/screens/home_screen.dart';
import 'package:terator/persentations/letters/screens/letter_detail_screen.dart';
import 'package:terator/repositories/account_repository.dart';
import 'package:terator/repositories/letter_repository.dart';
import 'package:url_launcher_platform_interface/method_channel_url_launcher.dart';
import 'package:url_launcher_platform_interface/url_launcher_platform_interface.dart';

import '../../test/support/revenuecat_fake.dart';

const String dbFileName = 'surat_generator.db';

/// Root of the fake file system the path_provider mock hands out.
late Directory sandboxDir;

/// Every method call that reached a mocked channel, newest last.
final List<MethodCall> channelLog = [];

/// Calls made on [channel] (by channel name) and [method].
List<MethodCall> callsTo(String method) =>
    channelLog.where((c) => c.method == method).toList();

/// Fake RevenueCat backend. [premium] is the entitlement state
/// `getCustomerInfo` reports; [paywallResult] is what the native paywall
/// returns (`PURCHASED` also flips [premium] on, like a real purchase).
class FakeRevenueCat {
  static bool premium = false;
  static String paywallResult = 'CANCELLED';

  /// While set, `getCustomerInfo` waits for it (store still answering).
  static Completer<void>? holdCustomerInfo;

  static void reset({bool premium = false}) {
    FakeRevenueCat.premium = premium;
    paywallResult = 'CANCELLED';
    holdCustomerInfo = null;
  }

  /// The SDK pushing a CustomerInfo update (purchase finished elsewhere,
  /// subscription renewed or expired) while the app runs.
  static Future<void> push(WidgetTester tester, {required bool premium}) async {
    FakeRevenueCat.premium = premium;
    await tester.runAsync(() => TestDefaultBinaryMessengerBinding
        .instance.defaultBinaryMessenger
        .handlePlatformMessage(
            'purchases_flutter',
            const StandardMethodCodec().encodeMethodCall(MethodCall(
                'Purchases-CustomerInfoUpdated',
                customerInfoJson(premium: premium))),
            (_) {}));
    await settle(tester);
  }

  static Map<String, dynamic> customerInfo() =>
      customerInfoJson(premium: premium);
}

IntegrationTestWidgetsFlutterBinding initHarness() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  // A tap that lands on another widget (e.g. a snackbar over a button) must
  // fail the test instead of silently doing nothing.
  WidgetController.hitTestWarningShouldBeFatal = true;
  setUpAll(() async {
    await initializeDateFormatting('id_ID', null);
    sqfliteFfiInit();
    // `appDatabaseFactory` (lib/core/platform/db_factory_io.dart) reads this
    // global getter, so the app opens its database through FFI.
    databaseFactory = databaseFactoryFfi;
    sandboxDir = await Directory.systemTemp.createTemp('terator_itest_');
  });
  tearDownAll(() async {
    if (await sandboxDir.exists()) await sandboxDir.delete(recursive: true);
  });
  return binding;
}

String get documentsPath => '${sandboxDir.path}/documents';
String get tempPath => '${sandboxDir.path}/tmp';

/// Fresh state for one test: empty database, preferences, channel log.
Future<void> resetState({
  Map<String, Object> prefs = const {},
  bool premium = false,
}) async {
  channelLog.clear();
  FakeRevenueCat.reset(premium: premium);
  SharedPreferences.setMockInitialValues(prefs);
  await Directory(documentsPath).create(recursive: true);
  await Directory(tempPath).create(recursive: true);
  // Closes the open handle (sqflite keeps one instance per path) and
  // removes the file, so onCreate runs again on the next open.
  await databaseFactory.deleteDatabase('$documentsPath/$dbFileName');
  _installChannelMocks();
}

void _mock(String channel, Future<Object?> Function(MethodCall call) handler,
    {MethodCodec codec = const StandardMethodCodec()}) {
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(MethodChannel(channel, codec), (call) {
    channelLog.add(call);
    return handler(call);
  });
}

/// The integration-test build registers the Linux path_provider (XDG
/// directories), which has no documents folder here; this one hands out
/// folders inside [sandboxDir].
class _SandboxPathProvider extends PathProviderPlatform {
  @override
  Future<String?> getTemporaryPath() async => tempPath;
  @override
  Future<String?> getApplicationDocumentsPath() async => documentsPath;
  @override
  Future<String?> getApplicationSupportPath() async => documentsPath;
  @override
  Future<String?> getExternalStoragePath() async => documentsPath;
}

void _installChannelMocks() {
  PathProviderPlatform.instance = _SandboxPathProvider();
  // Linux registers its own url_launcher; route launches to the channel mock
  // below so tests can check which URL was opened.
  UrlLauncherPlatform.instance = MethodChannelUrlLauncher();
  PackageInfo.setMockInitialValues(
    appName: 'Terator',
    packageName: 'com.caraguna.terator',
    version: '1.7.2',
    buildNumber: '19',
    buildSignature: '',
  );

  _mock('purchases_flutter', (call) async {
    switch (call.method) {
      case 'getCustomerInfo':
        await FakeRevenueCat.holdCustomerInfo?.future;
        return FakeRevenueCat.customerInfo();
      case 'restorePurchases':
        return FakeRevenueCat.customerInfo();
      default:
        return null;
    }
  });

  _mock('purchases_ui_flutter', (call) async {
    if (call.method == 'presentPaywallIfNeeded') {
      if (FakeRevenueCat.paywallResult == 'PURCHASED') {
        FakeRevenueCat.premium = true;
      }
      return FakeRevenueCat.paywallResult;
    }
    return null;
  });

  // Banner ads never load: every call succeeds with null but no onAdLoaded
  // event arrives, so BannerAdWidgetUI stays an empty box. The plugin encodes
  // its arguments with its own AdMessageCodec (not exported), so the raw
  // message is answered without decoding it; a null success envelope is the
  // same in every StandardMessageCodec subclass.
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMessageHandler('plugins.flutter.io/google_mobile_ads',
          (message) async {
    channelLog.add(const MethodCall('google_mobile_ads'));
    return const StandardMethodCodec().encodeSuccessEnvelope(null);
  });

  // No WebView on the host: the converter fails as it does when the native
  // side returns no file, so previews show their error state.
  _mock('flutter_native_html_to_pdf', (call) async {
    throw PlatformException(
        code: 'UNAVAILABLE', message: 'No WebView in flutter-tester');
  });

  _mock('plugins.flutter.io/url_launcher', (call) async {
    if (call.method == 'canLaunch') return true;
    if (call.method == 'launch') return true;
    return null;
  });

  _mock('PonnamKarthik/fluttertoast', (call) async => true);
  _mock('dev.fluttercommunity.plus/share', (call) async => null);
}

/// Builds the real app root, as `main()` does after its plugin setup.
/// Phone-sized surface (393x851 logical px, a common Android size).
Future<void> pumpApp(WidgetTester tester, {bool showOnboarding = false}) async {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 2.75;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MyApp(showOnboarding: showOnboarding));
  await settle(tester);
}

/// pumpAndSettle that also waits for real asynchronous work (FFI database
/// isolate, channel replies), which schedules no frames while pending.
Future<void> settle(WidgetTester tester,
    {Duration wait = const Duration(milliseconds: 250)}) async {
  for (var i = 0; i < 3; i++) {
    await tester.runAsync(() => Future<void>.delayed(wait ~/ 3));
    await tester.pumpAndSettle();
  }
}

/// Pumps until [finder] matches at least one widget, failing after
/// [timeout]. Use for UI that waits on the database.
Future<void> pumpUntilFound(WidgetTester tester, Finder finder,
    {Duration timeout = const Duration(seconds: 10)}) async {
  final end = DateTime.now().add(timeout);
  while (finder.evaluate().isEmpty) {
    if (DateTime.now().isAfter(end)) {
      fail('Timed out waiting for $finder');
    }
    await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pump(const Duration(milliseconds: 50));
  }
  await tester.pumpAndSettle();
}

/// Pumps until [finder] matches nothing.
Future<void> pumpUntilGone(WidgetTester tester, Finder finder,
    {Duration timeout = const Duration(seconds: 10)}) async {
  final end = DateTime.now().add(timeout);
  while (finder.evaluate().isNotEmpty) {
    if (DateTime.now().isAfter(end)) {
      fail('Timed out waiting for $finder to disappear');
    }
    await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pump(const Duration(milliseconds: 50));
  }
  await tester.pumpAndSettle();
}

/// Removes visible snackbars (they float over bottom bars for 3s).
Future<void> clearSnackBars(WidgetTester tester) async {
  for (final state in tester.stateList<ScaffoldMessengerState>(
      find.byType(ScaffoldMessenger))) {
    state.clearSnackBars();
  }
  await tester.pumpAndSettle();
}

/// Taps [finder] after clearing snackbars and scrolling it into view, then
/// settles.
Future<void> tapOn(WidgetTester tester, Finder finder) async {
  await clearSnackBars(tester);
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await settle(tester);
}

/// Taps a bottom-nav tab by its tooltip / semantics label.
Future<void> openTab(WidgetTester tester, String label) async {
  await clearSnackBars(tester);
  await tester.tap(find.byTooltip(label));
  await settle(tester);
}

/// Text field whose label is [label] (required fields carry " *").
Finder fieldLabeled(String label) =>
    find.ancestor(of: find.text(label), matching: find.byType(TextField));

/// Text field whose hint is [hint] (search boxes have no label).
Finder fieldLabeledHint(String hint) => find.byWidgetPredicate(
    (w) => w is TextField && w.decoration?.hintText == hint);

// ─── Seed data ───

const Map<String, Object?> sampleAccount = {
  'name': 'Siti Rahmawati',
  'position': 'Staf Administrasi',
  'address': 'Jl. Kenanga No. 5, Sidoarjo',
  'place_and_date_of_birth': 'Sidoarjo, 12 Mei 1998',
  'gender': 'Perempuan',
  'religion': 'Islam',
  'telephone': '0812-3456-7890',
  'email': 'siti.rahma@gmail.com',
  'letter_city_written': 'Sidoarjo',
};

/// Inserts accounts through the app's repository; returns their ids.
Future<List<int>> seedAccounts(WidgetTester tester,
    List<Map<String, Object?>> rows) async {
  final ids = <int>[];
  await tester.runAsync(() async {
    for (final (i, row) in rows.indexed) {
      // Distinct updated_at keeps the list order (newest first) stable.
      final ts = '2026-12-0${i + 1} 09:00:00';
      ids.add(await AccountRepository()
          .insert({...row, 'created_at': ts, 'updated_at': ts}));
    }
  });
  return ids;
}

/// Inserts saved letters through the app's repository.
/// Each row: name (template title), title (file name), created_at.
Future<void> seedLetters(WidgetTester tester,
    List<({String name, String title, String createdAt, String html})>
        rows) async {
  await tester.runAsync(() async {
    for (final r in rows) {
      await LetterRepository().insert({
        'account_id': 1,
        'name': r.name,
        'title': r.title,
        'html': r.html,
        'with_signature': 0,
        'created_at': r.createdAt,
        'updated_at': r.createdAt,
      });
    }
  });
}

/// Reads all rows of [table] straight from the database file.
Future<List<Map<String, Object?>>> queryTable(
    WidgetTester tester, String table) async {
  final rows = await tester.runAsync(() async {
    final db = await databaseFactory.openDatabase('$documentsPath/$dbFileName');
    return db.query(table);
  });
  return rows!;
}

/// Raw SharedPreferences value, read the way the app reads it.
Future<Object?> prefValue(WidgetTester tester, String key) async {
  return tester.runAsync<Object?>(() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.get(key);
  });
}

/// The bottom sheet opened by `PremiumGate.show`.
final Finder premiumGateSheet = find.text('Buka fitur Premium');

/// Closes a modal bottom sheet by tapping the barrier above it.
Future<void> dismissSheet(WidgetTester tester) async {
  await tester.tapAt(const Offset(20, 20));
  await settle(tester);
}

/// Unhandled MissingPluginException means a plugin the app touched is not
/// mocked; [expectNoMissingPlugin] makes such a test fail loudly.
void expectNoMissingPlugin(WidgetTester tester) {
  final error = tester.takeException();
  expect(error, isNull, reason: 'Unexpected exception: $error');
}

/// Fills the required fields of the Akun Surat form (create or update
/// screen) and saves with [saveLabel].
Future<void> fillAndSaveAccountForm(
  WidgetTester tester, {
  required String name,
  String placeAndDateOfBirth = 'Sidoarjo, 12 Mei 1998',
  String gender = 'Perempuan',
  String telephone = '0812-3456-7890',
  String city = 'Sidoarjo',
  String saveLabel = 'Simpan akun',
}) async {
  await tester.tap(find.text('Data diri'));
  await settle(tester);
  await tester.enterText(fieldLabeled('Nama lengkap *'), name);
  await tester.enterText(
      fieldLabeled('Tempat, tanggal lahir *'), placeAndDateOfBirth);
  await tester.enterText(fieldLabeled('Jenis kelamin *'), gender);
  await tester.tap(find.text('Kontak & alamat'));
  await settle(tester);
  await tester.enterText(fieldLabeled('Nomor telepon *'), telephone);
  await tester.enterText(fieldLabeled('Kota tempat menulis surat *'), city);
  await tester.testTextInput.receiveAction(TextInputAction.done);
  await tapOn(tester, find.text(saveLabel));
}

// ─── Template registry lookups (never hardcode the template count) ───

List<Map<String, dynamic>> get categories => LetterData.listLetters();

List<Map<String, dynamic>> get allTemplates => [
      for (final c in categories)
        for (final l in c['letters'] as List) Map<String, dynamic>.from(l),
    ];

bool isPremiumTemplate(String key) => premiumLetterMap[key] == true;

String templateTitle(String key) =>
    allTemplates.firstWhere((l) => l['key'] == key)['title'] as String;

/// Index in `listLetters()` of the category holding [key].
int categoryIndexOf(String key) => categories.indexWhere(
    (c) => (c['letters'] as List).any((l) => l['key'] == key));

/// Beranda label of the category holding [key].
String categoryLabelOf(String key) => letterCategories.firstWhere(
    (c) => c['index'] == categoryIndexOf(key))['label'] as String;

/// From Beranda: opens [key]'s category, then the template's detail screen.
Future<void> openTemplateFromBeranda(WidgetTester tester, String key) async {
  await tapOn(tester, find.text(categoryLabelOf(key)));
  expect(find.text(categories[categoryIndexOf(key)]['title']), findsOneWidget);
  await tapOn(tester, find.text(templateTitle(key)));
  expect(find.byType(LetterDetailScreen), findsOneWidget);
}

/// Scrolls the first scrollable inside [screen] until [finder] is built and
/// visible (lazily built lists do not contain off-screen rows).
Future<void> scrollToFind(WidgetTester tester, Finder finder,
    {required Type screen, bool up = false}) async {
  await tester.scrollUntilVisible(finder, up ? -200 : 200,
      scrollable: find
          .descendant(of: find.byType(screen), matching: find.byType(Scrollable))
          .first);
  await tester.pumpAndSettle();
}

/// Scrolls Beranda to its last row, so every section above has been built
/// (an absent section is then really absent, not just not built yet).
Future<void> scrollBerandaToEnd(WidgetTester tester) =>
    scrollToFind(tester, find.text('Tonton tutorial'), screen: HomeScreen);
