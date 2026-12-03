import 'dart:async';
import 'dart:convert';

import 'package:balnana/app.dart';
import 'package:balnana/core/group_keys.dart';
import 'package:balnana/core/money.dart';
import 'package:balnana/core/offline_cache.dart';
import 'package:balnana/core/prefs.dart';
import 'package:balnana/core/push.dart';
import 'package:balnana/core/router.dart';
import 'package:balnana/core/server.dart';
import 'package:balnana/core/session.dart';
import 'package:balnana/core/settings.dart';
import 'package:balnana/data/api.dart' show ApiException, PushSubscription, deviceTimeZone;
import 'package:balnana/data/home_group.dart';
import 'package:balnana/data/known_groups.dart';
import 'package:balnana/data/live.dart';
import 'package:balnana/data/models.dart';
import 'package:balnana/data/providers.dart';
import 'package:balnana/features/expense/expense_editor_page.dart';
import 'package:balnana/features/expense/receipt.dart';
import 'package:balnana/features/group/group_page.dart';
import 'package:balnana/features/group/group_settings_page.dart';
import 'package:balnana/features/group/pending_tile.dart';
import 'package:balnana/features/group/reminder.dart';
import 'package:balnana/features/group/share_sheet.dart';
import 'package:balnana/features/groups/group_switcher.dart';
import 'package:balnana/l10n/app_localizations.dart';
import 'package:balnana/ui/colors.dart';
import 'package:balnana/ui/widgets/usage_tile.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show DatabaseConnection;
import 'package:drift/native.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker_platform_interface/image_picker_platform_interface.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _server = 'https://split.example.com';

Group _group(String name) => Group(
  token: 'tok',
  name: name,
  currency: 'USD',
  minorDigits: 2,
  createdAt: DateTime.utc(2026),
  members: [
    Member(id: 'a', name: 'Ana', balance: BigInt.zero),
    Member(id: 'b', name: 'Ben', balance: BigInt.zero),
  ],
);

/// Ana, Ben and Person 3 to Person [count].
Group _sized(int count) => Group(
  token: 'tok',
  name: 'Retreat',
  currency: 'USD',
  minorDigits: 2,
  createdAt: DateTime.utc(2026),
  members: [
    Member(id: 'a', name: 'Ana', balance: BigInt.from(-100)),
    Member(id: 'b', name: 'Ben', balance: BigInt.from(100)),
    for (var i = 3; i <= count; i++) Member(id: 'p$i', name: 'Person $i', balance: BigInt.zero),
  ],
);

Expense _expense(int version, String title, {bool hasReceipt = false}) => Expense(
  id: 'e1',
  kind: ExpenseKind.expense,
  title: title,
  amount: BigInt.from(1000),
  occurredAt: DateTime.utc(2026, 1, 2),
  splitMethod: SplitMethod.equal,
  payers: [ExpensePart('a', BigInt.from(1000))],
  splits: [ExpensePart('a', BigInt.from(500)), ExpensePart('b', BigInt.from(500))],
  createdAt: DateTime.utc(2026, 1, 2),
  updatedAt: DateTime.utc(2026, 1, 2),
  version: version,
  hasReceipt: hasReceipt,
);

Map<String, Object?> _expenseJson(String id) => {
  'id': id,
  'kind': 'expense',
  'title': 'Item $id',
  'amount': '10.00',
  'occurredAt': '2026-01-02T10:00:00Z',
  'splitMethod': 'equal',
  'payers': [
    {'memberId': 'a', 'amount': '10.00'},
  ],
  'splits': [
    {'memberId': 'a', 'amount': '5.00'},
    {'memberId': 'b', 'amount': '5.00'},
  ],
  'createdAt': '2026-01-02T10:00:00Z',
  'updatedAt': '2026-01-02T10:00:00Z',
  'version': 1,
};

/// Answers expense pages: the first holds one expense and points to a second,
/// which fails until [failing] is turned off.
class _Pages implements HttpClientAdapter {
  var failing = true;
  var secondPage = 0;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    // Not expect: a reload asks for this inside pumpAndSettle's guard.
    if (options.uri.path != '/api/v1/g/tok/expenses') throw StateError(options.uri.path);
    ResponseBody reply(Object body, int status) => ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        'content-type': ['application/json'],
      },
    );
    if (options.queryParameters['cursor'] == null) {
      return reply({
        'items': [_expenseJson('e1')],
        'nextCursor': 'page2',
      }, 200);
    }
    secondPage++;
    if (failing) return reply({'code': 'internal', 'message': 'boom'}, 500);
    return reply({
      'items': [_expenseJson('e2')],
      'nextCursor': null,
    }, 200);
  }

  @override
  void close({bool force = false}) {}
}

/// Answers expense pages with whatever matches the search, and keeps every
/// query asked.
class _Search implements HttpClientAdapter {
  final queries = <Map<String, dynamic>>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    expect(options.uri.path, '/api/v1/g/tok/expenses');
    queries.add(options.queryParameters);
    final q = options.queryParameters['q'] as String?;
    final items = [
      for (final id in ['e1', 'e2'])
        if (q == null || 'Item $id'.toLowerCase().contains(q.toLowerCase())) _expenseJson(id),
    ];
    return ResponseBody.fromString(
      jsonEncode({'items': items, 'nextCursor': null}),
      200,
      headers: {
        'content-type': ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

/// Answers the CSV export of group `tok` and keeps the time zone it was asked in.
class _Export implements HttpClientAdapter {
  Object? utcOffset;
  Object? timeZone;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    expect(options.uri.path, '/api/v1/g/tok/export.csv');
    utcOffset = options.queryParameters['utcOffset'];
    timeZone = options.queryParameters['timeZone'];
    return ResponseBody.fromBytes(
      utf8.encode('Date,Title\n'),
      200,
      headers: {
        'content-type': ['text/csv'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

/// A picture of one transparent pixel.
final _png = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==',
);

/// Answers what the expense editor asks about receipts of `e1`, and keeps
/// every request as "METHOD path content-type".
class _Receipts implements HttpClientAdapter {
  final requests = <String>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final path = options.uri.path;
    final body = requestStream == null ? <int>[] : await requestStream.expand((b) => b).toList();
    // The group page below the editor lists expenses whenever it likes.
    if (path != '/api/v1/g/tok/expenses') {
      requests.add('${options.method} $path${body.isEmpty ? '' : ' ${options.contentType} ${body.length}'}');
    }
    ResponseBody json(Object data) => ResponseBody.fromString(
      jsonEncode(data),
      200,
      headers: {
        'content-type': ['application/json'],
      },
    );
    return switch ((options.method, path)) {
      ('GET', '/api/v1/g/tok/expenses/e1/receipt') => ResponseBody.fromBytes(
        _png,
        200,
        headers: {
          'content-type': ['image/jpeg'],
        },
      ),
      ('PUT', '/api/v1/g/tok/expenses/e1/receipt') => json({..._expenseJson('e1'), 'hasReceipt': true}),
      ('DELETE', '/api/v1/g/tok/expenses/e1/receipt') => ResponseBody.fromString('', 204),
      ('GET', '/api/v1/g/tok/expenses') => json({'items': <Object>[], 'nextCursor': null}),
      _ => ResponseBody.fromString(
        '{"code":"not_found"}',
        404,
        headers: {
          'content-type': ['application/json'],
        },
      ),
    };
  }

  @override
  void close({bool force = false}) {}
}

/// Hands over [_png] for every photo asked for, and keeps where it was asked from.
class _Camera extends ImagePickerPlatform {
  final sources = <ImageSource>[];

  @override
  Future<XFile?> getImageFromSource({
    required ImageSource source,
    ImagePickerOptions options = const ImagePickerOptions(),
  }) async {
    sources.add(source);
    return XFile.fromData(_png, name: 'receipt.png');
  }
}

/// Keeps what would have been saved.
class _Saver extends FilePickerPlatform {
  final saved = <(String, String, String)>[];

  @override
  Future<Uri?> saveFile({
    required String fileName,
    required Uint8List bytes,
    required String mimeType,
    String? dialogTitle,
    String? initialDirectory,
    Function(FilePickerStatus)? onFileSaving,
    WindowsOptions windowsOptions = const WindowsOptions(),
    LinuxOptions linuxOptions = const LinuxOptions(),
    WebOptions webOptions = const WebOptions(),
  }) async {
    saved.add((fileName, utf8.decode(bytes), mimeType));
    return Uri.parse('content://saved/$fileName');
  }
}

/// Answers group `tok` with [group], and with no expenses.
class _GroupServer implements HttpClientAdapter {
  _GroupServer(this.group);

  /// What asking for the group gets next.
  Future<ResponseBody> Function() group;
  final asked = <String>[];

  static ResponseBody reply(Object body, int status) => ResponseBody.fromString(
    jsonEncode(body),
    status,
    headers: {
      'content-type': ['application/json'],
    },
  );

  static ResponseBody named(String name) => reply({
    'token': 'tok',
    'name': name,
    'currency': 'USD',
    'minorDigits': 2,
    'createdAt': '2026-01-01T00:00:00Z',
    'members': [
      {'id': 'a', 'name': 'Ana', 'balance': '0.00'},
    ],
  }, 200);

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    asked.add(options.uri.path);
    return switch (options.uri.path) {
      '/api/v1/g/tok' => group(),
      '/api/v1/g/tok/expenses' => reply({'items': [], 'nextCursor': null}, 200),
      _ => reply({'code': 'not_found', 'message': 'no'}, 404),
    };
  }

  @override
  void close({bool force = false}) {}
}

/// Delivers each tapped notification of [taps].
class _Taps implements PushService {
  final taps = StreamController<PushTarget>.broadcast();

  @override
  Future<PushSubscription?> subscribe(String server, String vapid) async => null;

  @override
  Stream<void> get changes => const Stream.empty();

  @override
  Future<bool> requestPermission({bool tapped = false}) async => true;

  @override
  Stream<PushTarget> get openedGroups => taps.stream;
}

/// Starts the app in link mode with this device as Ana in group `tok`.
Future<ProviderContainer> _boot(
  WidgetTester tester,
  List<Override> overrides, {
  Balances balances = const Balances(nets: {}, transfers: []),
  ServerInfo info = const ServerInfo(version: '1.0.0', authMode: AuthMode.link, publicUrl: _server),
  Summaries summaries = const Summaries(groups: [], missing: []),
  CacheDb? db,
}) async {
  SharedPreferences.setMockInitialValues({
    'settings.server': _server,
    'groups.known': '[{"server":"$_server","token":"tok","memberId":"a","addedAt":"2026-01-01T00:00:00Z"}]',
  });
  final prefs = await SharedPreferences.getInstance();
  await tester.pumpWidget(
    ProviderScope(
      retry: (retryCount, error) => null,
      overrides: [
        prefsProvider.overrideWithValue(prefs),
        cacheDbProvider.overrideWithValue(db),
        serverInfoProvider.overrideWithValue(AsyncValue.data(info)),
        summariesProvider.overrideWith((ref) async => summaries),
        balancesProvider.overrideWith((ref, token) async => balances),
        ...overrides,
      ],
      child: const BalnanaApp(),
    ),
  );
  await tester.pumpAndSettle();
  return ProviderScope.containerOf(tester.element(find.byType(BalnanaApp)));
}

/// A cache kept in memory, whose streams close at once, so none leaves a
/// timer behind when the widget tree goes.
CacheDb _memoryDb() {
  final db = CacheDb(DatabaseConnection(NativeDatabase.memory(), closeStreamsSynchronously: true));
  addTearDown(db.close);
  return db;
}

Future<void> _go(WidgetTester tester, ProviderContainer container, String path) async {
  container.read(routerProvider).go(path);
  await tester.pumpAndSettle();
}

/// Lists only [items].
class _Listed extends ExpensesNotifier {
  _Listed(super.token, this.items);

  final List<Expense> items;

  @override
  Future<ExpenseList> build() async => ExpenseList(items, null);
}

/// 10.00 that came in to Ben, for Ana and Ben: the importer's reversed roles.
Expense _received(String type) => Expense(
  id: 'r1',
  kind: ExpenseKind.expense,
  transactionType: type,
  title: 'Deposit back',
  amount: BigInt.from(1000),
  occurredAt: DateTime.utc(2026, 1, 2),
  splitMethod: SplitMethod.exact,
  payers: [ExpensePart('a', BigInt.from(500)), ExpensePart('b', BigInt.from(500))],
  splits: [ExpensePart('b', BigInt.from(1000))],
  createdAt: DateTime.utc(2026, 1, 2),
  updatedAt: DateTime.utc(2026, 1, 2),
  version: 1,
);

void main() {
  testWidgets('changing editor URL adopts the target expense', (tester) async {
    String? written;
    final dio = Dio(BaseOptions(baseUrl: '$_server/api/v1'));
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (o, h) {
          if (o.method == 'PUT') {
            written = o.path;
          }
          h.resolve(Response(requestOptions: o, statusCode: 200, data: _expenseJson('e2')));
        },
      ),
    );
    final container = await _boot(tester, [
      apiProvider.overrideWithValue(dio),
      groupProvider.overrideWith((ref, token) async => _group('Trip')),
      expenseProvider.overrideWith((ref, key) async => Expense.fromJson(_expenseJson(key.id), 2)),
      expensesProvider.overrideWith2((token) => _Listed(token, const [])),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ]);
    await _go(tester, container, '/g/tok/expenses/e1/edit');
    expect(find.text('Item e1'), findsWidgets);
    await _go(tester, container, '/g/tok/expenses/e2/edit');
    expect(container.read(routerProvider).routeInformationProvider.value.uri.path, endsWith('e2/edit'));
    final title = find.widgetWithText(TextFormField, 'What was it for?');
    final displayed = tester.widget<TextFormField>(title).controller?.text;
    expect(displayed, 'Item e2');
    await tester.enterText(title, 'Updated title');
    await _go(tester, container, '/g/tok/expenses/e2/edit?from=list');
    expect(tester.widget<TextFormField>(title).controller?.text, 'Updated title');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(written, '/g/tok/expenses/e2');
  });

  testWidgets('link reset keeps a pending draft visible in its group', (tester) async {
    final db = _memoryDb();
    await tester.runAsync(() async {
      await db.addPending(
        server: _server,
        account: '',
        group: 'tok',
        member: 'a',
        path: '/expenses',
        body: {'title': 'Draft after reset'},
        key: 'stable-key',
      );
      final pending = (await db.pending(_server, '')).single;
      await db.parkPending(pending.id, 'bad_request');
    });
    Map<String, Object?> groupJson(String token) => {
      'token': token,
      'name': 'Flat',
      'currency': 'USD',
      'minorDigits': 2,
      'createdAt': '2026-01-01T00:00:00Z',
      'members': [
        {'id': 'a', 'name': 'Ana', 'balance': '0.00'},
        {'id': 'b', 'name': 'Ben', 'balance': '0.00'},
      ],
    };
    final dio = Dio(BaseOptions(baseUrl: '$_server/api/v1'));
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (o, h) {
          h.resolve(Response(requestOptions: o, statusCode: 200, data: groupJson('next')));
        },
      ),
    );
    final container = await _boot(tester, db: db, [
      apiProvider.overrideWithValue(dio),
      groupProvider.overrideWith((ref, token) async => Group.fromJson(groupJson(token))),
      expensesProvider.overrideWith2((token) => _Listed(token, const [])),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ]);
    await _go(tester, container, '/g/tok/settings');
    await tester.scrollUntilVisible(find.text('Reset link'), 100, scrollable: find.byType(Scrollable).first);
    await tester.tap(find.text('Reset link'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reset'));
    await tester.pumpAndSettle();
    final url = container.read(routerProvider).routeInformationProvider.value.uri.path;
    expect(url, '/g/next');
    final pending = (await db.pending(_server, '')).single;
    expect((pending.groupToken, pending.key, pending.error), ('next', 'stable-key', 'bad_request'));
    expect(find.widgetWithText(PendingTile, 'Draft after reset'), findsOneWidget);
  });

  testWidgets('deleting a group returns home without reopening cached group data', (tester) async {
    final dio = Dio(BaseOptions(baseUrl: '$_server/api/v1'))
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (o, h) {
            expect((o.method, o.path), ('DELETE', '/g/tok'));
            h.resolve(Response(requestOptions: o, statusCode: 204));
          },
        ),
      );
    final container = await _boot(tester, [
      apiProvider.overrideWithValue(dio),
      groupProvider.overrideWith((ref, token) async => _group('Flat')),
      expensesProvider.overrideWith2((token) => _Listed(token, const [])),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ]);
    await _go(tester, container, '/g/tok/settings');
    await tester.scrollUntilVisible(
      find.text('Delete group'),
      300,
      scrollable: find
          .descendant(of: find.byType(GroupSettingsPage), matching: find.byType(Scrollable))
          .first,
    );
    await tester.ensureVisible(find.text('Delete group'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete group'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.descendant(of: find.byType(AlertDialog), matching: find.byType(TextField)),
      'Flat',
    );
    await tester.pump();
    await tester.tap(find.descendant(of: find.byType(AlertDialog), matching: find.byType(FilledButton)));
    await tester.pumpAndSettle();
    expect(container.read(knownGroupsProvider), isEmpty);
    expect(container.read(currentGroupProvider), isNull);
    expect(container.read(routerProvider).routeInformationProvider.value.uri.path, '/groups');
    expect(find.text('Flat'), findsNothing);
    expect(find.byType(GroupPage), findsNothing);
  });

  testWidgets('a remote deletion removes the open group automatically', (tester) async {
    var exists = true;
    final events = StreamController<LiveEvent>.broadcast();
    addTearDown(events.close);
    final container = await _boot(tester, [
      groupProvider.overrideWith((ref, token) async {
        if (!exists) throw const ApiException('not_found', status: 404);
        return _group('Flat');
      }),
      expensesProvider.overrideWith2((token) => _Listed(token, const [])),
      groupEventsProvider.overrideWithValue((dio, token) => events.stream),
    ]);
    await _go(tester, container, '/g/tok');
    exists = false;
    events.add(LiveEvent.gone);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(container.read(knownGroupsProvider), isEmpty);
    expect(container.read(currentGroupProvider), isNull);
    expect(container.read(routerProvider).routeInformationProvider.value.uri.path, '/groups');
    expect(find.text('Flat'), findsNothing);
  });

  testWidgets('a live update keeps an edited draft until asked to reload', (tester) async {
    var remote = _expense(1, 'Lunch');
    final container = await _boot(tester, [
      groupProvider.overrideWith((ref, token) async => _group('Flat')),
      expenseProvider.overrideWith((ref, key) async => remote),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ]);
    await _go(tester, container, '/g/tok/expenses/e1/edit');
    expect(find.widgetWithText(TextFormField, 'Lunch'), findsOneWidget);

    // Untouched, the form follows the newer version.
    remote = _expense(2, 'Brunch');
    refreshGroupIn(container, 'tok');
    container.invalidate(expenseProvider((token: 'tok', id: 'e1')));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextFormField, 'Brunch'), findsOneWidget);

    // Changed here, it keeps the draft and asks.
    await tester.enterText(find.widgetWithText(TextFormField, 'Brunch'), 'Team lunch');
    await tester.enterText(find.widgetWithText(TextFormField, '10.00'), '12.00');
    remote = _expense(3, 'Dinner');
    refreshGroupIn(container, 'tok');
    container.invalidate(expenseProvider((token: 'tok', id: 'e1')));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextFormField, 'Team lunch'), findsOneWidget);
    expect(find.widgetWithText(TextFormField, '12.00'), findsOneWidget);
    expect(find.textContaining('Someone else changed this expense'), findsOneWidget);

    await tester.tap(find.text('Reload'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextFormField, 'Dinner'), findsOneWidget);
    expect(find.widgetWithText(TextFormField, '10.00'), findsOneWidget);
    expect(find.textContaining('Someone else changed this expense'), findsNothing);
  });

  testWidgets('an expense opens to read, and changes only from its edit button', (tester) async {
    final server = _Saves();
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final dio = Dio(BaseOptions(baseUrl: '$_server/api/v1', responseType: ResponseType.json))
      ..httpClientAdapter = server;
    final lunch = _expense(1, 'Lunch');
    final container = await _boot(tester, [
      apiProvider.overrideWithValue(dio),
      groupProvider.overrideWith((ref, token) async => _group('Flat')),
      expensesProvider.overrideWith2((token) => _Listed(token, [lunch])),
      expenseProvider.overrideWith((ref, key) async => lunch),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ]);
    await _go(tester, container, '/g/tok');
    await tester.tap(find.text('Lunch'));
    await tester.pumpAndSettle();

    expect(find.byType(TextFormField), findsNothing);
    expect(find.text('Save'), findsNothing);
    expect(find.text('Paid by'), findsOneWidget);
    expect(find.text('Equally'), findsOneWidget);
    // Ana paid it and has half of it.
    expect(find.text('Ana (you)'), findsNWidgets(2));
    expect(find.text('Ben'), findsOneWidget);

    await tester.tap(find.byTooltip('Edit expense'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextFormField, 'Lunch'), 'Team lunch');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(server.sent.map((s) => s.$1), contains('PUT /api/v1/g/tok/expenses/e1'));
    // Saved, it is back to reading.
    expect(find.byType(TextFormField), findsNothing);
    expect(find.byTooltip('Edit expense'), findsOneWidget);

    await tester.tap(find.byTooltip('Delete'));
    await tester.pumpAndSettle();
    expect(server.sent.map((s) => s.$1), contains('DELETE /api/v1/g/tok/expenses/e1'));
    expect(find.text('Deleted “Lunch”'), findsOneWidget);
    expect(find.byTooltip('Edit expense'), findsNothing);
  });

  testWidgets('a failed page waits for a retry instead of asking again', (tester) async {
    final pages = _Pages();
    final dio = Dio(BaseOptions(baseUrl: '$_server/api/v1', responseType: ResponseType.json))
      ..httpClientAdapter = pages;
    final container = await _boot(tester, [
      apiProvider.overrideWithValue(dio),
      groupProvider.overrideWith((ref, token) async => _group('Flat')),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ]);
    await _go(tester, container, '/g/tok');
    expect(find.text('Item e1'), findsOneWidget);
    expect(pages.secondPage, 1);

    for (var i = 0; i < 25; i++) {
      await tester.pump(const Duration(milliseconds: 16));
    }
    expect(pages.secondPage, 1);
    // Below the group's header, which scrolls away.
    await tester.drag(find.byType(NestedScrollView), const Offset(0, -300));
    await tester.pumpAndSettle();
    expect(pages.secondPage, 1);
    expect(find.text('Retry'), findsOneWidget);

    pages.failing = false;
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(pages.secondPage, 2);
    expect(find.text('Item e1'), findsOneWidget);
    expect(find.text('Item e2'), findsOneWidget);
    expect(find.text('Retry'), findsNothing);
  });

  testWidgets('a reload keeps what was scrolled to', (tester) async {
    final pages = _Pages()..failing = false;
    final dio = Dio(BaseOptions(baseUrl: '$_server/api/v1', responseType: ResponseType.json))
      ..httpClientAdapter = pages;
    final container = await _boot(tester, [
      apiProvider.overrideWithValue(dio),
      groupProvider.overrideWith((ref, token) async => _group('Flat')),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ]);
    await _go(tester, container, '/g/tok');
    expect(container.read(expensesProvider('tok')).value?.items, hasLength(2));

    final shown = <int?>[];
    final sub = container.listen(expensesProvider('tok'), (_, next) {
      if (!next.isLoading) shown.add(next.value?.items.length);
    });
    addTearDown(sub.close);
    container.invalidate(expensesProvider('tok'));
    await tester.pumpAndSettle();

    expect(shown, isNotEmpty);
    expect(shown, everyElement(2));
    expect(pages.secondPage, 2);
  });

  testWidgets('a group catches up whenever its live stream connects', (tester) async {
    var name = 'Flat', gets = 0;
    final streams = <StreamController<LiveEvent>>[];
    final container = await _boot(tester, [
      groupProvider.overrideWith((ref, token) async {
        gets++;
        return _group(name);
      }),
      expenseProvider.overrideWith((ref, key) async => _expense(1, 'Lunch')),
      groupEventsProvider.overrideWithValue((dio, token) {
        final events = StreamController<LiveEvent>();
        streams.add(events);
        return events.stream;
      }),
    ]);
    addTearDown(() {
      for (final s in streams) {
        s.close();
      }
    });

    await _go(tester, container, '/g/tok');
    expect(find.text('Flat'), findsWidgets);
    expect(streams, hasLength(1));
    // Changed between loading the group and connecting.
    name = 'Flat 2';
    streams.last.add(LiveEvent.connected);
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect(find.text('Flat 2'), findsWidgets);

    // Changed while another group was open; this one stays cached meanwhile.
    await _go(tester, container, '/g/other');
    name = 'Flat 3';
    await _go(tester, container, '/g/tok');
    expect(find.text('Flat 2'), findsWidgets);
    final before = gets;
    expect(streams, hasLength(3));
    streams.last.add(LiveEvent.connected);
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect(gets, before + 1);
    expect(find.text('Flat 3'), findsWidgets);
  });

  testWidgets('connecting checks a recent cache in the background; a change asks the server first', (
    tester,
  ) async {
    final db = _memoryDb();
    final events = StreamController<LiveEvent>.broadcast();
    addTearDown(() {
      events.close();
    });
    final server = _GroupServer(() async => _GroupServer.named('Flat'));
    final dio = Dio(BaseOptions(baseUrl: '$_server/api/v1'))..httpClientAdapter = server;
    // Seed before boot, while the test can await real database work.
    await tester.runAsync(() async {
      final initial = await dio.get<Object?>('/g/tok');
      await db.save(_server, '', 'GET /g/tok', jsonEncode(initial.data));
    });
    final container = await _boot(tester, db: db, [
      apiProvider.overrideWithValue(dio),
      groupEventsProvider.overrideWithValue((_, _) => events.stream),
    ]);
    dio.interceptors.add(
      OfflineCache(
        db,
        _server,
        '',
        (_) {},
        client: dio,
        onFresh: (request) => container.read(freshAnswersProvider.notifier).add(request),
      ),
    );

    var replies = 0;
    Future<void> emit(List<LiveEvent> burst, String name, {required bool background}) async {
      final reply = Completer<ResponseBody>();
      server.group = () {
        replies++;
        return reply.future;
      };
      final values = <AsyncValue<Group>>[];
      final sub = container.listen(groupProvider('tok'), (_, value) => values.add(value));
      for (final event in burst) {
        events.add(event);
      }
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pumpAndSettle();
      expect(replies, 1);
      expect(values.last.isLoading, !background);
      reply.complete(_GroupServer.named(name));
      await tester.pumpAndSettle();
      expect(find.text(name), findsWidgets);
      sub.close();
      replies = 0;
    }

    await emit([LiveEvent.connected], 'After connecting', background: true);
    // A change in the same burst wins.
    await emit([LiveEvent.change, LiveEvent.connected], 'After a change', background: false);
  });

  testWidgets('searching asks the server and clearing brings everything back', (tester) async {
    // Tall enough for both expenses below the group's header.
    tester.view.physicalSize = const Size(800, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final search = _Search();
    final dio = Dio(BaseOptions(baseUrl: '$_server/api/v1', responseType: ResponseType.json))
      ..httpClientAdapter = search;
    final container = await _boot(tester, [
      apiProvider.overrideWithValue(dio),
      groupProvider.overrideWith((ref, token) async => _group('Flat')),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ]);
    await _go(tester, container, '/g/tok');
    expect(find.text('Item e1'), findsOneWidget);
    expect(find.text('Item e2'), findsOneWidget);

    await tester.enterText(find.byType(SearchBar), '  e2 ');
    await tester.pump(const Duration(milliseconds: 100));
    // Waits for a pause in typing.
    expect(search.queries, hasLength(1));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect(search.queries.last['q'], 'e2');
    expect(find.text('Item e1'), findsNothing);
    expect(find.text('Item e2'), findsOneWidget);

    await tester.enterText(find.byType(SearchBar), 'nothing');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect(find.text('Nothing matches'), findsOneWidget);

    // Below the group's header, which scrolls away.
    await tester.drag(find.byType(NestedScrollView), const Offset(0, -300));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Clear filters'));
    await tester.pumpAndSettle();
    expect(search.queries.last.containsKey('q'), isFalse);
    expect(find.text('Item e1'), findsOneWidget);
    expect(find.text('Item e2'), findsOneWidget);
    expect(find.text('nothing'), findsNothing);
  });

  testWidgets('stats show the spending and lead to its expenses', (tester) async {
    final search = _Search();
    final dio = Dio(BaseOptions(baseUrl: '$_server/api/v1', responseType: ResponseType.json))
      ..httpClientAdapter = search;
    final periods = <Period?>[];
    // Tall enough for the charts below the group's header.
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final container = await _boot(tester, [
      apiProvider.overrideWithValue(dio),
      groupProvider.overrideWith((ref, token) async => _group('Flat')),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
      statsProvider.overrideWith((ref, key) async {
        periods.add(key.period);
        return GroupStats.fromJson({
          'total': '138.00',
          'count': 4,
          'categories': [
            {'categoryId': 'food', 'amount': '90.00', 'count': 1},
            {'categoryId': 'transport', 'amount': '42.00', 'count': 2},
            {'categoryId': null, 'amount': '6.00', 'count': 1},
          ],
          'members': [
            {'memberId': 'a', 'paid': '48.00', 'share': '69.00'},
            {'memberId': 'b', 'paid': '90.00', 'share': '69.00'},
          ],
          'months': [
            {'month': '2026-09', 'amount': '30.00'},
            {'month': '2026-10', 'amount': '108.00'},
          ],
        }, 2);
      }),
    ]);
    await _go(tester, container, '/g/tok');
    await tester.tap(find.widgetWithText(Tab, 'Spending'));
    await tester.pumpAndSettle();

    expect(periods, [null]);
    expect(find.text('\$138.00'), findsOneWidget);
    expect(find.text('4 expenses'), findsOneWidget);
    // The latest month is read out first.
    expect(find.text('October 2026'), findsOneWidget);
    expect(find.text('\$108.00'), findsOneWidget);
    await tester.tap(find.text('Sep'));
    await tester.pump();
    expect(find.text('September 2026'), findsOneWidget);

    expect(find.text('Food & drink'), findsOneWidget);
    expect(find.text('2 expenses'), findsOneWidget);
    // Spending without a category cannot be listed on its own.
    await tester.ensureVisible(find.text('No category'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('No category'));
    await tester.pumpAndSettle();
    expect(find.text('No category'), findsOneWidget);

    await tester.ensureVisible(find.text('Transport'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Transport'));
    await tester.pumpAndSettle();
    expect(container.read(expenseFilterProvider('tok')), const ExpenseFilter(category: 'transport'));
    expect(search.queries.last['category'], 'transport');
    expect(find.text('Clear filters'), findsOneWidget);
  });

  testWidgets("the group's plan shows how much of each limit is used", (tester) async {
    final container = await _boot(
      tester,
      [
        groupProvider.overrideWith((ref, token) async => _group('Flat')),
        expensesProvider.overrideWith2((token) => _Listed(token, const [])),
        groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
        groupPlanProvider.overrideWith(
          (ref, token) async => const GroupPlan(
            planName: 'Plus',
            sponsorMemberId: 'b',
            members: PlanUsage(used: 2, limit: 50),
            receipts: PlanUsage(used: 20, limit: 20),
            recurring: PlanUsage(used: 1),
            reminders: true,
          ),
        ),
      ],
      info: const ServerInfo(version: '1.0.0', authMode: AuthMode.link, publicUrl: _server, billing: true),
    );
    await _go(tester, container, '/g/tok/settings');
    final scrollable = find.descendant(of: find.byType(GroupSettingsPage), matching: find.byType(Scrollable)).first;
    await tester.scrollUntilVisible(find.text('Upgraded by Ben'), 200, scrollable: scrollable);
    await tester.pumpAndSettle();
    expect(find.text('Plus'), findsOneWidget);

    double? bar(String title) {
      final tile = find.widgetWithText(GroupedLimitTile, title);
      final bars = find.descendant(of: tile, matching: find.byType(LinearProgressIndicator));
      return bars.evaluate().isEmpty ? null : tester.widget<LinearProgressIndicator>(bars).value;
    }

    await tester.scrollUntilVisible(find.text('1 used'), 200, scrollable: scrollable);
    await tester.pumpAndSettle();
    expect(find.text('2 of 50'), findsOneWidget);
    expect(bar('People'), closeTo(0.04, 1e-9));
    expect(find.text('20 of 20'), findsOneWidget);
    expect(bar('Receipt photos'), 1.0);
    // No limit, so nothing to fill.
    expect(find.text('1 used'), findsOneWidget);
    expect(bar('Recurring expenses'), isNull);
    // Only the one who upgraded it, signed in, can stop it.
    expect(find.byType(Switch), findsNothing);
  });

  testWidgets('a group exports as a CSV file', (tester) async {
    final export = _Export();
    final saver = _Saver();
    FilePickerPlatform.instance = saver;
    // The test has no platform to name the zone.
    final zone = deviceTimeZone;
    addTearDown(() => deviceTimeZone = zone);
    deviceTimeZone = () async => 'Asia/Taipei';
    final dio = Dio(BaseOptions(baseUrl: '$_server/api/v1', responseType: ResponseType.json))
      ..httpClientAdapter = export;
    final container = await _boot(tester, [
      apiProvider.overrideWithValue(dio),
      groupProvider.overrideWith((ref, token) async => _group('Trip: Japan/Korea')),
    ]);
    await _go(tester, container, '/g/tok/settings');
    await tester.scrollUntilVisible(
      find.text('Export as CSV'),
      200,
      scrollable: find.descendant(of: find.byType(GroupSettingsPage), matching: find.byType(Scrollable)).first,
    );
    await tester.ensureVisible(find.text('Export as CSV'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Export as CSV'));
    await tester.pumpAndSettle();

    expect(saver.saved, [('Trip JapanKorea.csv', 'Date,Title\n', 'text/csv')]);
    expect(export.utcOffset, DateTime.now().timeZoneOffset.inMinutes);
    expect(export.timeZone, 'Asia/Taipei');
    expect(find.text('Exported'), findsOneWidget);
  });

  testWidgets('a receipt photo waits for save, and alone leaves the expense as it is', (tester) async {
    final server = _Receipts();
    final camera = _Camera();
    ImagePickerPlatform.instance = camera;
    final dio = Dio(BaseOptions(baseUrl: '$_server/api/v1', responseType: ResponseType.json))
      ..httpClientAdapter = server;
    var remote = _expense(1, 'Lunch');
    final container = await _boot(tester, [
      apiProvider.overrideWithValue(dio),
      groupProvider.overrideWith((ref, token) async => _group('Flat')),
      expenseProvider.overrideWith((ref, key) async => remote),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ]);
    await _go(tester, container, '/g/tok/expenses/e1/edit');
    await tester.ensureVisible(find.text('Take a photo'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Take a photo'));
    await tester.pumpAndSettle();
    expect(camera.sources, [ImageSource.camera]);
    expect(find.text('Remove'), findsOneWidget);
    expect(server.requests, isEmpty);

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(server.requests, [
      'PUT /api/v1/g/tok/expenses/e1/receipt image/png ${_png.length}',
    ]);

    // A saved photo shows, and removing it is sent on save.
    server.requests.clear();
    remote = _expense(1, 'Lunch', hasReceipt: true);
    container.invalidate(expenseProvider((token: 'tok', id: 'e1')));
    await _go(tester, container, '/g/tok/expenses/e1/edit');
    await tester.ensureVisible(find.text('Remove'));
    await tester.pumpAndSettle();
    expect(server.requests, ['GET /api/v1/g/tok/expenses/e1/receipt']);
    await tester.tap(find.text('Remove'));
    await tester.pumpAndSettle();
    expect(find.text('Choose a picture'), findsOneWidget);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(server.requests, contains('DELETE /api/v1/g/tok/expenses/e1/receipt'));
    expect(server.requests.where((r) => r.startsWith('PUT')), isEmpty);
  });

  for (final dirty in [false, true]) {
    testWidgets('live receipt changes preserve the editor (dirty: $dirty)', (tester) async {
      final server = _Receipts();
      final dio = Dio(BaseOptions(baseUrl: '$_server/api/v1', responseType: ResponseType.json))
        ..httpClientAdapter = server;
      var remote = _expense(1, 'Lunch');
      final container = await _boot(tester, [
        apiProvider.overrideWithValue(dio),
        groupProvider.overrideWith((ref, token) async => _group('Flat')),
        expenseProvider.overrideWith((ref, key) async => remote),
        groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
      ]);
      await _go(tester, container, '/g/tok/expenses/e1/edit');
      if (dirty) await tester.enterText(find.widgetWithText(TextField, 'Lunch'), 'My draft');
      Future<void> refresh(bool hasReceipt) async {
        remote = _expense(1, 'Lunch', hasReceipt: hasReceipt);
        container.invalidate(expenseProvider((token: 'tok', id: 'e1')));
        container.invalidate(receiptProvider((token: 'tok', id: 'e1')));
        await tester.pumpAndSettle();
      }

      ReceiptField field() => tester.widget<ReceiptField>(find.byType(ReceiptField));
      expect(field().saved, isFalse);
      await refresh(true);
      expect(field().saved, isTrue);
      expect(server.requests.where((r) => r.startsWith('GET')), hasLength(1));
      await refresh(true); // A remote replacement reloads the actual photo too.
      expect(field().saved, isTrue);
      expect(server.requests.where((r) => r.startsWith('GET')), hasLength(2));
      await refresh(false);
      expect(field().saved, isFalse);
      expect(find.text(dirty ? 'My draft' : 'Lunch'), findsOneWidget);

      // Local picks survive remote adds and removals.
      field().onPicked((bytes: _png, type: 'image/png'));
      await tester.pumpAndSettle();
      await refresh(true);
      expect(field().picked?.bytes, _png);
      await refresh(false);
      expect(field().picked?.bytes, _png);
      expect(find.text(dirty ? 'My draft' : 'Lunch'), findsOneWidget);

      // A pending local removal also survives a remote replacement/removal.
      await refresh(true);
      field().onRemoved();
      await tester.pumpAndSettle();
      expect(field().saved, isFalse);
      await refresh(false);
      await refresh(true);
      expect(field().saved, isFalse);
      expect(field().picked, isNull);
      expect(find.text(dirty ? 'My draft' : 'Lunch'), findsOneWidget);
      if (!dirty) {
        await tester.tap(find.text('Save'));
        await tester.pumpAndSettle();
        expect(server.requests, contains('DELETE /api/v1/g/tok/expenses/e1/receipt'));
        expect(server.requests.where((r) => r.startsWith('PUT')), isEmpty);
      }
    });
  }

  testWidgets('a group loaded as one session is never shown as the next', (tester) async {
    final server = _GroupServer(() async => _GroupServer.named('Private'));
    final dio = Dio(BaseOptions(baseUrl: '$_server/api/v1', responseType: ResponseType.json))
      ..httpClientAdapter = server;
    final container = await _boot(tester, [
      apiProvider.overrideWithValue(dio),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ]);
    await _go(tester, container, '/g/tok');
    expect(find.text('Private'), findsWidgets);

    // Signed in as someone else: what Private was is not theirs to see,
    // neither while the group loads again nor once the server says so.
    final answer = Completer<ResponseBody>();
    server.group = () => answer.future;
    container.read(sessionProvider.notifier).set('someone-else', from: container.read(identityProvider));
    await tester.pump();
    await tester.pump();
    expect(find.text('Private'), findsNothing);

    answer.complete(_GroupServer.reply({'code': 'not_found', 'message': 'no'}, 404));
    await tester.pumpAndSettle();
    expect(find.text('Private'), findsNothing);
    expect(container.read(knownGroupsProvider), isEmpty);
    expect(container.read(routerProvider).routeInformationProvider.value.uri.path, '/groups');
  });

  testWidgets('a refresh keeps the group shown until the server refuses it', (tester) async {
    final server = _GroupServer(() async => _GroupServer.named('Private'));
    final dio = Dio(BaseOptions(baseUrl: '$_server/api/v1', responseType: ResponseType.json))
      ..httpClientAdapter = server;
    final container = await _boot(tester, [
      apiProvider.overrideWithValue(dio),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ]);
    await _go(tester, container, '/g/tok');

    var answer = Completer<ResponseBody>();
    server.group = () => answer.future;
    container.invalidate(groupProvider('tok'));
    await tester.pump();
    await tester.pump();
    expect(find.text('Private'), findsWidgets);
    answer.complete(_GroupServer.reply({'code': 'internal', 'message': 'boom'}, 500));
    await tester.pumpAndSettle();
    // Still shown: the server only failed to answer.
    expect(find.text('Private'), findsWidgets);

    answer = Completer<ResponseBody>();
    container.invalidate(groupProvider('tok'));
    await tester.pump();
    answer.complete(_GroupServer.reply({'code': 'forbidden', 'message': 'no'}, 403));
    await tester.pumpAndSettle();
    expect(find.text('Private'), findsNothing);
  });

  testWidgets('pulling down the expenses or the spending asks for them again', (tester) async {
    final server = _GroupServer(() async => _GroupServer.named('Flat'));
    final dio = Dio(BaseOptions(baseUrl: '$_server/api/v1', responseType: ResponseType.json))
      ..httpClientAdapter = server;
    var stats = 0;
    final container = await _boot(tester, [
      apiProvider.overrideWithValue(dio),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
      statsProvider.overrideWith((ref, key) async {
        stats++;
        return GroupStats.fromJson({
          'total': '0.00',
          'count': 0,
          'categories': [],
          'members': [],
          'months': [],
        }, 2);
      }),
    ]);
    await _go(tester, container, '/g/tok');
    int listed() => server.asked.where((p) => p == '/api/v1/g/tok/expenses').length;
    final before = listed();

    await tester.fling(find.byKey(const PageStorageKey('expenses')), const Offset(0, 400), 1000);
    await tester.pumpAndSettle();
    expect(listed(), before + 1);

    await tester.tap(find.widgetWithText(Tab, 'Spending'));
    await tester.pumpAndSettle();
    final shown = stats;
    await tester.fling(find.byKey(const PageStorageKey('spending')), const Offset(0, 400), 1000);
    await tester.pumpAndSettle();
    expect(stats, shown + 1);
  });

  testWidgets('the share button and group settings both show the QR code', (tester) async {
    final dio = Dio(BaseOptions(baseUrl: '$_server/api/v1', responseType: ResponseType.json))
      ..httpClientAdapter = _GroupServer(() async => _GroupServer.named('Flat'));
    final container = await _boot(tester, [
      apiProvider.overrideWithValue(dio),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ]);
    await _go(tester, container, '/g/tok');
    await tester.tap(find.byTooltip('Share link'));
    await tester.pumpAndSettle();
    expect(tester.widget<QrCodeView>(find.byType(QrCodeView)).data, '$_server/g/tok');
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    expect(find.byType(QrCodeView), findsNothing);

    await _go(tester, container, '/g/tok/settings');
    await tester.scrollUntilVisible(find.text('Share group link'), 100, scrollable: find.byType(Scrollable).first);
    expect(find.text('Copy link'), findsNothing);
    await tester.tap(find.text('Share group link'));
    await tester.pumpAndSettle();
    expect(tester.widget<QrCodeView>(find.byType(QrCodeView)).data, '$_server/g/tok');
  });

  testWidgets('a closed link hides the share button and dims sharing in settings', (tester) async {
    final dio = Dio(BaseOptions(baseUrl: '$_server/api/v1', responseType: ResponseType.json))
      ..httpClientAdapter = _GroupServer(
        () async => _GroupServer.reply({
          'token': 'tok',
          'name': 'Flat',
          'currency': 'USD',
          'minorDigits': 2,
          'createdAt': '2026-01-01T00:00:00Z',
          'members': [
            {'id': 'a', 'name': 'Ana', 'balance': '0.00'},
          ],
          'linkClosed': true,
        }, 200),
      );
    final container = await _boot(tester, [
      apiProvider.overrideWithValue(dio),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ]);
    await _go(tester, container, '/g/tok');
    expect(find.byTooltip('Share link'), findsNothing);
    expect(find.byTooltip('Group settings'), findsOneWidget);

    await _go(tester, container, '/g/tok/settings');
    await tester.scrollUntilVisible(find.text('Share group link'), 100, scrollable: find.byType(Scrollable).first);
    expect(find.text('Joining by link is off. Invite people by email.'), findsOneWidget);
    final tile = find.widgetWithText(ListTile, 'Share group link');
    expect(tester.widget<ListTile>(tile).enabled, isFalse);
    await tester.tap(tile, warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(find.byType(QrCodeView), findsNothing);
  });

  testWidgets('a notification opens its group only on the server it came from', (tester) async {
    final push = _Taps();
    addTearDown(push.taps.close);
    final server = _GroupServer(() async => _GroupServer.named('Flat'));
    final dio = Dio(BaseOptions(baseUrl: '$_server/api/v1', responseType: ResponseType.json))
      ..httpClientAdapter = server;
    final container = await _boot(tester, [
      apiProvider.overrideWithValue(dio),
      pushServiceProvider.overrideWithValue(push),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ]);
    await _go(tester, container, '/settings');
    server.asked.clear();

    push.taps.add((server: 'https://elsewhere.example.com', token: 'tok'));
    await tester.pumpAndSettle();
    expect(container.read(routerProvider).state.matchedLocation, '/settings');
    expect(server.asked, isEmpty);

    push.taps.add((server: _server, token: 'tok'));
    await tester.pumpAndSettle();
    expect(container.read(routerProvider).state.matchedLocation, '/g/tok');
    expect(find.text('Flat'), findsWidgets);
  });

  test('a notification names the server of its group', () {
    const target = (server: _server, token: 'tok');
    expect(notificationTarget(notificationPayload(target)), target);
    // From before notifications named their server: which one is not known.
    expect(notificationTarget('tok'), isNull);
    expect(notificationTarget('{"g":"tok"}'), isNull);
    expect(notificationTarget('{"s":"","g":"tok"}'), isNull);
    expect(notificationTarget(null), isNull);
  });

  test('only JPEG, PNG and WebP pictures are sent', () {
    expect(receiptType(_png), 'image/png');
    expect(receiptType(Uint8List.fromList([0xff, 0xd8, 0xff, 0xe0])), 'image/jpeg');
    expect(
      receiptType(Uint8List.fromList([...'RIFF'.codeUnits, 0, 0, 0, 0, ...'WEBP'.codeUnits])),
      'image/webp',
    );
    expect(receiptType(Uint8List.fromList('GIF89a'.codeUnits)), isNull);
    expect(receiptType(Uint8List(0)), isNull);
  });

  test('file names keep what is safe', () {
    expect(fileName('Trip: Japan/Korea'), 'Trip JapanKorea');
    expect(fileName('Café 2026 🏖'), 'Café 2026 🏖');
    expect(fileName(' ?* '), 'balnana');
  });

  test('a filter asks for what it narrows to', () {
    expect(const ExpenseFilter().query, isEmpty);
    expect(const ExpenseFilter(text: '   ').isEmpty, isTrue);
    final from = DateTime(2026, 10), to = DateTime(2026, 11);
    expect(ExpenseFilter(text: ' taxi ', member: 'a', period: (from: from, to: to)).query, {
      'q': 'taxi',
      'member': 'a',
      'from': from.toUtc().toIso8601String(),
      'to': to.toUtc().toIso8601String(),
    });
    expect(const ExpenseFilter(category: 'food').query, {'category': 'food'});
  });

  test('stats read amounts in minor units and months in local time', () {
    final s = GroupStats.fromJson({
      'total': '1.5',
      'count': 1,
      'categories': [
        {'categoryId': null, 'amount': '1.5', 'count': 1},
      ],
      'members': [
        {'memberId': 'a', 'paid': '1.5', 'share': '0.75'},
      ],
      'months': [
        {'month': '2026-01', 'amount': '1.5'},
      ],
    }, 2);
    expect(s.total, BigInt.from(150));
    expect(s.categories.single.category, isNull);
    expect(s.members.single.share, BigInt.from(75));
    expect(s.months.single.month, DateTime(2026));
  });

  // Money that came in is not shown as if its receivers had paid it.
  for (final (type, label) in [('refund', 'Refund'), ('income', 'Income')]) {
    testWidgets('$type shows who received it and for whom', (tester) async {
      final container = await _boot(tester, [
        groupProvider.overrideWith((ref, token) async => _group('Flat')),
        expensesProvider.overrideWith2((token) => _Listed(token, [_received(type)])),
        expenseProvider.overrideWith((ref, key) async => _received(type)),
        groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
      ]);
      await _go(tester, container, '/g/tok');
      expect(find.text('Ben received · $label'), findsOneWidget);
      expect(find.textContaining('paid'), findsNothing);
      expect(find.text('\$10.00'), findsOneWidget);
      // Ben received it, for himself and Ana.
      expect(
        find.byWidgetPredicate((w) => w is Semantics && w.properties.label == 'Ben → Ben, Ana'),
        findsOneWidget,
      );

      // Ana's half came back to Ben for her.
      container.read(settingsProvider.notifier).setMyShare(true);
      await tester.pumpAndSettle();
      expect(find.text('+\$5.00'), findsOneWidget);
      expect(find.text('Ben received \$10.00 · $label'), findsOneWidget);

      await tester.tap(find.text('Deposit back'));
      await tester.pumpAndSettle();
      expect(find.text('Received for'), findsOneWidget);
      expect(find.text('Received by'), findsOneWidget);
      expect(find.text('Paid by'), findsNothing);
    });
  }

  testWidgets('recording a suggested payment opens a transfer expense filled in', (tester) async {
    final ten = BigInt.from(1000);
    final flat = _group('Flat');
    final group = Group(
      token: flat.token,
      name: flat.name,
      currency: flat.currency,
      minorDigits: flat.minorDigits,
      createdAt: flat.createdAt,
      members: [
        Member(id: 'a', name: 'Ana', balance: -ten),
        Member(id: 'b', name: 'Ben', balance: ten),
        Member(id: 'c', name: 'Cy', balance: BigInt.zero),
      ],
      categories: const [GroupCategory(id: 'transfer', emoji: '💸', rgb: 0x2E8B8B, builtIn: true)],
    );
    final container = await _boot(
      tester,
      [
        groupProvider.overrideWith((ref, token) async => group),
        groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
      ],
      balances: Balances(nets: {'a': -ten, 'b': ten}, transfers: [Transfer('a', 'b', ten)]),
    );
    await _go(tester, container, '/g/tok');
    // Reminding is for whoever is owed.
    expect(find.byTooltip('Remind'), findsNothing);

    await tester.tap(find.widgetWithText(TextButton, 'Record'));
    await tester.pumpAndSettle();
    expect(
      container.read(routerProvider).state.uri.toString(),
      '/g/tok/expenses/new?from=a&to=b&amount=1000',
    );
    expect(find.widgetWithText(TextField, 'Ana → Ben'), findsOneWidget);
    expect(find.widgetWithText(TextField, formatAmount(ten, 2)), findsOneWidget);
    final chip = find.widgetWithText(ChoiceChip, 'Transfer');
    expect(tester.widget<ChoiceChip>(chip).selected, isTrue);
  });

  group('reminders', () {
    final ten = BigInt.from(1000);
    // Ben owes this device's Ana.
    final owed = Balances(nets: {'a': ten, 'b': -ten}, transfers: [Transfer('b', 'a', ten)]);
    Group flat() {
      final flat = _group('Flat');
      return Group(
        token: flat.token,
        name: flat.name,
        currency: flat.currency,
        minorDigits: flat.minorDigits,
        createdAt: flat.createdAt,
        members: [
          Member(id: 'a', name: 'Ana', balance: ten),
          Member(id: 'b', name: 'Ben', balance: -ten),
        ],
      );
    }

    Future<_Reminders> open(WidgetTester tester, {int devices = 1, bool billing = false, bool plan = false}) async {
      final server = _Reminders(devices);
      final dio = Dio(BaseOptions(baseUrl: '$_server/api/v1', responseType: ResponseType.json))
        ..httpClientAdapter = server;
      final container = await _boot(
        tester,
        [
          apiProvider.overrideWithValue(dio),
          groupProvider.overrideWith((ref, token) async => flat()),
          groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
          groupPlanProvider.overrideWith(
            (ref, token) async => GroupPlan(
              planName: 'Free',
              members: const PlanUsage(),
              receipts: const PlanUsage(),
              recurring: const PlanUsage(),
              reminders: plan,
            ),
          ),
        ],
        balances: owed,
        info: ServerInfo(version: '1.0.0', authMode: AuthMode.link, publicUrl: _server, push: true, billing: billing),
      );
      await _go(tester, container, '/g/tok');
      await tester.tap(find.byTooltip('Remind'));
      await tester.pumpAndSettle();
      expect(find.text('Remind Ben'), findsOneWidget);
      return server;
    }

    testWidgets('send a notification to whoever owes', (tester) async {
      final server = await open(tester);
      await tester.tap(find.text('Send a notification'));
      await tester.pumpAndSettle();
      expect(server.sent, ['POST /api/v1/g/tok/members/b/remind']);
      expect(find.text('Reminder sent to Ben'), findsOneWidget);
    });

    testWidgets('offer a message when the notification reaches nobody', (tester) async {
      await open(tester, devices: 0);
      await tester.tap(find.text('Send a notification'));
      await tester.pumpAndSettle();
      expect(find.text("Ben doesn't get notifications"), findsOneWidget);
      expect(find.widgetWithText(SnackBarAction, 'Share a message'), findsOneWidget);
    });

    testWidgets('a plan without reminders still lets you share', (tester) async {
      final server = await open(tester, billing: true);
      expect(find.text("This group's plan doesn't include it"), findsOneWidget);
      await tester.tap(find.text('Send a notification'));
      await tester.pumpAndSettle();
      expect(server.sent, isEmpty);
      expect(find.text('Share a message'), findsOneWidget);
    });

    testWidgets('a plan with reminders sends', (tester) async {
      final server = await open(tester, billing: true, plan: true);
      expect(find.text("This group's plan doesn't include it"), findsNothing);
      await tester.tap(find.text('Send a notification'));
      await tester.pumpAndSettle();
      expect(server.sent, ['POST /api/v1/g/tok/members/b/remind']);
    });

    test('the message says whom and how much, and links the group', () async {
      final l10n = await lookupAppLocalizations(const Locale('en'));
      final group = flat();
      expect(
        reminderText(l10n, group, group.member('a')!, r'$10.00', 'https://example.test/g/tok'),
        'Reminder: you owe Ana \$10.00 in Flat.\n\nhttps://example.test/g/tok',
      );
      expect(
        reminderText(l10n, group, group.member('b')!, r'$10.00', 'https://example.test/g/tok'),
        'Reminder: you owe Ben \$10.00 in Flat.\n\nhttps://example.test/g/tok',
      );
    });
  });

  testWidgets('a group with a password asks for it, then opens with the key it gives', (tester) async {
    final unlocks = <Object?>[];
    final server = _GroupServer(() async => _GroupServer.named('Flat'));
    // The app asks before _boot gives the container back.
    ProviderContainer? container;
    DioException refuse(RequestOptions options, String code) => DioException.badResponse(
      statusCode: 403,
      requestOptions: options,
      response: Response(requestOptions: options, statusCode: 403, data: {'code': code, 'message': 'no'}),
    );
    final dio = Dio(BaseOptions(baseUrl: '$_server/api/v1'))
      ..interceptors.add(GroupKeyInterceptor((token) => container?.read(groupKeysProvider)[token]))
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            final key = options.headers[groupKeyHeader];
            if (options.path == '/g/tok/unlock') {
              unlocks.add(options.data);
              if ((options.data as Map)['password'] == 'open sesame') {
                return handler.resolve(Response(requestOptions: options, statusCode: 200, data: {'key': 'k1'}));
              }
              return handler.reject(refuse(options, 'wrong_password'));
            }
            if (options.path.startsWith('/g/tok') && key != 'k1') {
              return handler.reject(refuse(options, 'password_required'));
            }
            handler.next(options);
          },
        ),
      )
      ..httpClientAdapter = server;
    container = await _boot(tester, [
      apiProvider.overrideWithValue(dio),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ]);
    await _go(tester, container, '/g/tok');

    expect(find.text('This group has a password'), findsOneWidget);
    expect(find.text('Flat'), findsNothing);

    await tester.enterText(find.widgetWithText(TextFormField, 'Group password'), 'guess');
    await tester.tap(find.widgetWithText(FilledButton, 'Open group'));
    await tester.pumpAndSettle();
    expect(find.text("That password isn't right."), findsOneWidget);
    expect(container.read(groupKeysProvider), isEmpty);

    await tester.enterText(find.widgetWithText(TextFormField, 'Group password'), 'open sesame');
    await tester.tap(find.widgetWithText(FilledButton, 'Open group'));
    await tester.pumpAndSettle();

    expect(unlocks, [
      {'password': 'guess'},
      {'password': 'open sesame'},
    ]);
    expect(container.read(groupKeysProvider), {'tok': 'k1'});
    expect(find.text('This group has a password'), findsNothing);
    expect(find.text('Flat'), findsWidgets);
  });

  testWidgets('removing a password lets an open unlock prompt reload the group', (tester) async {
    var protected = true;
    final server = _GroupServer(() async => _GroupServer.named('Flat'));
    final dio = Dio(BaseOptions(baseUrl: '$_server/api/v1'))
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            final code = options.path == '/g/tok/unlock'
                ? 'no_password'
                : protected && options.path.startsWith('/g/tok')
                ? 'password_required'
                : null;
            if (code == null) return handler.next(options);
            final status = code == 'no_password' ? 409 : 403;
            handler.reject(
              DioException.badResponse(
                statusCode: status,
                requestOptions: options,
                response: Response(requestOptions: options, statusCode: status, data: {'code': code}),
              ),
            );
          },
        ),
      )
      ..httpClientAdapter = server;
    final container = await _boot(tester, [
      apiProvider.overrideWithValue(dio),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ]);
    container.read(groupKeysProvider.notifier).set('tok', 'old-key');
    await _go(tester, container, '/g/tok');
    expect(find.text('This group has a password'), findsOneWidget);

    protected = false;
    await tester.enterText(find.widgetWithText(TextFormField, 'Group password'), 'old password');
    await tester.tap(find.widgetWithText(FilledButton, 'Open group'));
    await tester.pumpAndSettle();

    expect(find.text('This group has a password'), findsNothing);
    expect(find.text('This group has no password any more.'), findsNothing);
    expect(find.text('Flat'), findsWidgets);
    expect(container.read(groupKeysProvider), isEmpty);
  });

  testWidgets('removing a password lets the join page reload its invitation', (tester) async {
    var protected = true;
    var joinRequests = 0;
    final dio = Dio(BaseOptions(baseUrl: '$_server/api/v1'))
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            final (status, data) = switch (options.path) {
              '/g/tok/unlock' => (409, <String, Object?>{'code': 'no_password'}),
              '/g/tok/join' when !protected => (
                200,
                <String, Object?>{
                  'name': 'Flat',
                  'currency': 'USD',
                  'member': false,
                  'members': [
                    {'id': 'a', 'name': 'Ana', 'claimed': false},
                  ],
                },
              ),
              _ => (403, <String, Object?>{'code': 'password_required'}),
            };
            if (options.path == '/g/tok/join') joinRequests++;
            if (status == 200) {
              return handler.resolve(Response(requestOptions: options, statusCode: status, data: data));
            }
            handler.reject(
              DioException.badResponse(
                statusCode: status,
                requestOptions: options,
                response: Response(requestOptions: options, statusCode: status, data: data),
              ),
            );
          },
        ),
      );
    final container = await _boot(tester, [
      apiProvider.overrideWithValue(dio),
      accountProvider.overrideWith((ref) async => const User(id: 'u', name: 'Ana', hasPassword: true)),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ], info: const ServerInfo(version: '1', authMode: AuthMode.accounts, publicUrl: _server));
    await _go(tester, container, '/g/tok/join');
    expect(find.text('This group has a password'), findsOneWidget);
    expect(joinRequests, 1);

    protected = false;
    await tester.enterText(find.widgetWithText(TextFormField, 'Group password'), 'old password');
    await tester.tap(find.widgetWithText(FilledButton, 'Open group'));
    await tester.pumpAndSettle();

    expect(joinRequests, 2);
    expect(find.text('This group has a password'), findsNothing);
    expect(find.text('Ana'), findsOneWidget);
  });

  for (final reason in ['password_required', 'sign_in_required']) {
    testWidgets('the accounts switcher opens a group that needs $reason', (tester) async {
      final dio = Dio(BaseOptions(baseUrl: '$_server/api/v1'))
        ..httpClientAdapter = _GroupServer(() async => _GroupServer.named('Flat'));
      final container = await _boot(
        tester,
        [
          apiProvider.overrideWithValue(dio),
          accountProvider.overrideWith((ref) async => null),
          groupProvider.overrideWith((ref, token) async {
            if (token == 'tok') return _group('Flat');
            throw ApiException(reason, status: reason == 'sign_in_required' ? 401 : 403);
          }),
          groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
        ],
        info: const ServerInfo(version: '1', authMode: AuthMode.accounts, publicUrl: _server),
        summaries: const Summaries(groups: [], missing: [], locked: ['other']),
      );
      await _go(tester, container, '/g/tok');
      await tester.tap(find.byType(GroupSwitcher));
      await tester.pumpAndSettle();
      expect(find.text('Open it to sign in or enter its password.'), findsOneWidget);

      await tester.tap(find.text('This group is locked'));
      await tester.pumpAndSettle();

      expect(container.read(routerProvider).routeInformationProvider.value.uri.path, '/g/other');
      expect(
        find.text(reason == 'password_required' ? 'This group has a password' : 'Sign in to open this group'),
        findsOneWidget,
      );
    });
  }

  testWidgets('a balance beyond one transaction still shows, and starts a transfer of at most one', (tester) async {
    final big = maxMinor + BigInt.from(500);
    final container = await _boot(
      tester,
      [
        groupProvider.overrideWith((ref, token) async => _group('Flat')),
        groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
      ],
      balances: Balances(nets: {'a': big, 'b': -big}, transfers: [Transfer('b', 'a', big)]),
    );
    await _go(tester, container, '/g/tok');
    await tester.tap(find.widgetWithText(TextButton, 'Record').first);
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextField, formatAmount(maxMinor, 2)), findsOneWidget);
  });

  /// Opens a group where Ben owes Ana, who is me, [amount] in cents, on a
  /// screen [width] points wide, and returns the amount as shown.
  Future<Finder> suggested(WidgetTester tester, int amount, String shown, {double width = 375}) async {
    tester.view.physicalSize = Size(width * 2, 1334);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    final cents = BigInt.from(amount);
    final container = await _boot(
      tester,
      [
        groupProvider.overrideWith((ref, token) async => _group('Flat')),
        groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
      ],
      balances: Balances(nets: {'a': cents, 'b': -cents}, transfers: [Transfer('b', 'a', cents)]),
    );
    await _go(tester, container, '/g/tok');
    final found = find.text(shown);
    final boxes = tester
        .renderObject<RenderParagraph>(found)
        .getBoxesForSelection(TextSelection(baseOffset: 0, extentOffset: shown.length));
    expect({for (final box in boxes) box.top}, hasLength(1), reason: 'on one line');
    return found;
  }

  final bell = find.byIcon(Icons.notifications_active_outlined);

  testWidgets('on a small phone a suggested payment puts its buttons under a full-size amount', (tester) async {
    final shown = await suggested(tester, 437001, '\$4,370.01');
    expect(tester.getRect(shown).width, moreOrLessEquals(tester.getSize(shown).width), reason: 'not scaled down');
    expect(tester.getRect(bell).top, greaterThanOrEqualTo(tester.getRect(shown).bottom));
  });

  testWidgets('a suggested payment too long for a small phone still fits on one line', (tester) async {
    final shown = await suggested(tester, 12345678901, '\$123,456,789.01');
    expect(tester.getRect(shown).right, lessThanOrEqualTo(375));
  });

  testWidgets('with room, a suggested payment keeps its buttons beside the amount', (tester) async {
    final shown = await suggested(tester, 437001, '\$4,370.01', width: 800);
    expect(tester.getRect(bell).top, lessThan(tester.getRect(shown).bottom));
    expect(tester.getRect(bell).left, greaterThan(tester.getRect(shown).right));
  });

  testWidgets('switching tabs closes the keyboard of the search', (tester) async {
    final container = await _boot(tester, [
      groupProvider.overrideWith((ref, token) async => _group('Trip')),
      expensesProvider.overrideWith2((token) => _Listed(token, [Expense.fromJson(_expenseJson('e1'), 2)])),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ]);
    await _go(tester, container, '/g/tok');
    await tester.tap(find.widgetWithText(TextField, 'Search titles, notes and places'));
    await tester.pump();
    expect(tester.testTextInput.isVisible, isTrue);

    await tester.tap(find.text('Spending'));
    // The spending tab loads for as long as the test runs: no settling.
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(tester.testTextInput.isVisible, isFalse);
  });

  testWidgets('a failed refresh says what is shown may be old, unless offline', (tester) async {
    const warning = "Couldn't update. This may be out of date.";
    final server = _GroupServer(() async => _GroupServer.named('Flat'));
    final dio = Dio(BaseOptions(baseUrl: '$_server/api/v1', responseType: ResponseType.json))
      ..httpClientAdapter = server;
    final container = await _boot(tester, [
      apiProvider.overrideWithValue(dio),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ]);
    await _go(tester, container, '/g/tok');
    expect(find.text(warning), findsNothing);

    server.group = () => throw DioException.connectionError(requestOptions: RequestOptions(), reason: 'lost');
    refreshGroupIn(container, 'tok');
    await tester.pumpAndSettle();
    expect(find.text(warning), findsNothing);

    server.group = () async => _GroupServer.reply({'code': 'internal', 'message': 'boom'}, 500);
    refreshGroupIn(container, 'tok');
    await tester.pumpAndSettle();
    expect(find.text('Flat'), findsWidgets);
    expect(find.text(warning), findsOneWidget);

    // Trying again brings it up to date.
    server.group = () async => _GroupServer.named('Flat again');
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(find.text('Flat again'), findsWidgets);
  });

  testWidgets('the expense date and time fit on a narrow phone', (tester) async {
    tester.view.physicalSize = const Size(240, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final container = await _boot(tester, [
      groupProvider.overrideWith((ref, token) async => _group('Flat')),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ]);
    await _go(tester, container, '/g/tok/expenses/new');
    expect(find.byIcon(Icons.event_outlined), findsOneWidget);
    expect(find.byIcon(Icons.schedule_outlined), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a new expense can name someone who left, without starting them in it', (tester) async {
    tester.view.physicalSize = const Size(800, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final group = _group('Flat');
    final container = await _boot(tester, [
      groupProvider.overrideWith(
        (ref, token) async => Group(
          token: group.token,
          name: group.name,
          currency: group.currency,
          minorDigits: group.minorDigits,
          createdAt: group.createdAt,
          members: [...group.members, Member(id: 'c', name: 'Cleo', balance: BigInt.zero, left: true)],
        ),
      ),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ]);
    await _go(tester, container, '/g/tok/expenses/new');
    expect(find.widgetWithText(ChoiceChip, 'Cleo'), findsOneWidget);
    final ticks = tester.widgetList<Checkbox>(find.byType(Checkbox)).map((c) => c.value).toList();
    expect(ticks, [true, true, false]);
    await tester.tap(find.widgetWithText(ChoiceChip, 'Cleo'));
    await tester.pumpAndSettle();
    expect(tester.widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'Cleo')).selected, isTrue);
  });

  // A small group keeps every list whole; a large one is condensed.
  for (final count in [2, 30]) {
    testWidgets('$count people get the ${count > 2 ? 'condensed' : 'whole'} lists', (tester) async {
      final crowd = count > 2;
      // Tall enough for the suggested payments below the balances.
      tester.view.physicalSize = const Size(800, 1600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final container = await _boot(
        tester,
        [
          groupProvider.overrideWith((ref, token) async => _sized(count)),
          expensesProvider.overrideWith2((token) => _Listed(token, const [])),
          groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
        ],
        balances: Balances(
          nets: {'a': BigInt.from(-100), 'b': BigInt.from(100)},
          transfers: [
            Transfer('a', 'b', BigInt.from(100)),
            if (crowd)
              for (var i = 3; i <= 6; i++) Transfer('p$i', 'b', BigInt.from(100)),
          ],
        ),
      );
      await _go(tester, container, '/g/tok');
      expect(find.text('Show all $count'), crowd ? findsOneWidget : findsNothing);
      if (crowd) {
        // Three suggestions, then all of them in a sheet that can be searched.
        expect(find.text('Record'), findsNWidgets(3));
        await tester.tap(find.text('Show all 5'));
        await tester.pumpAndSettle();
        final sheet = find.byType(BottomSheet);
        expect(find.descendant(of: sheet, matching: find.text('Record')), findsNWidgets(5));
        await tester.enterText(find.descendant(of: sheet, matching: find.byType(EditableText)), 'person 6');
        await tester.pumpAndSettle();
        expect(find.descendant(of: sheet, matching: find.text('Record')), findsOneWidget);
        Navigator.of(tester.element(sheet)).pop();
        await tester.pumpAndSettle();
      }

      await _go(tester, container, '/g/tok/expenses/new');
      final editor = find.byType(ExpenseEditorPage);
      Finder named(String name) => find.descendant(of: editor, matching: find.text(name), skipOffstage: false);
      expect(named('Someone else'), crowd ? findsOneWidget : findsNothing);
      expect(named('Search people'), crowd ? findsOneWidget : findsNothing);
      expect(named('Percent'), findsNothing);
      if (!crowd) return;

      // The split lists six until asked, and the search finds the rest.
      expect(named('Person 6'), findsOneWidget);
      expect(named('Person 7'), findsNothing);
      final search = find.descendant(of: editor, matching: find.widgetWithText(SearchBar, 'Search people'));
      await tester.enterText(search, 'person 30');
      await tester.pumpAndSettle();
      expect(named('Person 30'), findsOneWidget);
      expect(named('Person 6'), findsNothing);

      // Sorting brings who is included to the top. In order already, there
      // is nothing to sort; ticks put it out of order and light it up.
      await tester.enterText(search, '');
      await tester.pumpAndSettle();
      final sortIdle = find.widgetWithText(TextButton, 'Sort'), sortLit = find.widgetWithText(FilledButton, 'Sort');
      expect(tester.widget<TextButton>(sortIdle).onPressed, isNull);
      await tester.tap(find.text('None'));
      await tester.enterText(search, 'person 2');
      await tester.pumpAndSettle();
      await tester.tap(find.text('All'));
      await tester.enterText(search, '');
      await tester.pumpAndSettle();
      expect(named('Person 20'), findsNothing);
      expect(sortLit, findsOneWidget);
      await tester.tap(sortLit);
      await tester.pumpAndSettle();
      // In the group's order among equals.
      expect(named('Person 20'), findsOneWidget);
      expect(named('Person 25'), findsOneWidget);
      expect(named('Person 26'), findsNothing);
      expect(named('Person 3'), findsNothing);
      expect(sortLit, findsNothing);
    });
  }

  testWidgets('an expense shows who lent to whom, with its total or my share', (tester) async {
    final container = await _boot(tester, [
      groupProvider.overrideWith((ref, token) async => _group('Flat')),
      expensesProvider.overrideWith2((token) => _Listed(token, [_expense(1, 'Lunch')])),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ]);
    await _go(tester, container, '/g/tok');
    expect(find.text('\$10.00'), findsOneWidget);
    // Beside the total, who paid needs no amount of its own.
    expect(find.text('Ana paid'), findsOneWidget);
    // The total was for Ana too.
    expect(
      find.byWidgetPredicate((w) => w is Semantics && w.properties.label == 'Ana → Ana, Ben'),
      findsOneWidget,
    );
    expect(find.textContaining('lent'), findsNothing);

    container.read(settingsProvider.notifier).setMyShare(true);
    await tester.pumpAndSettle();
    expect(find.text('+\$5.00'), findsOneWidget);
    expect(find.text('Ana paid \$10.00'), findsOneWidget);
    // My share still shows everyone the expense was for.
    expect(
      find.byWidgetPredicate((w) => w is Semantics && w.properties.label == 'Ana → Ana, Ben'),
      findsOneWidget,
    );
  });

  testWidgets('an expense I am not in still shows who and how much, in gray', (tester) async {
    final group = _group('Flat');
    final trio = Group(
      token: group.token,
      name: group.name,
      currency: group.currency,
      minorDigits: group.minorDigits,
      createdAt: group.createdAt,
      members: [...group.members, Member(id: 'c', name: 'Cleo', balance: BigInt.zero)],
    );
    final taxi = Expense(
      id: 'e1',
      kind: ExpenseKind.expense,
      title: 'Taxi',
      amount: BigInt.from(1000),
      occurredAt: DateTime.utc(2026, 1, 2),
      splitMethod: SplitMethod.equal,
      payers: [ExpensePart('b', BigInt.from(1000))],
      splits: [ExpensePart('b', BigInt.from(500)), ExpensePart('c', BigInt.from(500))],
      createdAt: DateTime.utc(2026, 1, 2),
      updatedAt: DateTime.utc(2026, 1, 2),
      version: 1,
    );
    final container = await _boot(tester, [
      groupProvider.overrideWith((ref, token) async => trio),
      expensesProvider.overrideWith2((token) => _Listed(token, [taxi])),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ]);
    await _go(tester, container, '/g/tok');
    expect(find.text('not involved'), findsNothing);
    expect(find.text('Ben paid'), findsOneWidget);
    expect(
      find.byWidgetPredicate((w) => w is Semantics && w.properties.label == 'Ben → Ben, Cleo'),
      findsOneWidget,
    );
    final amount = tester.widget<Text>(find.text('\$10.00'));
    expect(amount.style?.color, tester.element(find.text('\$10.00')).bColors.settled);

    // Even with my share asked for, there is none, so the total stays.
    container.read(settingsProvider.notifier).setMyShare(true);
    await tester.pumpAndSettle();
    expect(find.text('\$10.00'), findsOneWidget);
    expect(find.text('Ben paid'), findsOneWidget);
  });

  testWidgets('several payers add up to the amount', (tester) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final container = await _boot(tester, [
      groupProvider.overrideWith((ref, token) async => _group('Flat')),
      expensesProvider.overrideWith2((token) => _Listed(token, const [])),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ]);
    await _go(tester, container, '/g/tok/expenses/new');
    await tester.tap(find.text('Several people'));
    await tester.pumpAndSettle();
    final parts = find.byWidgetPredicate((w) => w is TextField && w.decoration?.hintText == '0');
    expect(parts, findsNWidgets(2));
    await tester.enterText(parts.at(0), '4');
    await tester.enterText(parts.at(1), '6.5');
    await tester.pumpAndSettle();
    final amount = tester.widget<TextField>(
      find.byWidgetPredicate((w) => w is TextField && w.decoration?.hintText == '0.00'),
    );
    expect(amount.controller?.text, '10.50');
    expect(amount.readOnly, isTrue);
    expect(find.textContaining('left'), findsNothing);
  });

  testWidgets('Add expense steps aside while the list scrolls down', (tester) async {
    final container = await _boot(tester, [
      groupProvider.overrideWith((ref, token) async => _group('Trip')),
      expensesProvider.overrideWith2(
        (token) => _Listed(token, [for (var i = 0; i < 30; i++) Expense.fromJson(_expenseJson('e$i'), 2)]),
      ),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ]);
    await _go(tester, container, '/g/tok');
    double scale() => tester
        .widget<AnimatedScale>(
          find.ancestor(of: find.byType(FloatingActionButton), matching: find.byType(AnimatedScale)),
        )
        .scale;
    expect(scale(), 1);

    await tester.drag(find.text('Item e0'), const Offset(0, -300));
    await tester.pumpAndSettle();
    expect(scale(), 0);

    await tester.dragFrom(tester.getCenter(find.byType(TabBarView)), const Offset(0, 100));
    await tester.pumpAndSettle();
    expect(scale(), 1);
  });

  // Phones use a navigation bar and wider windows a rail: both sit in a
  // Scaffold of their own, which takes the keyboard out of this page.
  for (final (name, size) in [
    ('a small phone', const Size(320, 568)),
    ('a phone', const Size(412, 915)),
    ('a phone on its side', const Size(915, 412)),
    ('a tablet', const Size(1024, 1366)),
  ]) {
    testWidgets('Add expense steps aside while the keyboard is up on $name', (tester) async {
      tester.view.physicalSize = size * 2;
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);
      final container = await _boot(tester, [
        groupProvider.overrideWith((ref, token) async => _group('Trip')),
        expensesProvider.overrideWith2((token) => _Listed(token, [Expense.fromJson(_expenseJson('e0'), 2)])),
        groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
      ]);
      await _go(tester, container, '/g/tok');
      final fab = find.ancestor(of: find.byType(FloatingActionButton), matching: find.byType(AnimatedScale));
      expect(tester.widget<AnimatedScale>(fab).scale, 1);

      tester.view.viewInsets = FakeViewPadding(bottom: size.height);
      await tester.pumpAndSettle();
      expect(tester.widget<AnimatedScale>(fab).scale, 0);
      expect(
        tester.widget<IgnorePointer>(find.ancestor(of: fab, matching: find.byType(IgnorePointer)).first).ignoring,
        isTrue,
      );

      tester.view.resetViewInsets();
      await tester.pumpAndSettle();
      expect(tester.widget<AnimatedScale>(fab).scale, 1);
    });
  }

  /// Opens a group with one expense on a view of [size] with a status bar,
  /// and starts a search with a keyboard of [keyboard] in height.
  Future<void> searchWithKeyboard(WidgetTester tester, Size size, double keyboard) async {
    tester.view.physicalSize = size * 2;
    tester.view.devicePixelRatio = 2;
    tester.view.padding = const FakeViewPadding(top: 48);
    addTearDown(tester.view.reset);
    final container = await _boot(tester, [
      groupProvider.overrideWith((ref, token) async => _group('Trip')),
      expensesProvider.overrideWith2((token) => _Listed(token, [Expense.fromJson(_expenseJson('e0'), 2)])),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ]);
    await _go(tester, container, '/g/tok');
    expect(find.byType(AppBar), findsOneWidget);
    // Below the tabs at first on a short view: brought up with the keyboard.
    final field = find.descendant(
      of: find.byType(SearchBar, skipOffstage: false),
      matching: find.byType(EditableText, skipOffstage: false),
    );
    tester.state<EditableTextState>(field).requestKeyboard();
    await tester.pump();
    tester.view.viewInsets = FakeViewPadding(bottom: keyboard * 2);
    await tester.pumpAndSettle();
  }

  testWidgets('On a phone on its side, the search field stays above the keyboard', (tester) async {
    // 360 high, less a status bar of 24 and a keyboard of 230: 106 is left,
    // too little for the bar on top, the tabs and the field together.
    await searchWithKeyboard(tester, const Size(640, 360), 230);
    expect(find.byType(AppBar), findsNothing);
    final field = tester.getRect(find.byType(SearchBar));
    expect(field.top, greaterThanOrEqualTo(24));
    expect(field.bottom, lessThanOrEqualTo(360 - 230));
    expect(find.byType(SearchBar).hitTestable(), findsOneWidget);
    // The side rail scrolls in what height is left instead of overflowing.
    expect(find.byType(NavigationRail), findsOneWidget);

    tester.view.resetViewInsets();
    await tester.pumpAndSettle();
    expect(find.byType(AppBar), findsOneWidget);
  });

  testWidgets('An upright phone keeps the bar on top and the tabs while searching', (tester) async {
    await searchWithKeyboard(tester, const Size(360, 640), 300);
    expect(find.byType(AppBar), findsOneWidget);
    final field = tester.getRect(find.byType(SearchBar));
    expect(field.top, greaterThanOrEqualTo(24 + kToolbarHeight + 48));
    expect(field.bottom, lessThanOrEqualTo(640 - 300));
  });

  foreignTests();
}

/// Keeps every request with its body, and answers saves with an expense.
class _Saves implements HttpClientAdapter {
  final sent = <(String, Object?)>[];
  final keys = <Object?>[];

  /// Holds each save until it completes.
  Completer<void>? hold;

  /// How many saves are lost on the way.
  var lost = 0;

  /// How many saves the server refuses.
  var refused = 0;

  /// What GET /exchange-rate answers, when the server looks rates up.
  Map<String, Object?>? rate;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    sent.add(('${options.method} ${options.uri.path}', options.data));
    keys.add(options.headers['Idempotency-Key']);
    if (options.uri.path.endsWith('/exchange-rate')) {
      expect(options.uri.queryParameters, {'from': 'JPY', 'to': 'USD'});
      return _GroupServer.reply(rate ?? {'code': 'rates_off', 'message': 'no'}, rate == null ? 404 : 200);
    }
    await hold?.future;
    if (lost > 0) {
      lost--;
      throw DioException.connectionError(requestOptions: options, reason: 'lost');
    }
    if (refused > 0) {
      refused--;
      return _GroupServer.reply({'code': 'invalid_amount', 'message': 'no'}, 400);
    }
    return _GroupServer.reply(_expenseJson('e2'), options.method == 'POST' ? 201 : 200);
  }

  @override
  void close({bool force = false}) {}
}

/// Answers reminders with how many devices they reached; records only them.
class _Reminders implements HttpClientAdapter {
  _Reminders(this.devices);

  final int devices;
  final sent = <String>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (!options.uri.path.endsWith('/remind')) return _GroupServer.reply(const <Object>[], 200);
    sent.add('${options.method} ${options.uri.path}');
    return _GroupServer.reply({'devices': devices}, 200);
  }

  @override
  void close({bool force = false}) {}
}

/// 1,000 yen that came to 6.43 dollars, paid by Ana for Ana and Ben.
final _yen = Expense(
  id: 'f1',
  kind: ExpenseKind.expense,
  title: 'Ramen',
  amount: BigInt.from(643),
  occurredAt: DateTime.utc(2026, 1, 2),
  splitMethod: SplitMethod.equal,
  payers: [ExpensePart('a', BigInt.from(643), foreignAmount: BigInt.from(1000))],
  splits: [
    ExpensePart('a', BigInt.from(322), foreignAmount: BigInt.from(500)),
    ExpensePart('b', BigInt.from(321), foreignAmount: BigInt.from(500)),
  ],
  createdAt: DateTime.utc(2026, 1, 2),
  updatedAt: DateTime.utc(2026, 1, 2),
  version: 1,
  foreign: ForeignMoney('JPY', 0, BigInt.from(1000)),
);

void foreignTests() {
  test('an expense reads its foreign amounts in their own decimals', () {
    final e = Expense.fromJson({
      ..._expenseJson('f1'),
      'amount': '6.43',
      'foreign': {'currency': 'KWD', 'minorDigits': 3, 'amount': '2.100'},
      'payers': [
        {'memberId': 'a', 'amount': '6.43', 'foreignAmount': '2.100'},
      ],
      'splits': [
        {'memberId': 'a', 'amount': '3.22', 'foreignAmount': '1.050'},
        {'memberId': 'b', 'amount': '3.21', 'foreignAmount': '1.050'},
      ],
    }, 2);
    expect((e.foreign!.currency, e.foreign!.digits, e.foreign!.amount), ('KWD', 3, BigInt.from(2100)));
    expect(e.payers.single.foreignAmount, BigInt.from(2100));
    expect(e.splits.map((s) => s.foreignAmount), [BigInt.from(1050), BigInt.from(1050)]);
    // Answers from before foreign currencies have none.
    final plain = Expense.fromJson(_expenseJson('e1'), 2);
    expect(plain.foreign, isNull);
    expect(plain.payers.single.foreignAmount, isNull);
  });

  /// Ana and Ben in Flat, with [_yen] listed, saving through [server].
  Future<ProviderContainer> boot(
    WidgetTester tester,
    _Saves server, {
    Group? group,
    bool rates = false,
    CacheDb? db,
    List<Override> overrides = const [],
  }) {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final dio = Dio(BaseOptions(baseUrl: '$_server/api/v1', responseType: ResponseType.json))
      ..httpClientAdapter = server;
    return _boot(tester, [
      apiProvider.overrideWithValue(dio),
      groupProvider.overrideWith((ref, token) async => group ?? _group('Flat')),
      expensesProvider.overrideWith2((token) => _Listed(token, [_yen])),
      expenseProvider.overrideWith((ref, key) async => _yen),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
      ...overrides,
    ], info: ServerInfo(version: '1.0.0', authMode: AuthMode.link, publicUrl: _server, exchangeRates: rates), db: db);
  }

  EditableText field(WidgetTester tester, String label) => tester.widget<EditableText>(
    find.descendant(of: find.widgetWithText(TextFormField, label), matching: find.byType(EditableText)),
  );

  testWidgets('an expense paid in yen shows both amounts', (tester) async {
    final container = await boot(tester, _Saves());
    await _go(tester, container, '/g/tok');
    expect(find.text('¥1,000'), findsOneWidget);
    expect(find.text('Ana paid · \$6.43'), findsOneWidget);

    // Opened, it reads in yen, with what it came to in dollars.
    await tester.tap(find.text('Ramen'));
    await tester.pumpAndSettle();
    expect(find.text('¥1,000'), findsWidgets);
    expect(find.text('\$6.43'), findsWidgets);

    // Edited, it is in yen, with the rate worked out from the two.
    await tester.tap(find.byTooltip('Edit expense'));
    await tester.pumpAndSettle();
    expect(find.text('Paid in JPY'), findsOneWidget);
    expect(field(tester, '1 JPY in USD').controller.text, '0.00643');
    expect(field(tester, 'Total in USD').controller.text, '6.43');
  });

  Future<void> fillIn(WidgetTester tester) async {
    await tester.enterText(
      find.byWidgetPredicate((w) => w is TextField && w.decoration?.hintText == '0.00'),
      '12',
    );
    await tester.enterText(find.widgetWithText(TextFormField, 'What was it for?'), 'Sushi');
    await tester.pumpAndSettle();
  }

  for (final (name, hint) in [
    ('title', 'What was it for?'),
    ('note', 'Optional'),
    ('place', 'Where was it? (optional)'),
  ]) {
    testWidgets('changing only the $name asks before discarding a draft', (tester) async {
      final container = await boot(tester, _Saves());
      await _go(tester, container, '/g/tok/expenses/new');
      final input = find.widgetWithText(TextFormField, hint);
      await tester.ensureVisible(input);
      await tester.pumpAndSettle();
      await tester.enterText(input, 'Draft text');
      await tester.pump();
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text('Discard changes?'), findsOneWidget);
      expect(find.byType(ExpenseEditorPage), findsOneWidget);
      await tester.tap(find.text('Cancel').last);
      await tester.pumpAndSettle();
      expect(field(tester, hint).controller.text, 'Draft text');

      // Reverting the only change must allow leaving without a prompt.
      await tester.enterText(input, '');
      await tester.pump();
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text('Discard changes?'), findsNothing);
      expect(find.byType(ExpenseEditorPage), findsNothing);
    });
  }

  testWidgets('hiding every category collapses the category row', (tester) async {
    final group = Group(
      token: 'tok',
      name: 'Flat',
      currency: 'USD',
      minorDigits: 2,
      createdAt: DateTime.utc(2026),
      members: _group('Flat').members,
      categories: const [GroupCategory(id: 'food', emoji: '🍔', rgb: 0xF07C2E, builtIn: true, hidden: true)],
    );
    final container = await boot(tester, _Saves(), group: group);
    await _go(tester, container, '/g/tok/expenses/new');
    expect(
      find.byWidgetPredicate((w) => w is ListView && w.scrollDirection == Axis.horizontal),
      findsNothing,
    );
    final title = find.widgetWithText(TextFormField, 'What was it for?');
    final date = find
        .ancestor(
          of: find.byIcon(Icons.event_outlined),
          matching: find.byWidgetPredicate((w) => w is OutlinedButton),
        )
        .first;
    expect(tester.getTopLeft(date).dy - tester.getBottomLeft(title).dy, closeTo(12, 1));
  });

  testWidgets('an existing expense keeps its selected hidden category', (tester) async {
    final group = Group(
      token: 'tok',
      name: 'Flat',
      currency: 'USD',
      minorDigits: 2,
      createdAt: DateTime.utc(2026),
      members: _group('Flat').members,
      categories: const [GroupCategory(id: 'food', emoji: '🍔', rgb: 0xF07C2E, builtIn: true, hidden: true)],
    );
    final expense = Expense.fromJson({..._expenseJson('e1'), 'categoryId': 'food'}, 2);
    final container = await _boot(tester, [
      groupProvider.overrideWith((ref, token) async => group),
      expenseProvider.overrideWith((ref, key) async => expense),
      expensesProvider.overrideWith2((token) => _Listed(token, const [])),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ]);
    await _go(tester, container, '/g/tok/expenses/e1/edit');
    final chip = find.widgetWithText(ChoiceChip, 'Food & drink');
    expect(chip, findsOneWidget);
    expect(tester.widget<ChoiceChip>(chip).selected, isTrue);
  });

  testWidgets('saving again after a lost answer repeats the same save', (tester) async {
    final server = _Saves()..lost = 1;
    final container = await boot(tester, server);
    await _go(tester, container, '/g/tok/expenses/new');
    await fillIn(tester);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(server.keys, hasLength(2));
    expect(server.keys.first, isNotNull);
    expect(server.keys.last, server.keys.first);
    expect(find.byType(ExpenseEditorPage), findsNothing);
  });

  testWidgets('a new expense saved offline waits on the device until the server is back', (tester) async {
    final db = _memoryDb();
    final server = _Saves()..lost = 1;
    final container = await boot(
      tester,
      server,
      db: db,
      overrides: [
        serverProbeProvider.overrideWithValue((url) async => throw const ProbeException(ProbeError.unreachable)),
      ],
    );
    await _go(tester, container, '/g/tok/expenses/new');
    await fillIn(tester);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.byType(ExpenseEditorPage), findsNothing);
    expect(find.text("Saved on this device. It will upload when you're back online."), findsOneWidget);
    expect(find.widgetWithText(PendingTile, 'Sushi'), findsOneWidget);
    expect(find.text('Waiting to upload'), findsOneWidget);
    expect(find.textContaining('1 item waiting to upload.'), findsOneWidget);
    final row = (await db.select(db.pendingWrites).get()).single;
    expect((row.groupToken, row.member, row.path, row.key), ('tok', 'a', '/expenses', server.keys.single));

    // Back online, it goes as the same save, so a lost answer adds it once.
    container.read(offlineProvider.notifier).set(false);
    await tester.pumpAndSettle();
    expect(server.keys, hasLength(2));
    expect(server.keys.last, server.keys.first);
    expect(server.sent.last.$1, 'POST /api/v1/g/tok/expenses');
    expect(await db.select(db.pendingWrites).get(), isEmpty);
    expect(find.byType(PendingTile), findsNothing);
  });

  testWidgets('a receipt photo keeps a new expense from waiting offline', (tester) async {
    final db = _memoryDb();
    final server = _Saves()..lost = 1;
    ImagePickerPlatform.instance = _Camera();
    final container = await boot(tester, server, db: db);
    await _go(tester, container, '/g/tok/expenses/new');
    await fillIn(tester);
    await tester.ensureVisible(find.text('Take a photo'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Take a photo'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.byType(ExpenseEditorPage), findsOneWidget);
    expect(find.textContaining("A receipt photo can't be saved offline."), findsOneWidget);
    expect(await db.select(db.pendingWrites).get(), isEmpty);
  });

  testWidgets('a change after a lost answer gets the save back, then changes it', (tester) async {
    final server = _Saves()..lost = 1;
    final container = await boot(tester, server);
    await _go(tester, container, '/g/tok/expenses/new');
    await fillIn(tester);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    // What was added may be there already, so it can't turn into a schedule.
    expect(find.widgetWithText(ChoiceChip, 'Weekly', skipOffstage: false), findsNothing);

    await tester.enterText(find.widgetWithText(TextFormField, 'Sushi'), 'Sashimi');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(server.sent.map((s) => s.$1), [
      'POST /api/v1/g/tok/expenses',
      'POST /api/v1/g/tok/expenses',
      'PUT /api/v1/g/tok/expenses/e2',
    ]);
    expect(server.keys[1], server.keys[0]);
    expect(server.sent[1].$2, containsPair('title', 'Sushi'));
    expect(server.sent[2].$2, containsPair('title', 'Sashimi'));
    expect(server.sent[2].$2, containsPair('version', 1));
    expect(find.byType(ExpenseEditorPage), findsNothing);
  });

  testWidgets('a refused save adds nothing, so the next one sends what the form holds', (tester) async {
    final server = _Saves()..refused = 1;
    final container = await boot(tester, server);
    await _go(tester, container, '/g/tok/expenses/new');
    await fillIn(tester);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextFormField, 'Sushi'), 'Sashimi');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(server.sent.map((s) => s.$1), ['POST /api/v1/g/tok/expenses', 'POST /api/v1/g/tok/expenses']);
    expect(server.sent.last.$2, containsPair('title', 'Sashimi'));
    expect(find.byType(ExpenseEditorPage), findsNothing);
  });

  testWidgets('going back during a save neither asks nor loses it', (tester) async {
    final server = _Saves()..hold = Completer();
    final container = await boot(tester, server);
    await _go(tester, container, '/g/tok');
    unawaited(container.read(routerProvider).push('/g/tok/expenses/new'));
    await tester.pumpAndSettle();
    await fillIn(tester);
    await tester.tap(find.text('Save'));
    await tester.pump();

    await tester.binding.handlePopRoute();
    await tester.pump();
    expect(find.text('Discard changes?'), findsNothing);
    expect(find.byType(ExpenseEditorPage), findsOneWidget);

    server.hold!.complete();
    await tester.pumpAndSettle();
    expect(server.sent, hasLength(1));
    expect(find.byType(ExpenseEditorPage), findsNothing);
  });

  testWidgets('an amount follows a currency without decimals', (tester) async {
    final container = await boot(tester, _Saves());
    await _go(tester, container, '/g/tok/expenses/new');
    await tester.enterText(find.byWidgetPredicate((w) => w is TextField && w.decoration?.hintText == '0.00'), '12.00');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Paid in USD'));
    await tester.pumpAndSettle();
    await tester.enterText(find.descendant(of: find.byType(BottomSheet), matching: find.byType(TextField)), 'JPY');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Japanese Yen'));
    await tester.pumpAndSettle();

    final amount = find.byWidgetPredicate((w) => w is TextField && w.decoration?.hintText == '0');
    expect(tester.widget<TextField>(amount).controller?.text, '12');
    await tester.enterText(amount, '125');
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(amount).controller?.text, '125');
  });

  testWidgets('a group with its features off adds none of them', (tester) async {
    final flat = _group('Flat');
    final off = Group(
      token: flat.token,
      name: flat.name,
      currency: flat.currency,
      minorDigits: flat.minorDigits,
      createdAt: flat.createdAt,
      members: flat.members,
      features: const GroupFeatures(foreignCurrency: false, recurring: false, places: false, receipts: false),
    );
    final container = await boot(tester, _Saves(), group: off);
    await _go(tester, container, '/g/tok/expenses/new');

    expect(find.text('Paid in USD', skipOffstage: false), findsNothing);
    expect(find.text('Location', skipOffstage: false), findsNothing);
    expect(find.text('Receipt', skipOffstage: false), findsNothing);
    expect(find.text('Repeat', skipOffstage: false), findsNothing);
  });

  testWidgets('an entry from a newer version shows but is not changed', (tester) async {
    final server = _Saves();
    tester.view.physicalSize = const Size(1200, 3000);
    addTearDown(tester.view.reset);
    final dio = Dio(BaseOptions(baseUrl: '$_server/api/v1', responseType: ResponseType.json))
      ..httpClientAdapter = server;
    final newer = Expense.fromJson({..._expenseJson('e1'), 'splitMethod': 'percent'}, 2);
    final container = await _boot(tester, [
      apiProvider.overrideWithValue(dio),
      groupProvider.overrideWith((ref, token) async => _group('Flat')),
      expenseProvider.overrideWith((ref, key) async => newer),
      groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
    ]);
    await _go(tester, container, '/g/tok/expenses/e1/edit');

    expect(find.text('Made with a newer version'), findsOneWidget);
    expect(find.text('Save'), findsNothing);
  });

  testWidgets('a new expense in yen starts from the rate the server looks up', (tester) async {
    final server = _Saves()
      ..rate = {'rate': '0.0065', 'source': 'frankfurter', 'updatedAt': '2026-11-03T12:00:00Z'};
    final container = await boot(tester, server, rates: true);
    await _go(tester, container, '/g/tok/expenses/new');
    await tester.enterText(find.byWidgetPredicate((w) => w is TextField && w.decoration?.hintText == '0.00'), '13');
    await tester.tap(find.text('Paid in USD'));
    await tester.pumpAndSettle();
    await tester.enterText(find.descendant(of: find.byType(BottomSheet), matching: find.byType(TextField)), 'JPY');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Japanese Yen'));
    await tester.pumpAndSettle();
    expect(server.sent.map((s) => s.$1), contains('GET /api/v1/exchange-rate'));
    expect(field(tester, '1 JPY in USD').controller.text, '0.0065');
    expect(field(tester, 'Total in USD').controller.text, '0.08');
    expect(find.textContaining('Rate from Frankfurter, Nov 3, 2026.'), findsOneWidget);

    // A rate typed over it is no longer the looked-up one.
    await tester.enterText(find.widgetWithText(TextFormField, '1 JPY in USD'), '0.007');
    await tester.pumpAndSettle();
    expect(find.textContaining('Rate from Frankfurter'), findsNothing);
  });

  testWidgets('without the server rate the group\'s last rate stays', (tester) async {
    final server = _Saves();
    final container = await boot(tester, server, rates: true);
    await _go(tester, container, '/g/tok/expenses/new');
    await tester.tap(find.text('Paid in USD'));
    await tester.pumpAndSettle();
    await tester.enterText(find.descendant(of: find.byType(BottomSheet), matching: find.byType(TextField)), 'JPY');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Japanese Yen'));
    await tester.pumpAndSettle();
    expect(field(tester, '1 JPY in USD').controller.text, '0.00643');
    expect(find.textContaining('Rate from'), findsNothing);
  });

  testWidgets('a new expense in yen starts from the last rate and saves what it came to', (tester) async {
    final server = _Saves();
    final container = await boot(tester, server);
    // A new one starts from that rate.
    await _go(tester, container, '/g/tok/expenses/new');
    await tester.tap(find.text('Paid in USD'));
    await tester.pumpAndSettle();
    await tester.enterText(find.descendant(of: find.byType(BottomSheet), matching: find.byType(TextField)), 'JPY');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Japanese Yen'));
    await tester.pumpAndSettle();
    expect(field(tester, '1 JPY in USD').controller.text, '0.00643');
    await tester.enterText(find.byWidgetPredicate((w) => w is TextField && w.decoration?.hintText == '0'), '2000');
    await tester.pumpAndSettle();
    expect(field(tester, 'Total in USD').controller.text, '12.86');
    // What the card was charged wins over the rate.
    await tester.enterText(find.widgetWithText(TextFormField, 'Total in USD'), '12.90');
    await tester.pumpAndSettle();
    expect(field(tester, '1 JPY in USD').controller.text, '0.00645');
    await tester.enterText(find.widgetWithText(TextFormField, 'What was it for?'), 'Sushi');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    final (request, body) = server.sent.single;
    expect(request, 'POST /api/v1/g/tok/expenses');
    expect(body, containsPair('amount', '12.90'));
    expect(body, containsPair('foreign', {'currency': 'JPY', 'amount': '2000'}));
    expect(body, containsPair('payers', [
      {'memberId': 'a', 'amount': '2000'},
    ]));
  });
}
