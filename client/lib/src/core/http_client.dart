import 'dart:convert';

import 'package:http/http.dart' as http;

/// Excepción producida cuando una respuesta no contiene el JSON esperado.
class HttpDecodingException implements Exception {
  const HttpDecodingException(
    this.message, {
    this.statusCode,
    this.body,
  });

  final String message;
  final int? statusCode;
  final String? body;

  @override
  String toString() {
    final buffer = StringBuffer('HttpDecodingException: $message');
    if (statusCode != null) {
      buffer.write(' (HTTP $statusCode)');
    }
    return buffer.toString();
  }
}

/// Cliente HTTP reutilizable que centraliza la URL base, las cabeceras,
/// los tiempos de espera y la decodificación básica de respuestas JSON.
class HttpClient {
  HttpClient({
    String? baseUrl,
    http.Client? client,
    Map<String, String>? defaultHeaders,
    Duration timeout = const Duration(seconds: 15),
  })  : _baseUrl = _normalizeBaseUrl(baseUrl ?? environmentBaseUrl),
        _client = client ?? http.Client(),
        _defaultHeaders = Map<String, String>.unmodifiable(
          defaultHeaders ?? const <String, String>{},
        ),
        _timeout = timeout;

  static const String defaultBaseUrl = 'http://localhost:3000';

  static const String environmentBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: defaultBaseUrl,
  );

  final String _baseUrl;
  final http.Client _client;
  final Map<String, String> _defaultHeaders;
  final Duration _timeout;

  String get baseUrl => _baseUrl;

  http.Client get innerClient => _client;

  Map<String, String> get defaultHeaders =>
      Map<String, String>.unmodifiable(_defaultHeaders);

  static String _normalizeBaseUrl(String value) {
    final trimmed = value.trim();
    final uri = Uri.tryParse(trimmed);
    if (trimmed.isEmpty ||
        uri == null ||
        !uri.hasScheme ||
        uri.host.isEmpty) {
      throw ArgumentError.value(
        value,
        'baseUrl',
        'Debe ser una URL absoluta válida, por ejemplo http://localhost:3000.',
      );
    }
    return trimmed.endsWith('/') ? trimmed : '$trimmed/';
  }

  /// Resuelve una ruta relativa contra la URL base. También acepta una URL
  /// absoluta o una instancia de [Uri] para facilitar las pruebas.
  Uri resolve(
    Object target, [
    Map<String, String>? queryParameters,
  ]) {
    Uri uri;
    if (target is Uri) {
      uri = target;
    } else if (target is String) {
      final value = target.trim();
      if (value.isEmpty) {
        throw ArgumentError.value(
          target,
          'target',
          'La ruta del recurso no puede estar vacía.',
        );
      }
      final parsed = Uri.tryParse(value);
      if (parsed == null) {
        throw ArgumentError.value(
          target,
          'target',
          'La ruta del recurso no es una URI válida.',
        );
      }
      if (parsed.hasScheme) {
        uri = parsed;
      } else {
        final relative = value.startsWith('/') ? value.substring(1) : value;
        uri = Uri.parse(_baseUrl).resolve(relative);
      }
    } else {
      throw ArgumentError.value(
        target,
        'target',
        'Se esperaba una ruta String o una Uri.',
      );
    }

    if (queryParameters != null && queryParameters.isNotEmpty) {
      final merged = <String, String>{
        ...uri.queryParameters,
        ...queryParameters,
      };
      uri = uri.replace(queryParameters: merged);
    }
    return uri;
  }

  Future<http.Response> get(
    Object target, {
    Map<String, String>? headers,
    Map<String, String>? queryParameters,
  }) {
    final uri = resolve(target, queryParameters);
    return _send(
      () => _client.get(uri, headers: _buildHeaders(headers)),
    );
  }

  Future<http.Response> post(
    Object target, {
    Map<String, String>? headers,
    Object? body,
    Encoding? encoding,
    Map<String, String>? queryParameters,
  }) {
    final uri = resolve(target, queryParameters);
    final isJsonBody = body is Map || body is List;
    final encodedBody = _encodeBody(body);
    return _send(
      () => _client.post(
        uri,
        headers: _buildHeaders(headers, jsonBody: isJsonBody),
        body: encodedBody,
        encoding: encoding,
      ),
    );
  }

  Future<dynamic> getJson(
    Object target, {
    Map<String, String>? headers,
    Map<String, String>? queryParameters,
  }) async {
    final response = await get(
      target,
      headers: headers,
      queryParameters: queryParameters,
    );
    return decodeBody(response);
  }

  Future<Map<String, dynamic>> getJsonObject(
    Object target, {
    Map<String, String>? headers,
    Map<String, String>? queryParameters,
  }) async {
    final response = await get(
      target,
      headers: headers,
      queryParameters: queryParameters,
    );
    return decodeObject(response);
  }

  Future<dynamic> postJson(
    Object target, {
    Map<String, String>? headers,
    Object? body,
    Map<String, String>? queryParameters,
  }) async {
    final response = await post(
      target,
      headers: headers,
      body: body,
      queryParameters: queryParameters,
    );
    return decodeBody(response);
  }

  Future<Map<String, dynamic>> postJsonObject(
    Object target, {
    Map<String, String>? headers,
    Object? body,
    Map<String, String>? queryParameters,
  }) async {
    final response = await post(
      target,
      headers: headers,
      body: body,
      queryParameters: queryParameters,
    );
    return decodeObject(response);
  }

  /// Decodifica el cuerpo sin imponer todavía una semántica de error HTTP.
  /// La capa de datos decide qué hacer con cada código de estado.
  dynamic decodeBody(http.Response response) {
    final body = response.body;
    if (body.trim().isEmpty) {
      return null;
    }
    try {
      return jsonDecode(body);
    } on FormatException catch (error) {
      throw HttpDecodingException(
        'El cuerpo de la respuesta no es JSON válido: ${error.message}',
        statusCode: response.statusCode,
        body: body,
      );
    }
  }

  Map<String, dynamic> decodeObject(http.Response response) {
    final decoded = decodeBody(response);
    if (decoded is Map<String, dynamic>) {
      return decoded;
    }
    if (decoded is Map) {
      return Map<String, dynamic>.from(decoded);
    }
    throw HttpDecodingException(
      'Se esperaba un objeto JSON y se recibió '
      '${decoded == null ? 'una respuesta vacía' : decoded.runtimeType}.',
      statusCode: response.statusCode,
      body: response.body,
    );
  }

  void close() {
    _client.close();
  }

  Future<http.Response> _send(
    Future<http.Response> Function() request,
  ) {
    return request().timeout(_timeout);
  }

  Map<String, String> _buildHeaders(
    Map<String, String>? headers, {
    bool jsonBody = false,
  }) {
    final result = <String, String>{
      'Accept': 'application/json',
      if (jsonBody) 'Content-Type': 'application/json; charset=utf-8',
      ..._defaultHeaders,
    };

    if (headers != null) {
      headers.forEach((name, value) {
        final existingKey = result.keys.firstWhere(
          (key) => key.toLowerCase() == name.toLowerCase(),
          orElse: () => '',
        );
        if (existingKey.isNotEmpty && existingKey != name) {
          result.remove(existingKey);
        }
        result[name] = value;
      });
    }
    return result;
  }

  static Object? _encodeBody(Object? body) {
    if (body == null || body is String || body is List<int>) {
      return body;
    }
    if (body is Map || body is List) {
      return jsonEncode(body);
    }
    throw ArgumentError.value(
      body,
      'body',
      'El cuerpo debe ser texto, bytes, un mapa o una lista serializable.',
    );
  }
}

/// Alias descriptivo para consumidores que prefieren explicitar el formato.
typedef HttpJsonClient = HttpClient;