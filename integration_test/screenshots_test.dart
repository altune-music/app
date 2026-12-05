import 'dart:io';

import 'package:altune/main.dart' as app;
import 'package:altune/screens/player_screen.dart';
import 'package:altune/screens/queue_screen.dart';
import 'package:altune/widgets/mini_player.dart';
import 'package:altune/widgets/search_song_list_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:path_provider/path_provider.dart';

import 'capture_fixtures.dart';

/// Overwrites the persisted app state so every run starts from the same
/// library. Must run before `app.main()`, which loads state in `initState`.
Future<void> seedAppState() async {
  final dir = await getApplicationSupportDirectory();
  final file = File('${dir.path}/altune_state.json');
  await file.parent.create(recursive: true);
  await file.writeAsString(captureSeedStateJson);
}

/// Polls [finder] until it matches or [attempts] frames elapse.
Future<void> waitFor(
  WidgetTester tester,
  Finder finder, {
  Duration step = const Duration(milliseconds: 500),
  int attempts = 60,
}) async {
  for (var i = 0; i < attempts; i++) {
    await tester.pump(step);
    if (finder.evaluate().isNotEmpty) return;
  }
  fail('Timed out waiting for $finder');
}

/// Lets real work happen (network, image decode, audio buffering) and then
/// draws the result. Widget-test fake time does not drive these, so a real
/// delay is required here.
Future<void> settleRealTime(
  WidgetTester tester, [
  Duration duration = const Duration(seconds: 4),
]) async {
  await tester.runAsync(() => Future<void>.delayed(duration));
  await tester.pump();
}

/// Store-listing captures, driven on a real device.
///
/// Run per screen class:
///
/// ```bash
/// flutter drive --driver=test_driver/integration_test.dart \
///   --target=integration_test/screenshots_test.dart \
///   -d <device> --dart-define=CAPTURE_MODE=true
/// ```
///
/// The harness seeds `altune_state.json` before the app starts so the library,
/// sort order, and playlists are identical on every run. Browsing screens still
/// use the live JioSaavn API (search / album details); keep the queries here in
/// sync with the seeded fixture if you change either.
void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('capture store screenshots', (tester) async {
    /// Captures the current frame. Pumps first so the ImageReader-backed
    /// surface (enabled by `convertFlutterSurfaceToImage`) receives the latest
    /// frame.
    Future<void> capture(String name) async {
      await tester.pump(const Duration(milliseconds: 300));
      await binding.takeScreenshot(name);
    }

    await seedAppState();
    await app.main();

    // Library (seeded). No playback yet, so the row list is unobstructed.
    await waitFor(tester, find.text('Kesariya'));
    await settleRealTime(tester, const Duration(seconds: 4));
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pump();

    // Android only: switches the Flutter surface to an ImageReader-backed view
    // so takeScreenshot sees rendered content instead of a stale surface.
    await binding.convertFlutterSurfaceToImage();
    await tester.pump();
    await capture('library_home');

    // Search > Songs.
    await tester.tap(find.byIcon(Icons.search));
    await tester.pump();
    await tester.enterText(find.byType(TextField).first, 'arijit singh');
    await waitFor(tester, find.byType(SearchSongListItem));
    FocusManager.instance.primaryFocus?.unfocus();
    await settleRealTime(tester, const Duration(seconds: 10));
    await capture('search_songs');

    // Search > Albums. The pill shows its label only when selected, so tap
    // the album icon instead of the text.
    await tester.tap(find.byIcon(Icons.album).first);
    await waitFor(tester, find.text('Aashiqui 2'));
    await settleRealTime(tester, const Duration(seconds: 4));
    await capture('search_album');

    // Album details. Picked by name so the shot is stable even if the live
    // search ranking changes.
    await tester.tap(find.text('Aashiqui 2').first);
    await waitFor(tester, find.text('Play Album'));
    await settleRealTime(tester, const Duration(seconds: 4));
    await capture('album');

    // Back to Search, then back to Library. Both screens share the shell's
    // IndexedStack, so this goes through the same platform-back handling a
    // user would.
    await tester.tap(find.byIcon(Icons.chevron_left).first);
    await waitFor(tester, find.text('Aashiqui 2'));
    await tester.binding.handlePopRoute();
    await waitFor(tester, find.text('Kesariya'));

    // Start playback from the library. This is a single playback setup
    // (tapping an album/search row also re-queues the whole library from
    // `streamSong`, which leaves work in flight at teardown).
    await tester.tap(find.text('Tum Hi Ho').first);
    await waitFor(tester, find.byType(MiniPlayer));
    // Resolving stream URLs for the whole queue takes several seconds; wait
    // for playback to actually start before opening the full player.
    await settleRealTime(tester, const Duration(seconds: 15));

    await tester.tap(
      find
          .descendant(
            of: find.byType(MiniPlayer),
            matching: find.text('Tum Hi Ho'),
          )
          .first,
    );
    await waitFor(tester, find.byType(PlayerScreen));
    // Give the stream time to buffer so the seek bar shows real progress.
    await settleRealTime(tester, const Duration(seconds: 5));
    await capture('player');

    // Queue (opened from the player header).
    await tester.tap(find.byIcon(Icons.queue_music));
    await waitFor(tester, find.byType(QueueScreen));
    await settleRealTime(tester, const Duration(seconds: 2));
    await capture('queue');

    // Pause before the test ends. `PlayerManager.play()` awaits just_audio's
    // play future, which only completes on pause/end; leaving audio running
    // makes that future resolve after teardown and throw "used after being
    // disposed".
    await tester.tap(find.byIcon(Icons.chevron_left).first);
    await waitFor(tester, find.byIcon(Icons.pause_circle_filled));
    await tester.tap(find.byIcon(Icons.pause_circle_filled));
    await settleRealTime(tester, const Duration(seconds: 4));
  });
}
