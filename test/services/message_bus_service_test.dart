import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxdo/providers/message_bus/topic_tracking_providers.dart';

void main() {
  setUp(() {
    debugDefaultTargetPlatformOverride = null;
  });

  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
  });

  group('iOS reduced realtime policy', () {
    test('reduces global realtime channels on iOS', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;

      expect(shouldReduceGlobalRealtimeOnIOS, isTrue);
    });

    test('keeps global realtime channels on Android', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;

      expect(shouldReduceGlobalRealtimeOnIOS, isFalse);
    });
  });
}
