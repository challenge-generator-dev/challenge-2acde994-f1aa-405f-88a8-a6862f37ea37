mock_provider "aws" {}

run "creates_on_demand_encrypted_orders_table" {
  command = plan

  module {
    source = "../../modules/persistence"
  }

  variables {
    service_name      = "orders"
    environment       = "dev"
    orders_table_name = "orders-dev-orders"
  }

  assert {
    condition     = aws_dynamodb_table.orders.billing_mode == "PAY_PER_REQUEST"
    error_message = "La tabla debe usar facturación bajo demanda."
  }

  assert {
    condition     = aws_dynamodb_table.orders.hash_key == "order_id"
    error_message = "La clave de partición debe ser order_id."
  }

  assert {
    condition     = length(aws_dynamodb_table.orders.attribute) == 1 && aws_dynamodb_table.orders.attribute[0].name == "order_id" && aws_dynamodb_table.orders.attribute[0].type == "S"
    error_message = "order_id debe declararse como un único atributo de tipo cadena."
  }

  assert {
    condition     = aws_dynamodb_table.orders.server_side_encryption[0].enabled == true
    error_message = "La tabla debe tener cifrado del lado del servidor."
  }
}

run "enables_production_table_safeguards" {
  command = plan

  module {
    source = "../../modules/persistence"
  }

  variables {
    service_name      = "orders"
    environment       = "production"
    orders_table_name = "orders-production-orders"
  }

  assert {
    condition     = aws_dynamodb_table.orders.point_in_time_recovery[0].enabled == true
    error_message = "Producción debe habilitar la recuperación a un punto en el tiempo."
  }

  assert {
    condition     = aws_dynamodb_table.orders.deletion_protection_enabled == true
    error_message = "Producción debe impedir el borrado accidental de la tabla."
  }
}

run "rejects_empty_orders_table_name" {
  command = plan

  module {
    source = "../../modules/persistence"
  }

  variables {
    service_name      = "orders"
    environment       = "dev"
    orders_table_name = ""
  }

  expect_failures = [
    aws_dynamodb_table.orders
  ]
}

run "rejects_table_outside_service_namespace" {
  command = plan

  module {
    source = "../../modules/persistence"
  }

  variables {
    service_name      = "orders"
    environment       = "dev"
    orders_table_name = "customers-dev"
  }

  expect_failures = [
    aws_dynamodb_table.orders
  ]
}

run "creates_immutable_scanned_api_repository" {
  command = plan

  module {
    source = "../../modules/registry"
  }

  variables {
    service_name        = "orders"
    environment         = "dev"
    api_repository_name = "orders-dev-api"
  }

  assert {
    condition     = aws_ecr_repository.api.image_tag_mutability == "IMMUTABLE"
    error_message = "Las etiquetas de las imágenes no deben poder sobrescribirse."
  }

  assert {
    condition     = aws_ecr_repository.api.image_scanning_configuration[0].scan_on_push == true
    error_message = "El repositorio debe escanear cada imagen al publicarla."
  }

  assert {
    condition     = aws_ecr_repository.api.encryption_configuration[0].encryption_type == "AES256"
    error_message = "El repositorio debe cifrar las imágenes con AES256."
  }
}

run "scopes_repository_name_to_environment" {
  command = plan

  module {
    source = "../../modules/registry"
  }

  variables {
    service_name        = "orders"
    environment         = "dev"
    api_repository_name = "orders-dev-api"
  }

  assert {
    condition     = aws_ecr_repository.api.name == "orders-dev-api"
    error_message = "El nombre del repositorio debe incluir servicio, ambiente y propósito."
  }
}

run "prevents_forced_deletion_in_production" {
  command = plan

  module {
    source = "../../modules/registry"
  }

  variables {
    service_name        = "orders"
    environment         = "production"
    api_repository_name = "orders-production-api"
  }

  assert {
    condition     = aws_ecr_repository.api.force_delete == false
    error_message = "Producción debe impedir el borrado forzado del repositorio."
  }
}