import 'create_order_request.dart';
import 'order.dart';

/// Puerto de salida que abstrae las operaciones del dominio sobre pedidos.
///
/// La capa de presentación depende únicamente de este contrato. La capa de
/// datos puede implementarlo mediante HTTP, una caché local o un doble de
/// pruebas sin modificar los casos de uso que consumen el puerto.
abstract class OrdersGateway {
  /// Recupera un pedido existente a partir de su identificador.
  ///
  /// Debe lanzar [OrdersApiException] cuando la operación remota falla o
  /// cuando la respuesta no puede convertirse en una entidad [Order] válida.
  Future<Order> getOrder(String orderId);

  /// Solicita la creación de un pedido y devuelve su representación
  /// confirmada, incluyendo identificador, estado y total calculado.
  Future<Order> createOrder(CreateOrderRequest request);

  /// Alias de lectura para consumidores que prefieren una semántica de
  /// consulta. La implementación concreta solo necesita definir [getOrder].
  Future<Order> fetchOrder(String orderId) => getOrder(orderId);

  /// Alias de escritura que mantiene el contrato abierto a casos de uso que
  /// expresan la operación como el envío de una nueva orden.
  Future<Order> submitOrder(CreateOrderRequest request) {
    return createOrder(request);
  }
}