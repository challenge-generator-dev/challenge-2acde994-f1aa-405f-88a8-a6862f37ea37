import 'order.dart';

/// Datos de entrada necesarios para solicitar la creación de un pedido.
///
/// La lista se expone como inmutable para que la capa de presentación no
/// pueda alterar una solicitud mientras está siendo enviada a la API.
class CreateOrderRequest {
  CreateOrderRequest({
    required this.customerId,
    required List<OrderItem> items,
  }) : items = List<OrderItem>.unmodifiable(items) {
    if (customerId.trim().isEmpty) {
      throw ArgumentError.value(
        customerId,
        'customerId',
        'El identificador del cliente es obligatorio.',
      );
    }
  }

  final String customerId;
  final List<OrderItem> items;

  factory CreateOrderRequest.fromJson(Map<String, dynamic> json) {
    final rawCustomerId = json['customerId'];
    if (rawCustomerId is! String || rawCustomerId.trim().isEmpty) {
      throw FormatException(
        'El campo "customerId" es obligatorio y debe ser texto no vacío.',
        rawCustomerId,
      );
    }

    final rawItems = json['items'];
    if (rawItems is! List) {
      throw FormatException(
        'El campo "items" es obligatorio y debe ser una lista.',
        rawItems,
      );
    }

    final items = <OrderItem>[];
    for (final rawItem in rawItems) {
      if (rawItem is Map<String, dynamic>) {
        items.add(OrderItem.fromJson(rawItem));
      } else if (rawItem is Map) {
        items.add(
          OrderItem.fromJson(Map<String, dynamic>.from(rawItem)),
        );
      } else {
        throw FormatException(
          'Cada elemento de "items" debe ser un objeto JSON.',
          rawItem,
        );
      }
    }

    return CreateOrderRequest(
      customerId: rawCustomerId,
      items: items,
    );
  }

  bool get hasItems => items.isNotEmpty;

  int get totalUnits {
    return items.fold<int>(0, (sum, item) => sum + item.quantity);
  }

  double get estimatedTotal {
    return items.fold<double>(
      0,
      (sum, item) => sum + item.subtotal,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'customerId': customerId,
      'items': items
          .map((item) => item.toJson())
          .toList(growable: false),
    };
  }

  CreateOrderRequest copyWith({
    String? customerId,
    List<OrderItem>? items,
  }) {
    return CreateOrderRequest(
      customerId: customerId ?? this.customerId,
      items: items ?? this.items,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is CreateOrderRequest &&
            other.customerId == customerId &&
            _requestItemsEqual(other.items, items);
  }

  @override
  int get hashCode {
    return Object.hash(customerId, Object.hashAll(items));
  }

  @override
  String toString() {
    return 'CreateOrderRequest(customerId: $customerId, '
        'items: ${items.length}, estimatedTotal: $estimatedTotal)';
  }
}

bool _requestItemsEqual(List<OrderItem> left, List<OrderItem> right) {
  if (identical(left, right)) {
    return true;
  }
  if (left.length != right.length) {
    return false;
  }
  for (var index = 0; index < left.length; index++) {
    if (left[index] != right[index]) {
      return false;
    }
  }
  return true;
}