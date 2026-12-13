/// Error de dominio producido al consultar o crear pedidos mediante la API.
///
/// Conserva el código HTTP y el recurso involucrado para que la capa de
/// presentación pueda decidir si corresponde reintentar, informar un dato
/// ausente o mostrar un mensaje genérico de indisponibilidad.
class OrdersApiException implements Exception {
  const OrdersApiException(
    this.message, {
    this.statusCode,
    this.uri,
    this.details,
  });

  factory OrdersApiException.fromStatusCode(
    int statusCode, {
    Uri? uri,
    Object? details,
  }) {
    String message;
    switch (statusCode) {
      case 400:
        message = 'La solicitud del pedido contiene datos inválidos.';
        break;
      case 401:
        message = 'La sesión no está autenticada para operar con pedidos.';
        break;
      case 403:
        message = 'El cliente no tiene permisos para operar con pedidos.';
        break;
      case 404:
        message = 'El pedido solicitado no existe.';
        break;
      case 409:
        message =
            'El pedido entra en conflicto con el estado actual del recurso.';
        break;
      case 422:
        message = 'La API no pudo procesar las reglas de negocio del pedido.';
        break;
      default:
        if (statusCode >= 500) {
          message = 'La API de pedidos no está disponible en este momento.';
        } else {
          message = 'La API de pedidos rechazó la operación solicitada.';
        }
    }

    return OrdersApiException(
      message,
      statusCode: statusCode,
      uri: uri,
      details: details,
    );
  }

  final String message;
  final int? statusCode;
  final Uri? uri;
  final Object? details;

  bool get isNotFound => statusCode == 404;

  bool get isUnauthorized => statusCode == 401;

  bool get isForbidden => statusCode == 403;

  bool get isClientError {
    final code = statusCode;
    return code != null && code >= 400 && code < 500;
  }

  bool get isServerError {
    final code = statusCode;
    return code != null && code >= 500;
  }

  bool get isRetryable {
    final code = statusCode;
    return code == null || code == 408 || code == 429 || code >= 500;
  }

  @override
  String toString() {
    final buffer = StringBuffer('OrdersApiException');
    if (statusCode != null) {
      buffer.write(' (HTTP $statusCode)');
    }
    buffer.write(': $message');
    if (uri != null) {
      buffer.write(' [$uri]');
    }
    if (details != null) {
      buffer.write(' Detalle: $details');
    }
    return buffer.toString();
  }
}