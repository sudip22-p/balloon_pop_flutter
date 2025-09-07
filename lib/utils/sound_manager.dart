import 'package:audioplayers/audioplayers.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SoundManager {
  static final AudioPlayer _player = AudioPlayer();
  static final Map<String, String> _sounds = {
    "balloon_pop": "balloon_burst.mp3",
    "bomb_blast": "bomb_blast.mp3",
    "times_up": "times_up.mp3",
  };

  /// Preload sounds (optional, helps reduce latency further)
  /// Optional preload trick to warm up the decoder
  static Future<void> preload() async {
    for (var path in _sounds.values) {
      final p = AudioPlayer();
      await p.setSource(AssetSource(path));
      await p.stop();
    }
  }

  // Play sound by key
  static Future<void> play(String soundKey) async {
    final path = _sounds[soundKey];
    if (path == null) return;

    await _player.stop(); // stopping the previous sound
    //access shared preferences to check if sound is on
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool isSoundOn = prefs.getBool('isSoundOn') ?? true;
    if (!isSoundOn) return; // if sound is off, do nothing
    await _player.play(AssetSource(path));
  }

  // Control methods
  static Future<void> pause() async => await _player.pause();
  static Future<void> resume() async => await _player.resume();
  static Future<void> stop() async => await _player.stop();

  static Future<void> setVolume(double volume) async =>
      await _player.setVolume(volume.clamp(0.0, 1.0));
}
