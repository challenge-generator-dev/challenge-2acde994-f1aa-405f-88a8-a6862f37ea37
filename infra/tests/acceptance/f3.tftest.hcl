mock_provider "aws" {}

run "deploys_image_based_api_function" {
  command = plan

  module {
    source = "../../modules/api"
  }

  variables {
    service_name                  = "orders"
    environment                   = "production"
    api_image_uri                 = "123456789012.dkr.ecr.us-east-1.amazonaws.com/orders-production-api:1.0.0"
    trusted_image_repository_url  = "123456789012.dkr.ecr.us-east-1.amazonaws.com/orders-production-api"
    lambda_execution_role_arn     = "arn:aws:iam::123456789012:role/orders-production-api"
    orders_table_name             = "orders-production"
    api_port                      = 9090
  }

  assert {
    condition     = aws_lambda_function.api.package_type == "Image"
    error_message = "La API debe desplegarse como una función Lambda basada en imagen."
  }

  assert {
    condition     = aws_lambda_function.api.image_uri == "123456789012.dkr.ecr.us-east-1.amazonaws.com/orders-production-api:1.0.0"
    error_message = "La función debe usar la imagen suministrada."
  }

  assert {
    condition     = aws_lambda_function.api.role == "arn:aws:iam::123456789012:role/orders-production-api"
    error_message = "La función debe asumir el rol de ejecución configurado."
  }

  assert {
    condition     = aws_lambda_function.api.function_name == "orders-production-api"
    error_message = "El nombre de la función debe derivarse del servicio y el ambiente."
  }
}

run "injects_api_runtime_configuration" {
  command = plan

  module {
    source = "../../modules/api"
  }

  variables {
    service_name                  = "orders"
    environment                   = "production"
    api_image_uri                 = "123456789012.dkr.ecr.us-east-1.amazonaws.com/orders-production-api:1.0.0"
    trusted_image_repository_url  = "123456789012.dkr.ecr.us-east-1.amazonaws.com/orders-production-api"
    lambda_execution_role_arn     = "arn:aws:iam::123456789012:role/orders-production-api"
    orders_table_name             = "orders-production"
    api_port                      = 9090
  }

  assert {
    condition     = aws_lambda_function.api.environment[0].variables["APP_ENV"] == "production"
    error_message = "APP_ENV debe recibir el ambiente de ejecución."
  }

  assert {
    condition     = aws_lambda_function.api.environment[0].variables["API_PORT"] == "9090"
    error_message = "API_PORT debe recibir el puerto configurado como cadena."
  }

  assert {
    condition     = aws_lambda_function.api.environment[0].variables["ORDERS_TABLE"] == "orders-production"
    error_message = "ORDERS_TABLE debe identificar la tabla de pedidos vinculada."
  }
}

run "rejects_image_outside_trusted_repository" {
  command = plan

  module {
    source = "../../modules/api"
  }

  variables {
    service_name                  = "orders"
    environment                   = "production"
    api_image_uri                 = "public.ecr.aws/docker/library/nginx:1.27"
    trusted_image_repository_url  = "123456789012.dkr.ecr.us-east-1.amazonaws.com/orders-production-api"
    lambda_execution_role_arn     = "arn:aws:iam::123456789012:role/orders-production-api"
    orders_table_name             = "orders-production"
    api_port                      = 9090
  }

  expect_failures = [
    aws_lambda_function.api
  ]
}

run "rejects_missing_orders_table_binding" {
  command = plan

  module {
    source = "../../modules/api"
  }

  variables {
    service_name                  = "orders"
    environment                   = "production"
    api_image_uri                 = "123456789012.dkr.ecr.us-east-1.amazonaws.com/orders-production-api:1.0.0"
    trusted_image_repository_url  = "123456789012.dkr.ecr.us-east-1.amazonaws.com/orders-production-api"
    lambda_execution_role_arn     = "arn:aws:iam::123456789012:role/orders-production-api"
    orders_table_name             = ""
    api_port                      = 9090
  }

  expect_failures = [
    aws_lambda_function.api
  ]
}