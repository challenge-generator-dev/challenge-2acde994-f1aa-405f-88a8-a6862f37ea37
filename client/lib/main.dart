import 'package:flutter/material.dart';

import 'src/core/http_client.dart';
import 'src/data/orders_api_client.dart';
import 'src/data/orders_gateway_adapter.dart';
import 'src/domain/create_order_request.dart';
import 'src/domain/order.dart';
import 'src/presentation/orders_controller.dart';

// Punto de entrada de la aplicación de pedidos.
// Arquitectura por capas: presentación (OrdersController) depende del puerto
// OrdersGateway; la capa de datos (OrdersApiClient) interpreta HTTP y JSON.
// El cliente HTTP se construye aquí y se inyecta por constructor.
void main() {
  final httpClient = HttpClient(
    baseUrl: const String.fromEnvironment(
      'API_BASE_URL',
      defaultValue: HttpClient.defaultBaseUrl,
    ),
  );
  final apiClient = OrdersApiClient(httpClient);
  final gateway = OrdersGatewayAdapter(apiClient);

  runApp(OrdersApp(controller: OrdersController(gateway)));
}

class OrdersApp extends StatelessWidget {
  const OrdersApp({super.key, required this.controller});

  final OrdersController controller;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Orders',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: OrdersHomePage(controller: controller),
    );
  }
}

class OrdersHomePage extends StatefulWidget {
  const OrdersHomePage({super.key, required this.controller});

  final OrdersController controller;

  @override
  State<OrdersHomePage> createState() => _OrdersHomePageState();
}

class _OrdersHomePageState extends State<OrdersHomePage> {
  final TextEditingController _orderIdField = TextEditingController();

  @override
  void dispose() {
    _orderIdField.dispose();
    super.dispose();
  }

  Future<void> _loadOrder() async {
    final orderId = _orderIdField.text.trim();
    if (orderId.isEmpty) {
      return;
    }
    await widget.controller.getOrder(orderId);
  }

  Future<void> _createSampleOrder() async {
    await widget.controller.createOrder(
      CreateOrderRequest(
        customerId: 'c-demo',
        items: const <OrderItem>[
          OrderItem(productId: 'p-demo', quantity: 1, unitPrice: 9.99),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pedidos')),
      body: ListenableBuilder(
        listenable: widget.controller,
        builder: (context, _) {
          final controller = widget.controller;
          final Order? order = controller.currentOrder;

          return Padding(
            padding: const EdgeInsets.all(16),
            child: ListView(
              children: <Widget>[
                TextField(
                  controller: _orderIdField,
                  decoration: const InputDecoration(
                    labelText: 'ID del pedido',
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: <Widget>[
                    ElevatedButton(
                      onPressed: controller.isLoading ? null : _loadOrder,
                      child: const Text('Consultar pedido'),
                    ),
                    const SizedBox(width: 12),
                    OutlinedButton(
                      onPressed:
                          controller.isLoading ? null : _createSampleOrder,
                      child: const Text('Crear pedido'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                if (controller.isLoading)
                  const Center(child: CircularProgressIndicator()),
                if (controller.hasError)
                  Text(
                    controller.error?.message ?? 'Error desconocido.',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                if (order != null) ...<Widget>[
                  Text('Pedido: ${order.id}'),
                  Text('Cliente: ${order.customerId}'),
                  Text('Estado: ${order.status}'),
                  Text('Total: ${order.total.toStringAsFixed(2)}'),
                  Text('Creado: ${order.createdAt}'),
                  for (final item in order.items)
                    Text(
                      '- ${item.productId} x${item.quantity} '
                      '(${item.unitPrice.toStringAsFixed(2)})',
                    ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}