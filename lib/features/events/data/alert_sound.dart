/// Plays the sounds of the monitor.
library;

import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/features/events/domain/chime.dart';
import 'package:quakeneko_pocket/features/events/domain/event_notifier.dart';

/// The sound of an alert whose notification makes none, over whatever else the
/// phone plays. Like a notification's, it is silent while the phone is.
final class AlertSound {
  AudioPlayer? _player;

  /// Plays [tone]. A phone that cannot play it shows its banner all the same,
  /// so a failure is logged and nothing more.
  void play(AlertTone tone) => unawaited(_play(tone));

  Future<void> _play(AlertTone tone) async {
    try {
      final player = _player ??= AudioPlayer();
      await player.play(
        BytesSource(chimeWav(tone), mimeType: 'audio/wav'),
        ctx: AudioContext(
          iOS: AudioContextIOS(category: AVAudioSessionCategory.ambient),
          android: const AudioContextAndroid(
            contentType: AndroidContentType.sonification,
            usageType: AndroidUsageType.notificationEvent,
            audioFocus: AndroidAudioFocus.none,
          ),
        ),
      );
    } on Object catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'alert sound');
    }
  }

  /// Gives the player back.
  void dispose() => unawaited(_player?.dispose());
}
