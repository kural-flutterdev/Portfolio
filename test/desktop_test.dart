import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/utils/cursor_provider.dart';
import 'package:portfolio/utils/theme_provider.dart';
import 'package:portfolio/view/home_screen.dart';
import 'package:provider/provider.dart';

void main() {
  const desktopSizes = [
    Size(768, 1024),  // iPad portrait / small tablet
    Size(1024, 768),  // iPad landscape / small desktop
    Size(1280, 800),  // Standard laptop
    Size(1440, 900),  // MacBook
    Size(1920, 1080), // FHD desktop
  ];

  for (final size in desktopSizes) {
    testWidgets('Renders HomeScreen on desktop size (${size.width}x${size.height})', (WidgetTester tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final List<String> errors = [];
      final originalOnError = FlutterError.onError;
      FlutterError.onError = (FlutterErrorDetails details) {
        errors.add(details.toString());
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

      for (int i = 0; i < 5; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }

      final scrollable = find.byType(Scrollable).first;
      for (int i = 0; i < 10; i++) {
        await tester.fling(scrollable, const Offset(0, -600), 500);
        for (int p = 0; p < 3; p++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
      }

      FlutterError.onError = originalOnError;
      expect(errors, isEmpty, reason: "Errors on ${size.width}x${size.height}: $errors");
    });
  }
}
