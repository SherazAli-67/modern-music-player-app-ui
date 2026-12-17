import 'package:material_ui/material_ui.dart';

class PlayerProvider extends ChangeNotifier {
  bool _isPlaying = true;
  bool _isLiked = false;
  bool _isShuffle = false;
  bool _isRepeat = false;
  double _progress = 0.48;

  bool get isPlaying => _isPlaying;
  bool get isLiked => _isLiked;
  bool get isShuffle => _isShuffle;
  bool get isRepeat => _isRepeat;
  double get progress => _progress;

  String get currentTimeLabel {
    final totalSeconds = (progress * 215).round();
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  void togglePlay() {
    _isPlaying = !_isPlaying;
    notifyListeners();
  }

  void toggleLike() {
    _isLiked = !_isLiked;
    notifyListeners();
  }

  void toggleShuffle() {
    _isShuffle = !_isShuffle;
    notifyListeners();
  }

  void toggleRepeat() {
    _isRepeat = !_isRepeat;
    notifyListeners();
  }

  void updateProgress(double value) {
    _progress = value.clamp(0.0, 1.0);
    notifyListeners();
  }
}
