import 'package:balnana/ui/widgets/get_app_bar.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the bar shows only on the official web app in a browser on Android', () {
    bool shown({
      bool web = true,
      TargetPlatform platform = TargetPlatform.android,
      String host = officialAppHost,
      bool dismissed = false,
    }) => getAppBarShown(web: web, platform: platform, host: host, dismissed: dismissed);

    expect(shown(), isTrue);
    expect(shown(web: false), isFalse, reason: 'the app itself');
    expect(shown(platform: TargetPlatform.iOS), isFalse);
    expect(shown(platform: TargetPlatform.linux), isFalse);
    expect(
      shown(host: 'split.example.com'),
      isFalse,
      reason: "the Play app doesn't open other servers' groups",
    );
    expect(shown(dismissed: true), isFalse);
  });

  test('the Play link opens the app and says where the install came from', () {
    expect(playStoreUrl.host, 'play.google.com');
    expect(playStoreUrl.queryParameters['id'], 'com.balnana.app');
    expect(playStoreUrl.queryParameters['referrer'], 'utm_source=balnana_web&utm_medium=get_app_bar');
  });
}
