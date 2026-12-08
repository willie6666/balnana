import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/l10n.dart';
import '../../core/prefs.dart';
import '../tokens.dart';

/// The official server's web app, whose groups the Google Play app opens.
/// Other servers' groups need the app pointed at them first, so the bar
/// stays off there.
const officialAppHost = 'app.balnana.com';

/// The app on Google Play. The referrer shows in Play Console how many
/// installs came from the bar.
final playStoreUrl = Uri.parse(
  'https://play.google.com/store/apps/details?id=com.balnana.app'
  '&referrer=utm_source%3Dbalnana_web%26utm_medium%3Dget_app_bar',
);

const _dismissedKey = 'getAppBarDismissed';

/// Whether to suggest the Android app: on the web, in a browser on Android,
/// on the official server, until it is dismissed or followed once.
bool getAppBarShown({
  required bool web,
  required TargetPlatform platform,
  required String host,
  required bool dismissed,
}) => web && platform == TargetPlatform.android && host == officialAppHost && !dismissed;

/// Puts a bar suggesting the Android app above [child] when
/// [getAppBarShown]. People mostly reach the web app from a group link sent
/// in a chat, which chat apps open in their own browser even when the app is
/// installed.
class GetAppBar extends ConsumerStatefulWidget {
  const GetAppBar({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<GetAppBar> createState() => _GetAppBarState();
}

class _GetAppBarState extends ConsumerState<GetAppBar> {
  late bool _shown = getAppBarShown(
    web: kIsWeb,
    platform: defaultTargetPlatform,
    host: Uri.base.host,
    dismissed: ref.read(prefsProvider).getBool(_dismissedKey) ?? false,
  );

  void _hide() {
    ref.read(prefsProvider).setBool(_dismissedKey, true);
    setState(() => _shown = false);
  }

  Future<void> _open() async {
    _hide();
    await launchUrl(playStoreUrl, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final media = MediaQuery.of(context);
    return Column(
      children: [
        if (_shown)
          Material(
            color: scheme.secondaryContainer,
            child: Padding(
              padding: EdgeInsets.only(
                top: media.padding.top,
                left: media.padding.left,
                right: media.padding.right,
              ),
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(BSpace.s16, BSpace.s4, BSpace.s4, BSpace.s4),
                child: Row(
                  children: [
                    Icon(Icons.install_mobile_outlined, size: 20, color: scheme.onSecondaryContainer),
                    const SizedBox(width: BSpace.s12),
                    Expanded(
                      child: Text(
                        l10n.getAppBar,
                        style: Theme.of(context).textTheme.bodyMedium
                            ?.copyWith(color: scheme.onSecondaryContainer),
                      ),
                    ),
                    TextButton(onPressed: _open, child: Text(l10n.getAppAction)),
                    IconButton(
                      onPressed: _hide,
                      tooltip: l10n.getAppDismiss,
                      icon: Icon(Icons.close, color: scheme.onSecondaryContainer),
                    ),
                  ],
                ),
              ),
            ),
          ),
        Expanded(
          // The same tree with the bar or without, so hiding it does not
          // rebuild the app beneath.
          child: MediaQuery(data: _shown ? media.removePadding(removeTop: true) : media, child: widget.child),
        ),
      ],
    );
  }
}
