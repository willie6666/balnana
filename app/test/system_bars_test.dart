import 'package:balnana/ui/widgets/system_bars.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('the navigation bar is see-through, with buttons that stand out against the app', () {
    final light = navigationBarStyle(Brightness.light);
    expect(light.systemNavigationBarColor, const Color(0x00000000));
    expect(light.systemNavigationBarIconBrightness, Brightness.dark);
    expect(navigationBarStyle(Brightness.dark).systemNavigationBarIconBrightness, Brightness.light);
  });

  testWidgets("the bar follows the app's theme, not the phone's", (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(brightness: Brightness.light),
        darkTheme: ThemeData(brightness: Brightness.dark),
        themeMode: ThemeMode.dark,
        builder: (context, child) => SystemBars(child: child!),
        home: const SizedBox(),
      ),
    );
    final region = tester.widget<AnnotatedRegion<SystemUiOverlayStyle>>(
      find.byType(AnnotatedRegion<SystemUiOverlayStyle>),
    );
    expect(region.value.systemNavigationBarIconBrightness, Brightness.light);
  });
}
