import 'dart:convert';

import 'package:http/http.dart' as http;

class HttpHelper {
  static Future<http.Response> getRequest(
    String url, {
    Map<String, String>? headers,
  }) {
    return http.get(Uri.parse(url), headers: _jsonHeaders(headers));
  }

  static Future<http.Response> postRequest(
    String url,
    Map<String, dynamic> body, {
    Map<String, String>? headers,
  }) {
    return http.post(
      Uri.parse(url),
      headers: _jsonHeaders(headers),
      body: jsonEncode(body),
    );
  }

  static Future<http.Response> putRequest(
    String url,
    Map<String, dynamic> body, {
    Map<String, String>? headers,
  }) {
    return http.put(
      Uri.parse(url),
      headers: _jsonHeaders(headers),
      body: jsonEncode(body),
    );
  }

  static Future<http.Response> deleteRequest(
    String url, {
    Map<String, String>? headers,
  }) {
    return http.delete(Uri.parse(url), headers: _jsonHeaders(headers));
  }

  static Object? handleResponse(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw HttpResponseException(
        statusCode: response.statusCode,
        message: response.body.trim().isEmpty
            ? 'Request failed'
            : response.body.trim(),
      );
    }

    if (response.body.trim().isEmpty || response.statusCode == 204) {
      return null;
    }

    try {
      return jsonDecode(response.body);
    } on FormatException {
      return response.body;
    }
  }

  static Map<String, String> _jsonHeaders(Map<String, String>? headers) {
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      ...?headers,
    };
  }
}

class HttpResponseException implements Exception {
  const HttpResponseException({
    required this.statusCode,
    required this.message,
  });

  final int statusCode;
  final String message;

  @override
  String toString() => 'HttpResponseException($statusCode): $message';
}
