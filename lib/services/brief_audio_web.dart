import 'dart:js_interop';

@JS('speechSynthesis')
external _SpeechSynthesis? get _speechSynthesis;

@JS()
@staticInterop
class _SpeechSynthesis {}

extension _SpeechSynthesisExt on _SpeechSynthesis {
  external void speak(_SpeechSynthesisUtterance utterance);
  external void cancel();
}

@JS('SpeechSynthesisUtterance')
@staticInterop
class _SpeechSynthesisUtterance {
  external factory _SpeechSynthesisUtterance(String text);
}

extension _UtteranceExt on _SpeechSynthesisUtterance {
  external set rate(num value);
  external set onend(JSFunction? callback);
}

/// Speaks brief narration via the browser Web Speech API.
Future<void> speakText(String text, {void Function()? onDone}) async {
  final synth = _speechSynthesis;
  if (synth == null) return;
  synth.cancel();
  final utterance = _SpeechSynthesisUtterance(text);
  utterance.rate = 1.02;
  if (onDone != null) {
    utterance.onend = onDone.toJS;
  }
  synth.speak(utterance);
}

void stopSpeaking() {
  _speechSynthesis?.cancel();
}
