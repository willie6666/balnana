import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n.dart';
import '../tokens.dart';

/// Puts a Done bar above the keyboard while a number field has focus on
/// iOS, whose number pads have no key that closes them. Every number field
/// in the app gets it, without each one asking.
///
/// The bar's height is added to the keyboard's, so pages make room for it
/// as they do for the keyboard, and the focused field stays in sight.
class NumberPadDone extends StatefulWidget {
  const NumberPadDone({super.key, required this.child, this.platform});

  final Widget child;

  /// Stands in for [defaultTargetPlatform] in tests.
  final TargetPlatform? platform;

  static const height = 44.0;

  @override
  State<NumberPadDone> createState() => _NumberPadDoneState();
}

class _NumberPadDoneState extends State<NumberPadDone> {
  var _numberFocused = false;

  bool get _ios => !kIsWeb && (widget.platform ?? defaultTargetPlatform) == TargetPlatform.iOS;

  @override
  void initState() {
    super.initState();
    FocusManager.instance.addListener(_focusChanged);
  }

  @override
  void dispose() {
    FocusManager.instance.removeListener(_focusChanged);
    super.dispose();
  }

  void _focusChanged() {
    final focused = _ios && _isNumberField(FocusManager.instance.primaryFocus);
    if (focused != _numberFocused) setState(() => _numberFocused = focused);
  }

  /// Whether [node] is a text field that opens a number pad.
  static bool _isNumberField(FocusNode? node) {
    final context = node?.context;
    if (context == null || !context.mounted) return false;
    final field = context.findAncestorWidgetOfExactType<EditableText>();
    return field != null && !field.readOnly && field.keyboardType.index == TextInputType.number.index;
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final keyboard = media.viewInsets.bottom;
    final show = _numberFocused && keyboard > 0;
    final scheme = Theme.of(context).colorScheme;
    // The same tree either way, so showing the bar keeps the pages' state.
    return Stack(
      fit: StackFit.expand,
      children: [
        MediaQuery(
          data: show
              ? media.copyWith(viewInsets: media.viewInsets.copyWith(bottom: keyboard + NumberPadDone.height))
              : media,
          child: widget.child,
        ),
        if (show)
          Positioned(
            left: 0,
            right: 0,
            bottom: keyboard,
            height: NumberPadDone.height,
            child: Material(
              color: scheme.surfaceContainerHigh,
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(end: BSpace.s8),
                  child: TextButton(
                    onPressed: () => FocusManager.instance.primaryFocus?.unfocus(),
                    child: Text(context.l10n.commonDone),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
