/// Línea de pedido inmutable asociada a un producto del catálogo.
class OrderItem {
  const OrderItem({
    required this.productId,
    required this.quantity,
    required this.unitPrice,
  });

  final String productId;
  final int quantity;
  final double unitPrice;

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    final quantityValue = _readNum(json, 'quantity');
    if (quantityValue < 0) {
      throw FormatException(
        'El campo "quantity" no puede ser negativo.',
        quantityValue,
      );
    }

    return OrderItem(
      productId: _readString(json, 'productId'),
      quantity: quantityValue.toInt(),
      unitPrice: _readNum(json, 'unitPrice').toDouble(),
    );
  }

  double get subtotal => unitPrice * quantity;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'productId': productId,
      'quantity': quantity,
      'unitPrice': unitPrice,
    };
  }

  OrderItem copyWith({
    String? productId,
    int? quantity,
    double? unitPrice,
  }) {
    return OrderItem(
      productId: productId ?? this.productId,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is OrderItem &&
            other.productId == productId &&
            other.quantity == quantity &&
            other.unitPrice == unitPrice;
  }

  @override
  int get hashCode => Object.hash(productId, quantity, unitPrice);

  @override
  String toString() {
    return 'OrderItem(productId: $productId, quantity: $quantity, '
        'unitPrice: $unitPrice)';
  }
}

/// Entidad de dominio que representa un pedido confirmado por la API.
class Order {
  const Order({
    required this.id,
    required this.customerId,
    required this.status,
    required this.items,
    required this.total,
    required this.createdAt,
  });

  final String id;
  final String customerId;
  final String status;
  final List<OrderItem> items;
  final double total;
  final String createdAt;

  factory Order.fromJson(Map<String, dynamic> json) {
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

    return Order(
      id: _readString(json, 'id'),
      customerId: _readString(json, 'customerId'),
      status: _readString(json, 'status'),
      items: List<OrderItem>.unmodifiable(items),
      total: _readNum(json, 'total').toDouble(),
      createdAt: _readString(json, 'createdAt'),
    );
  }

  int get totalUnits {
    return items.fold<int>(0, (sum, item) => sum + item.quantity);
  }

  DateTime? get createdAtDate => DateTime.tryParse(createdAt);

  bool get isPending => status.toLowerCase() == 'pending';

  bool get isCompleted {
    final normalized = status.toLowerCase();
    return normalized == 'completed' || normalized == 'delivered';
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'customerId': customerId,
      'status': status,
      'items': items
          .map((item) => item.toJson())
          .toList(growable: false),
      'total': total,
      'createdAt': createdAt,
    };
  }

  Order copyWith({
    String? id,
    String? customerId,
    String? status,
    List<OrderItem>? items,
    double? total,
    String? createdAt,
  }) {
    return Order(
      id: id ?? this.id,
      customerId: customerId ?? this.customerId,
      status: status ?? this.status,
      items: items ?? this.items,
      total: total ?? this.total,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is Order &&
            other.id == id &&
            other.customerId == customerId &&
            other.status == status &&
            _itemsEqual(other.items, items) &&
            other.total == total &&
            other.createdAt == createdAt;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      customerId,
      status,
      Object.hashAll(items),
      total,
      createdAt,
    );
  }

  @override
  String toString() {
    return 'Order(id: $id, customerId: $customerId, status: $status, '
        'items: ${items.length}, total: $total, createdAt: $createdAt)';
  }
}

String _readString(Map<String, dynamic> json, String key) {
  final value = json[key];
  if (value is! String || value.trim().isEmpty) {
    throw FormatException(
      'El campo "$key" es obligatorio y debe ser texto no vacío.',
      value,
    );
  }
  return value;
}

num _readNum(Map<String, dynamic> json, String key) {
  final value = json[key];
  if (value is! num) {
    throw FormatException(
      'El campo "$key" es obligatorio y debe ser numérico.',
      value,
    );
  }
  return value;
}

bool _itemsEqual(List<OrderItem> left, List<OrderItem> right) {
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