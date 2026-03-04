import 'package:audioplayers/audioplayers.dart';

/// Centralized audio service — SPEC.md §10.3.
///
/// Wraps all audio calls behind the user's sound preference toggle.
/// Sound files are in `assets/audio/` as `.mp3`.
class AudioService {
  final AudioPlayer _player = AudioPlayer();
  bool _enabled = true;

  /// Plays a sound effect from the assets folder.
  Future<void> play(String assetPath) async {
    if (!_enabled) return;
    try {
      await _player.play(AssetSource(assetPath));
    } catch (_) {
      // Silently ignore audio errors — never crash for a sound.
    }
  }

  /// Updates the sound preference.
  void setEnabled(bool enabled) => _enabled = enabled;

  /// Whether sounds are currently enabled.
  bool get isEnabled => _enabled;

  /// Disposes the audio player.
  void dispose() => _player.dispose();
}
