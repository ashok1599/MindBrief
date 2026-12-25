/// Stub audio brief speaker for non-web platforms and tests.
Future<void> speakText(String text, {void Function()? onDone}) async {
  // No-op on platforms without Web Speech API; UI still advances in audio mode.
}

void stopSpeaking() {}
