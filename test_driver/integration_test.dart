import 'dart:io';

import 'package:integration_test/integration_test_driver_extended.dart';

/// Receives screenshot bytes from `integration_test/screenshots_test.dart` and
/// writes them host-side. Run from the project root, e.g.:
///
/// ```bash
/// flutter drive --driver=test_driver/integration_test.dart \
///   --target=integration_test/screenshots_test.dart \
///   -d <device> --dart-define=CAPTURE_MODE=true
/// ```
///
/// Output goes to `assets/screenshots/<class>/`. Pick the class with the
/// `SCREENSHOT_DIR` environment variable (defaults to `phone`), because the
/// driver runs on the host and cannot know which device `flutter drive` picked.
Future<void> main() async {
  final outputDir =
      Platform.environment['SCREENSHOT_DIR'] ?? 'assets/screenshots/phone';

  await integrationDriver(
    onScreenshot:
        (
          String name,
          List<int> screenshotBytes, [
          Map<String, Object?>? args,
        ]) async {
          final dir = Directory(outputDir);
          await dir.create(recursive: true);
          final file = File('${dir.path}/$name.png');
          await file.writeAsBytes(screenshotBytes, flush: true);
          // ignore: avoid_print
          print('Screenshot written: ${file.path}');
          return file.lengthSync() > 0;
        },
  );
}
