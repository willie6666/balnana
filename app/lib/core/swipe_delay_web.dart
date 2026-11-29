import 'dart:async';
import 'dart:js_interop';

import 'package:flutter/foundation.dart';
import 'package:web/web.dart' as web;

/// Lets a swipe that starts on a list row or a button scroll at once.
///
/// With semantics on, the engine holds back a touch on anything tappable for
/// 200 ms, to learn whether the browser reports a click for it, so a list
/// stays still under the finger and then jumps. It does that only for
/// elements marked `flt-tappable`, so the mark is hidden while the engine
/// looks at the touch, and put back as soon as it has.
///
/// The touch then reaches Flutter as it happens, and Flutter decides whether
/// it was a tap. The browser's click that follows it is kept from the element,
/// which would otherwise tap it a second time however late the click comes.
/// A screen reader's click, with no touch before it, still arrives.
///
/// Only on Android: iOS Safari times its clicks its own way, and this has
/// not been tried there.
void skipSwipeDelay() {
  if (defaultTargetPlatform != TargetPlatform.android) return;
  // Capturing on the window comes before the engine's own listeners, and
  // bubbling to it after them.
  web.window.addEventListener('pointerdown', _hideMark.toJS, true.toJS);
  web.window.addEventListener('pointerdown', _restoreMark.toJS);
  web.window.addEventListener('pointerup', _onPointerUp.toJS, true.toJS);
  web.window.addEventListener('pointercancel', _onPointerCancel.toJS, true.toJS);
  web.window.addEventListener('click', _onClick.toJS, true.toJS);
}

/// The longest a browser takes to follow a touch with its click.
const _clickAfter = 700;

/// The element whose mark is hidden while the engine looks at its touch.
web.Element? _hidden;

/// The element a touch passed on to Flutter, until its click.
web.Element? _touched;

/// When that touch ended, by the events' clock.
double? _touchEnded;

void _hideMark(web.PointerEvent event) {
  if (event.pointerType != 'touch') return;
  // A new touch has the last one's click behind it.
  _forget();
  final path = event.composedPath().toDart;
  if (path.isEmpty || !path.first.isA<web.Element>()) return;
  final target = path.first as web.Element;
  if (!target.hasAttribute('flt-tappable')) return;
  _restore();
  target.removeAttribute('flt-tappable');
  _hidden = target;
  _touched = target;
  _touchEnded = null;
  // Should the event not bubble to the window, back once it is done.
  Timer.run(_restore);
}

void _restoreMark(web.PointerEvent event) => _restore();

void _restore() {
  _hidden?.setAttribute('flt-tappable', '');
  _hidden = null;
}

void _onPointerUp(web.PointerEvent event) {
  if (event.pointerType == 'touch' && _touched != null) _touchEnded = event.timeStamp;
}

void _onPointerCancel(web.PointerEvent event) {
  if (event.pointerType == 'touch') _forget();
}

void _onClick(web.MouseEvent event) {
  final touched = _touched;
  final ended = _touchEnded;
  if (touched == null || ended == null) return;
  _forget();
  if (event.timeStamp - ended > _clickAfter) return;
  final path = event.composedPath().toDart;
  if (!path.any((e) => e.isA<web.Node>() && (e as web.Node).isSameNode(touched))) return;
  // Flutter has had the touch: a click on the element would tap it again.
  event.stopPropagation();
}

void _forget() {
  _touched = null;
  _touchEnded = null;
}
