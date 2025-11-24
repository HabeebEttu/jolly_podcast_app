import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:jolly_podcast_app/models/episode.dart';

class PlayerProvider extends ChangeNotifier {
  final AudioPlayer _audioPlayer = AudioPlayer();

  PlayerProvider() {
    setUpAudioPlayer();
  }
  Episode? _currentEpisode;
  bool _isPlaying = false;
  Duration _position = Duration(seconds: 0);
  Duration _duration = Duration(seconds: 0);
  get currentEpisode => _currentEpisode;
  get isPlaying => _isPlaying;
  get position => _position;
  get duration => _duration;
  get audioPlayer => _audioPlayer;

  void setUpAudioPlayer() {
    _audioPlayer.onPlayerStateChanged.listen((state) {
      _isPlaying = state == PlayerState.playing;
      notifyListeners();
    });
    _audioPlayer.onDurationChanged.listen((duration) {
      _duration = duration;
      notifyListeners();
    });
    _audioPlayer.onPositionChanged.listen((position) {
      _position = position;
      notifyListeners();
    });
  }

  Future<void> playEpisode(Episode episode) async {
    _currentEpisode = episode;
    notifyListeners();
    try {
      await _audioPlayer.play(UrlSource(episode.audioUrl!));
    } catch (e) {
      print('Could not play Audio $e');
    }
  }

  Future<void> pause() async {
    await _audioPlayer.pause();
  }

  Future<void> resume() async {
    await _audioPlayer.resume();
  }

  Future<void> stop() async {
    await _audioPlayer.stop();
  }

  Future<void> seek(Duration pos) async {
    await _audioPlayer.seek(pos);
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }
}
