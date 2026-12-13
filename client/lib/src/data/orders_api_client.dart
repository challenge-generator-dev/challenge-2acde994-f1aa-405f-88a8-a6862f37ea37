// TODO(reto): archivo stubbeado; implementa los cuerpos.
import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../core/http_client.dart';
import '../domain/create_order_request.dart';
import '../domain/order.dart';
import '../domain/orders_api_exception.dart';
import '../domain/orders_gateway.dart';

/// Error de aplicación emitido cuando la API no encuentra un pedido.
class OrderNotFound extends OrdersApiException {
  const OrderNotFound({Uri? uri})
      : super(
          'El pedido solicitado no existe.',
          statusCode: 404,
          uri: uri,
        );
}

/// Error emitido cuando la API no está disponible o excede el tiempo de espera.
class OrdersUnavailable extends OrdersApiException {
  OrdersUnavailable({
    Object? cause,
    Uri? uri,
    int? statusCode,
    StackTrace? stackTrace,
  })  : cause = cause,
        stackTrace = stackTrace,
        super(
          'El servicio de pedidos no está disponible temporalmente.',
          statusCode: statusCode,
          uri: uri,
          details: cause,
        );

  final Object? cause;
  final StackTrace? stackTrace;
}

/// Error emitido cuando una respuesta exitosa no cumple el contrato de Order.
class OrdersResponseInvalid extends OrdersApiException {
  OrdersResponseInvalid({
    Object? cause,
    Uri? uri,
    int? statusCode,
    StackTrace? stackTrace,
  })  : cause = cause,
        stackTrace = stackTrace,
        super(
          'La respuesta de la API no cumple el contrato de pedido.',
          statusCode: statusCode,
          uri: uri,
          details: cause,
        );

  final Object? cause;
  final StackTrace? stackTrace;
}

/// Adaptador HTTP del puerto de pedidos.
class OrdersApiClient implements OrdersGateway {
  OrdersApiClient(this._httpClient);

  static const String _ordersPath = '/orders';

  final HttpClient _httpClient;

  @override
  Future<Order> getOrder(String orderId) async {
    throw UnimplementedError('TODO(reto): getOrder');
  }

  @override
  Future<Order> createOrder(CreateOrderRequest request) async {
    throw UnimplementedError('TODO(reto): createOrder');
  }

  @override
  Future<Order> fetchOrder(String orderId) => getOrder(orderId);

  @override
  Future<Order> submitOrder(CreateOrderRequest request) {
    throw UnimplementedError('TODO(reto): submitOrder');
  }

  Future<http.Response> _send(
    Future<http.Response> Function() request,
  ) async {
    throw UnimplementedError('TODO(reto): _send');
  }

  Order _mapOrderResponse(http.Response response) {
    throw UnimplementedError('TODO(reto): _mapOrderResponse');
  }
}