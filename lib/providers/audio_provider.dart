import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import '../models/episode.dart';

class AudioProvider with ChangeNotifier {
  final AudioPlayer _audioPlayer = AudioPlayer();
  
  Episode? _currentEpisode;
  bool _isPlaying = false;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  Episode? get currentEpisode => _currentEpisode;
  bool get isPlaying => _isPlaying;
  Duration get duration => _duration;
  Duration get position => _position;

  AudioProvider() {
    _audioPlayer.onDurationChanged.listen((duration) {
      _duration = duration;
      notifyListeners();
    });

    _audioPlayer.onPositionChanged.listen((position) {
      _position = position;
      notifyListeners();
    });

    _audioPlayer.onPlayerStateChanged.listen((state) {
      _isPlaying = state == PlayerState.playing;
      notifyListeners();
    });
  }

  Future<void> playEpisode(Episode episode) async {
    _currentEpisode = episode;
    await _audioPlayer.play(UrlSource(episode.audioUrl));
    notifyListeners();
  }

  Future<void> pause() async {
    await _audioPlayer.pause();
  }

  Future<void> resume() async {
    await _audioPlayer.resume();
  }

  Future<void> seek(Duration position) async {
    await _audioPlayer.seek(position);
  }

  Future<void> playPause(String audioUrl) async {
    if (_isPlaying) {
      await pause();
    } else {
      if (_currentEpisode?.audioUrl != audioUrl) {
        await _audioPlayer.play(UrlSource(audioUrl));
      } else {
        await resume();
      }
    }
  }

  Future<void> seekForward() async {
    final newPosition = _position + Duration(seconds: 10);
    if (newPosition < _duration) {
      await _audioPlayer.seek(newPosition);
    }
  }

  Future<void> seekBackward() async {
    final newPosition = _position - Duration(seconds: 10);
    if (newPosition > Duration.zero) {
      await _audioPlayer.seek(newPosition);
    } else {
      await _audioPlayer.seek(Duration.zero);
    }
  }


  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }
}
