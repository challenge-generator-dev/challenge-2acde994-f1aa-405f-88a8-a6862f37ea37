# La Function URL solo se materializa para el ambiente e2e. En cualquier otro
# ambiente el recurso tiene count = 0, por lo que no queda ningun endpoint HTTP
# publico asociado a la funcion Lambda.

locals {
  api_function_url_enabled = lower(trimspace(var.environment)) == "e2e"

  # La API movil solo necesita consultar y crear pedidos durante las pruebas e2e.
  api_function_url_cors_methods = ["GET", "POST"]
}

resource "aws_lambda_function_url" "e2e" {
  count = local.api_function_url_enabled ? 1 : 0

  function_name      = aws_lambda_function.api.function_name
  authorization_type = "NONE"

  cors {
    allow_credentials = false
    allow_headers     = ["content-type"]
    allow_methods     = local.api_function_url_cors_methods
    allow_origins     = ["*"]
    expose_headers    = ["content-type"]
    max_age           = 300
  }
}