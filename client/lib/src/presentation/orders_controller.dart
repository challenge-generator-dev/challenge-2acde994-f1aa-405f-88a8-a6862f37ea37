// TODO(reto): archivo stubbeado; implementa los cuerpos.
import 'package:flutter/foundation.dart';

import '../domain/create_order_request.dart';
import '../domain/order.dart';
import '../domain/orders_api_exception.dart';
import '../domain/orders_gateway.dart';

/// Estado observable de las operaciones de pedidos.
enum OrdersControllerStatus {
  idle,
  loading,
  success,
  failure,
}

/// Coordina las consultas y creaciones de pedidos para la presentación.
///
/// El controlador no conoce el transporte utilizado por [OrdersGateway].
/// Expone el último pedido, el error de aplicación y el estado de carga para
/// que las pantallas puedan reconstruirse sin ejecutar llamadas HTTP.
class OrdersController extends ChangeNotifier {
  OrdersController(this._gateway);

  final OrdersGateway _gateway;

  OrdersControllerStatus _status = OrdersControllerStatus.idle;
  Order? _order;
  OrdersApiException? _error;
  Object? _unexpectedError;
  int _operationSequence = 0;

  OrdersControllerStatus get status => _status;
  Order? get order => _order;
  Order? get currentOrder => _order;
  OrdersApiException? get error => _error;
  Object? get unexpectedError => _unexpectedError;

  bool get isLoading => _status == OrdersControllerStatus.loading;
  bool get hasOrder => _order != null;
  bool get hasError => _status == OrdersControllerStatus.failure;

  String? get errorMessage {
    final applicationError = _error;
    if (applicationError != null) {
      return applicationError.message;
    }
    return _unexpectedError?.toString();
  }

  /// Consulta un pedido y devuelve su resultado cuando la operación concluye.
  ///
  /// Los errores quedan disponibles en [error] y [errorMessage]; por eso el
  /// método devuelve `null` en lugar de obligar a cada pantalla a duplicar el
  /// manejo de excepciones.
  Future<Order?> getOrder(String orderId) {
    throw UnimplementedError('TODO(reto): getOrder');
  }

  /// Alias semántico para las pantallas que expresan la consulta como carga.
  Future<Order?> loadOrder(String orderId) => getOrder(orderId);

  /// Alias compatible con el nombre del puerto de dominio.
  Future<Order?> fetchOrder(String orderId) => getOrder(orderId);

  /// Envía una nueva solicitud y actualiza el pedido visible al completarse.
  Future<Order?> createOrder(CreateOrderRequest request) {
    throw UnimplementedError('TODO(reto): createOrder');
  }

  /// Alias compatible con el nombre del puerto de dominio.
  Future<Order?> submitOrder(CreateOrderRequest request) {
    throw UnimplementedError('TODO(reto): submitOrder');
  }

  /// Limpia el error conservando el último pedido válido, si existe.
  void clearError() {
    if (_error == null && _unexpectedError == null) {
      return;
    }

    _error = null;
    _unexpectedError = null;
    _status = _order == null
        ? OrdersControllerStatus.idle
        : OrdersControllerStatus.success;
    notifyListeners();
  }

  /// Restablece el estado sin cerrar ni reemplazar el gateway inyectado.
  void reset() {
    _operationSequence++;
    _status = OrdersControllerStatus.idle;
    _order = null;
    _error = null;
    _unexpectedError = null;
    notifyListeners();
  }

  Future<Order?> _run(Future<Order> Function() operation) async {
    final operationId = ++_operationSequence;
    _status = OrdersControllerStatus.loading;
    _error = null;
    _unexpectedError = null;
    notifyListeners();

    try {
      final result = await operation();
      if (operationId != _operationSequence) {
        return result;
      }

      _order = result;
      _status = OrdersControllerStatus.success;
      notifyListeners();
      return result;
    } on OrdersApiException catch (exception) {
      if (operationId != _operationSequence) {
        return null;
      }

      _error = exception;
      _status = OrdersControllerStatus.failure;
      notifyListeners();
      return null;
    } catch (exception) {
      if (operationId != _operationSequence) {
        return null;
      }

      _unexpectedError = exception;
      _status = OrdersControllerStatus.failure;
      notifyListeners();
      return null;
    }
  }

  Future<Order?> _failLocally(OrdersApiException exception) {
    _operationSequence++;
    _error = exception;
    _unexpectedError = null;
    _status = OrdersControllerStatus.failure;
    notifyListeners();
    return Future<Order?>.value();
  }
}