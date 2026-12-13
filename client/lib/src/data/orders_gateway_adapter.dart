// TODO(reto): archivo stubbeado; implementa los cuerpos.
import '../domain/create_order_request.dart';
import '../domain/order.dart';
import '../domain/orders_gateway.dart';
import 'orders_api_client.dart';

/// Adapta el cliente HTTP al puerto que consume la capa de dominio.
///
/// La presentación y los casos de uso dependen únicamente de [OrdersGateway].
/// Este adaptador no reimplementa las operaciones HTTP: delega en
/// [OrdersApiClient], que es el dueño de la lógica de transporte y de la
/// interpretación de respuestas.
class OrdersGatewayAdapter implements OrdersGateway {
  const OrdersGatewayAdapter(this._apiClient);

  final OrdersApiClient _apiClient;

  @override
  Future<Order> getOrder(String orderId) {
    throw UnimplementedError('TODO(reto): getOrder');
  }

  @override
  Future<Order> createOrder(CreateOrderRequest request) {
    throw UnimplementedError('TODO(reto): createOrder');
  }

  @override
  Future<Order> fetchOrder(String orderId) {
    throw UnimplementedError('TODO(reto): fetchOrder');
  }

  @override
  Future<Order> submitOrder(CreateOrderRequest request) {
    throw UnimplementedError('TODO(reto): submitOrder');
  }
}