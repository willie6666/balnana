import 'package:balnana/app.dart';
import 'package:balnana/core/money.dart';
import 'package:balnana/core/offline_cache.dart';
import 'package:balnana/core/prefs.dart';
import 'package:balnana/core/router.dart';
import 'package:balnana/core/server.dart';
import 'package:balnana/data/live.dart';
import 'package:balnana/data/models.dart';
import 'package:balnana/data/providers.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _server = 'https://split.example.com';

Group _group() => Group(
  token: 'tok',
  name: 'Summer Road Trip Across Japan',
  currency: 'TWD',
  minorDigits: 2,
  createdAt: DateTime.utc(2026),
  members: [
    Member(id: 'a', name: 'Tester', balance: BigInt.from(13282076)),
    Member(id: 'b', name: 'Alexandra Konstantinopoulou', balance: BigInt.from(-437001)),
    Member(id: 'c', name: 'Christopher', balance: BigInt.from(-12845075)),
    Member(id: 'd', name: 'Ben', balance: BigInt.zero),
  ],
);

Map<String, Object?> _expenseJson(String id, String title, String amount) => {
  'id': id,
  'kind': 'expense',
  'title': title,
  'amount': amount,
  'occurredAt': '2026-01-02T10:00:00Z',
  'splitMethod': 'equal',
  'categoryId': 'food',
  'payers': [
    {'memberId': 'a', 'amount': amount},
  ],
  'splits': [
    {'memberId': 'a', 'amount': amount},
  ],
  'createdAt': '2026-01-02T10:00:00Z',
  'updatedAt': '2026-01-02T10:00:00Z',
  'version': 1,
};

final _expenses = [
  Expense.fromJson(
    _expenseJson('e1', 'Ryokan in Hakone with breakfast and dinner for everyone', '48600.00'),
    2,
  ),
  Expense.fromJson(_expenseJson('e2', 'Shinkansen tickets Tokyo to Kyoto', '29880.00'), 2),
  Expense.fromJson(_expenseJson('e3', 'Rental car', '1234567.89'), 2),
  Expense.fromJson(_expenseJson('e4', 'Bubble tea', '195.00'), 2),
];

class _Listed extends ExpensesNotifier {
  _Listed(super.token);

  @override
  Future<ExpenseList> build() async => ExpenseList(_expenses, null);
}

/// The app's own font: the test font draws every letter as a square, far
/// wider than real text, and would report overflows no one sees.
Future<void> _loadFonts() async {
  final jakarta = FontLoader('PlusJakartaSans');
  for (final weight in ['Regular', 'Medium', 'SemiBold', 'Bold', 'ExtraBold']) {
    jakarta.addFont(rootBundle.load('assets/fonts/PlusJakartaSans-$weight.ttf'));
  }
  await jakarta.load();
}

/// Screens of iPhones and iPads in points, upright and on their side, and an
/// iPad's narrowest split view.
const _sizes = <String, Size>{
  'iPhone SE 1st gen 320x568': Size(320, 568),
  'iPhone SE 375x667': Size(375, 667),
  'iPhone 17e 390x844': Size(390, 844),
  'iPhone 17 402x874': Size(402, 874),
  'iPhone Air 420x912': Size(420, 912),
  'iPhone 18 Pro Max 440x956': Size(440, 956),
  'iPhone SE landscape 667x375': Size(667, 375),
  'iPhone 18 Pro Max landscape 956x440': Size(956, 440),
  'iPad mini 744x1133': Size(744, 1133),
  'iPad mini landscape 1133x744': Size(1133, 744),
  'iPad Pro 13 1032x1376': Size(1032, 1376),
  'iPad Pro 13 landscape 1376x1032': Size(1376, 1032),
  'iPad split view 1/3 320x1032': Size(320, 1032),
};

/// The default text size, iOS's largest standard size, and one of its larger
/// accessibility sizes.
const _scales = [1.0, 1.35, 2.0];

void main() {
  setUpAll(_loadFonts);

  for (final MapEntry(key: name, value: size) in _sizes.entries) {
    for (final scale in _scales) {
      testWidgets('$name at text x$scale', (tester) async {
        tester.view.physicalSize = size * 3;
        tester.view.devicePixelRatio = 3;
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

        final problems = <String>[];
        final previous = FlutterError.onError;
        var page = 'start';
        FlutterError.onError = (details) {
          final first = details.exceptionAsString().split('\n').first;
          final full = details.toString();
          final where = RegExp(r'(file:///[^\s:]+/lib/[^\s]+:\d+:\d+)')
              .allMatches(full)
              .map((m) => m[1]!.split('/lib/').last)
              .take(2)
              .join(' <- ');
          problems.add('$page: $first @ $where');
        };
        try {
          SharedPreferences.setMockInitialValues({
            'settings.server': _server,
            'groups.known':
                '[{"server":"$_server","token":"tok","memberId":"a","addedAt":"2026-01-01T00:00:00Z"}]',
          });
          final prefs = await SharedPreferences.getInstance();
          await tester.pumpWidget(
            ProviderScope(
              retry: (retryCount, error) => null,
              overrides: [
                prefsProvider.overrideWithValue(prefs),
                cacheDbProvider.overrideWithValue(null),
                serverInfoProvider.overrideWithValue(
                  const AsyncValue.data(
                    ServerInfo(version: '1.0.0', authMode: AuthMode.link, publicUrl: _server),
                  ),
                ),
                summariesProvider.overrideWith((ref) async => const Summaries(groups: [], missing: [])),
                groupProvider.overrideWith((ref, token) async => _group()),
                groupEventsProvider.overrideWithValue((dio, token) => const Stream.empty()),
                expensesProvider.overrideWith2(_Listed.new),
                expenseProvider.overrideWith((ref, key) async => _expenses.first),
                balancesProvider.overrideWith(
                  (ref, token) async => Balances(
                    nets: {
                      'a': BigInt.from(13282076),
                      'b': BigInt.from(-437001),
                      'c': BigInt.from(-12845075),
                    },
                    transfers: [
                      Transfer('c', 'a', BigInt.from(12845075)),
                      Transfer('b', 'a', BigInt.from(437001)),
                    ],
                  ),
                ),
                statsProvider.overrideWith(
                  (ref, key) async => GroupStats(
                    total: BigInt.from(131475089),
                    count: 4,
                    categories: [(category: 'food', amount: BigInt.from(131475089), count: 4)],
                    members: [
                      (member: 'a', paid: BigInt.from(131475089), share: BigInt.from(32868772)),
                      (member: 'b', paid: BigInt.zero, share: BigInt.from(32868772)),
                    ],
                    months: [(month: DateTime(2026), amount: BigInt.from(131475089))],
                  ),
                ),
              ],
              child: const BalnanaApp(),
            ),
          );
          await tester.pumpAndSettle();
          final router = ProviderScope.containerOf(tester.element(find.byType(BalnanaApp)))
              .read(routerProvider);

          Future<void> visit(String label, String path, {int scrolls = 4}) async {
            page = label;
            router.go(path);
            await tester.pumpAndSettle();
            // Build what lies further down too.
            for (var i = 0; i < scrolls; i++) {
              final scrollables = find.byType(Scrollable);
              if (scrollables.evaluate().isEmpty) break;
              await tester.dragFrom(Offset(size.width / 2, size.height * 0.7), Offset(0, -size.height * 0.5));
              await tester.pumpAndSettle();
            }
          }

          await visit('group', '/g/tok');
          page = 'spending';
          router.go('/g/tok');
          await tester.pumpAndSettle();
          final spending = find.text('Spending');
          if (spending.evaluate().isNotEmpty) {
            await tester.tap(spending.first, warnIfMissed: false);
            await tester.pumpAndSettle();
          }
          await visit('expense detail', '/g/tok/expenses/e1');
          await visit('new expense', '/g/tok/expenses/new', scrolls: 6);
          await visit('group settings', '/g/tok/settings', scrolls: 6);
          await visit('settings', '/settings', scrolls: 6);
          await visit('activity', '/activity');
        } finally {
          FlutterError.onError = previous;
        }
        expect(problems.toSet(), isEmpty, reason: 'nothing overflows the screen');
      });
    }
  }
}
