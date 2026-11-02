import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/utils/cursor_provider.dart';
import 'package:portfolio/utils/theme_provider.dart';
import 'package:portfolio/view/home_screen.dart';
import 'package:provider/provider.dart';

void main() {
  const mobileSizes = [
    Size(320, 568), // iPhone 5/SE legacy
    Size(360, 780), // Standard budget Android
    Size(375, 812), // iPhone X/11 Pro/12 Mini
    Size(390, 844), // iPhone 14/15
    Size(412, 915), // Pixel 7 / Samsung S-series
  ];

  for (final size in mobileSizes) {
    testWidgets('Renders HomeScreen on mobile size (${size.width}x${size.height}) without layout overflow', (WidgetTester tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final List<String> overflowErrors = [];
      final originalOnError = FlutterError.onError;
      FlutterError.onError = (FlutterErrorDetails details) {
        if (details.toString().contains('overflowed')) {
          overflowErrors.add(details.toString());
        }
        originalOnError?.call(details);
      };

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => ThemeProvider()),
            ChangeNotifierProvider(create: (_) => CursorProvider()),
          ],
          child: const MaterialApp(
            home: HomeScreen(),
          ),
        ),
      );

      // Advance frames with discrete steps since there are looping animations
      for (int i = 0; i < 5; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }

      final scrollable = find.byType(Scrollable).first;

      // Scroll across all sections
      for (int i = 0; i < 8; i++) {
        await tester.fling(scrollable, const Offset(0, -600), 500);
        for (int p = 0; p < 3; p++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
      }

      FlutterError.onError = originalOnError;

      if (overflowErrors.isNotEmpty) {
        // ignore: avoid_print
        print("OVERFLOWS_ON_${size.width}x${size.height}: ${overflowErrors.length}");
        for (final err in overflowErrors) {
          // ignore: avoid_print
          print(err);
        }
      }

      expect(overflowErrors, isEmpty, reason: "RenderFlex overflows occurred on ${size.width}x${size.height}");
    });
  }
}
