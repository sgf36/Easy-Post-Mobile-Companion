import 'dart:convert';

import 'package:http/http.dart' as http;

import 'proxy_client.dart';

/// Talks to api.easypost.com with the tablet's own key.
///
/// Desktop equivalent: `easypost.EasyPostClient` via `app/core/client.py`.
class EasyPostApi {
  EasyPostApi({
    required this.apiKey,
    http.Client? httpClient,
    this.baseUrl = 'https://api.easypost.com/v2',
  }) : _client = httpClient;

  final String apiKey;
  final String baseUrl;
  final http.Client? _client;

  Map<String, String> get _headers => {
        'authorization': 'Basic ${base64Encode(utf8.encode('$apiKey:'))}',
        'content-type': 'application/json',
      };

  Future<http.Response> _get(Uri uri) =>
      _client?.get(uri, headers: _headers) ?? http.get(uri, headers: _headers);

  Future<http.Response> _post(Uri uri, String body) =>
      _client?.post(uri, headers: _headers, body: body) ??
      http.post(uri, headers: _headers, body: body);

  Map<String, dynamic> _decode(http.Response res) {
    dynamic data;
    try {
      data = res.body.isNotEmpty ? jsonDecode(res.body) : {};
    } catch (_) {
      data = {};
    }
    if (res.statusCode >= 400) {
      final err = (data is Map && data['error'] is Map)
          ? data['error']['message']
          : null;
      if (err != null) {
        throw ProxyException(ProxyErrorKind.apiMessage, err.toString());
      }
      throw ProxyException(
        ProxyErrorKind.requestFailed,
        'Request failed (error ${res.statusCode}).',
        statusCode: res.statusCode,
      );
    }
    return (data is Map) ? Map<String, dynamic>.from(data) : <String, dynamic>{};
  }

  Future<Map<String, dynamic>> get(String path,
      {Map<String, String>? query}) async {
    final uri = Uri.parse('$baseUrl$path').replace(queryParameters: query);
    return _decode(await _get(uri));
  }

  Future<Map<String, dynamic>> post(
      String path, Map<String, dynamic> body) async {
    final uri = Uri.parse('$baseUrl$path');
    return _decode(await _post(uri, jsonEncode(body)));
  }

  /// Follows EasyPost pagination the same way [ProxyClient] does.
  Future<List<Map<String, dynamic>>> list(String collection) async {
    const pageSize = 50;
    const maxItems = 1000;
    final out = <Map<String, dynamic>>[];
    String? beforeId;
    while (true) {
      final body = await get('/$collection', query: {
        'page_size': '$pageSize',
        if (beforeId != null) 'before_id': beforeId,
      });
      final items = ((body[collection] as List<dynamic>?) ?? const [])
          .cast<Map<String, dynamic>>();
      if (items.isEmpty) break;
      out.addAll(items);
      final lastId = items.last['id']?.toString();
      if (body['has_more'] != true || lastId == null || out.length >= maxItems) {
        break;
      }
      beforeId = lastId;
    }
    return out;
  }
}
