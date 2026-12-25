import 'dart:convert';
import 'dart:io';

/// Fetches JSON text on IO platforms (mobile/desktop) with a short timeout.
Future<String?> fetchJsonText(String url) async {
  try {
    final uri = Uri.tryParse(url);
    if (uri == null || !uri.hasScheme) return null;
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 3);
    final req = await client.getUrl(uri);
    final res = await req.close();
    if (res.statusCode != 200) return null;
    return await res.transform(utf8.decoder).join();
  } catch (_) {
    return null;
  }
}
