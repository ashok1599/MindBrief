import 'dart:js_interop';

@JS('fetch')
external JSPromise<_FetchResponse> _jsFetch(String url);

extension type _FetchResponse(JSObject _) implements JSObject {
  external bool get ok;
  external JSPromise<JSString> text();
}

/// Fetches JSON text on Web using browser fetch().
Future<String?> fetchJsonText(String url) async {
  try {
    final res = await _jsFetch(url).toDart;
    if (!res.ok) return null;
    final body = await res.text().toDart;
    return body.toDart;
  } catch (_) {
    return null;
  }
}
