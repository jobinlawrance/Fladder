/// Only in test builds: why the last video could not be played.
String playbackProblem = '';

void notePlaybackProblem(String step, [Object? error]) {
  final text = error == null ? step : '$step: $error';
  final safe = text.replaceAll(RegExp(r'(api_?key|token)(["\s:=]+)[^&\s",)]+', caseSensitive: false), r'(hidden)');
  playbackProblem = '$playbackProblem\n${safe.length > 350 ? safe.substring(0, 350) : safe}';
}
