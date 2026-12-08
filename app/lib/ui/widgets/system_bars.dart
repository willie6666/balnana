import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// How the Android navigation bar looks in an app of [brightness]: see-through,
/// so the app shows beneath it as it does from Android 15 on, with buttons
/// that stand out against the app. On Android 10 and later the system still
/// puts a light shade behind three-button navigation.
SystemUiOverlayStyle navigationBarStyle(Brightness brightness) => SystemUiOverlayStyle(
  systemNavigationBarColor: const Color(0x00000000),
  systemNavigationBarDividerColor: const Color(0x00000000),
  systemNavigationBarIconBrightness: brightness == Brightness.dark ? Brightness.light : Brightness.dark,
);

/// Styles the navigation bar for the app's theme, which can differ from the
/// phone's. MainActivity has the app draw beneath the bar on every Android
/// version; on earlier ones the bar otherwise stays black.
class SystemBars extends StatelessWidget {
  const SystemBars({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: navigationBarStyle(Theme.of(context).brightness),
    child: child,
  );
}
