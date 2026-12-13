# Tabla de pedidos del backend movil.
# La clave de particion order_id permite operaciones directas por pedido sin
# aprovisionar capacidad: DynamoDB cobra por solicitud y escala bajo demanda.

locals {
  persistence_is_production = contains(
    ["prod", "production"],
    lower(trimspace(var.environment))
  )

  persistence_service_namespace = "${trimspace(var.service_name)}-"
}

resource "aws_dynamodb_table" "orders" {
  # TODO(reto): implementa este bloque
}