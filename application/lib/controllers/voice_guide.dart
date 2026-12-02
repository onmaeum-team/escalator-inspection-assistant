import 'dart:async';

import 'package:audioplayers/audioplayers.dart';

import 'api_client.dart';

/// 서버가 돌려준 안내를 소리로 들려주는 곳.
///
/// 음성은 보드 TTS(VITS)가 만든다. 서버 응답의 speech.audioId 가 오면
/// 보드의 GET /api/audio/{audioId} WAV 를 받아 재생한다.
/// (보드 TTS 가 꺼져 있으면 audioId 가 null → 화면 글자로만 안내)
///
/// 재생이 '끝날 때까지' 기다렸다가 돌아온다. 화면은 그동안 마이크를 멈춰 두므로
/// 안내 소리가 다시 받아쓰이지 않는다.
class VoiceGuide {
  final AudioPlayer _player = AudioPlayer();

  /// 안내 소리 크기 (0.0~1.0). 크면 마이크로 다시 들어가므로 0.5 정도.
  double volume = 0.5;

  Future<void> speak(String text, {String? audioId}) async {
    if (audioId == null) return; // 보드 음성이 없으면 재생할 것 없음
    try {
      await _player.stop();
      await _player.setVolume(volume);
      final done = _player.onPlayerComplete.first; // 재생 끝 신호 (play 전에 잡아 둠)
      await _player.play(UrlSource(ApiConfig.audioUrl(audioId).toString()));
      await done.timeout(const Duration(seconds: 15), onTimeout: () {}); // 길어도 15초면 다시 듣기
    } catch (_) {
      // 재생 실패해도 점검은 계속 (화면 글자 안내는 그대로)
    }
  }

  Future<void> stop() async {
    try {
      await _player.stop();
    } catch (_) {}
  }
}
