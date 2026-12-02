import 'package:balnana/l10n/app_localizations.dart';
import 'package:balnana/ui/widgets/number_pad_done.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// A number field and a text field, with the keyboard [keyboard] high.
Widget _fields(TargetPlatform platform, {double keyboard = 300}) => MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  builder: (context, child) => MediaQuery(
    data: MediaQuery.of(context).copyWith(viewInsets: EdgeInsets.only(bottom: keyboard)),
    child: NumberPadDone(platform: platform, child: child!),
  ),
  home: const Scaffold(
    body: Column(
      children: [
        TextField(key: Key('amount'), keyboardType: TextInputType.numberWithOptions(decimal: true)),
        TextField(key: Key('title')),
      ],
    ),
  ),
);

void main() {
  testWidgets('a number field on iOS gets a Done bar that closes the keyboard', (tester) async {
    await tester.pumpWidget(_fields(TargetPlatform.iOS));
    await tester.pumpAndSettle();
    expect(find.text('Done'), findsNothing);

    await tester.tap(find.byKey(const Key('amount')));
    await tester.pump();
    expect(find.text('Done'), findsOneWidget);
    // Pages below make room for the bar as for the keyboard.
    final inner = MediaQuery.viewInsetsOf(tester.element(find.byType(Scaffold)));
    expect(inner.bottom, 300 + NumberPadDone.height);

    await tester.tap(find.text('Done'));
    await tester.pump();
    expect(FocusManager.instance.primaryFocus?.context?.widget, isNot(isA<EditableText>()));
    expect(find.text('Done'), findsNothing);
  });

  testWidgets('a text field, or another platform, gets no Done bar', (tester) async {
    await tester.pumpWidget(_fields(TargetPlatform.iOS));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('title')));
    await tester.pump();
    expect(find.text('Done'), findsNothing);

    await tester.pumpWidget(_fields(TargetPlatform.android));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('amount')));
    await tester.pump();
    expect(find.text('Done'), findsNothing);
  });

  testWidgets('no Done bar shows until the keyboard is up', (tester) async {
    await tester.pumpWidget(_fields(TargetPlatform.iOS, keyboard: 0));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('amount')));
    await tester.pump();
    expect(find.text('Done'), findsNothing);
  });
}
