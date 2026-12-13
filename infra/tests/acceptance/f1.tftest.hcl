# Las pruebas se ejecutan contra el modulo de entorno de forma aislada.
# terraform_data no requiere proveedor AWS, credenciales ni recursos reales.

run "materializes_development_configuration" {
  command = plan

  module {
    source = "../../modules/environment"
  }

  variables {
    service_name = "orders"
    environment  = "dev"
    api_port     = 8080

    # Alias compatibles con la composicion del modulo raiz.
    service = "orders"
    port    = 8080
  }

  assert {
    condition = (
      terraform_data.environment_config.input.service_name == "orders" &&
      terraform_data.environment_config.input.environment == "dev" &&
      terraform_data.environment_config.input.api_port == 8080
    )
    error_message = "El contrato de desarrollo debe materializar orders, dev y el puerto 8080."
  }

  assert {
    condition     = length(keys(terraform_data.environment_config.input)) == 3
    error_message = "El contrato del entorno debe contener exactamente servicio, ambiente y puerto."
  }
}

run "materializes_production_configuration" {
  command = plan

  module {
    source = "../../modules/environment"
  }

  variables {
    service_name = "orders"
    environment  = "production"
    api_port     = 9090

    service = "orders"
    port    = 9090
  }

  assert {
    condition = (
      terraform_data.environment_config.input.service_name == "orders" &&
      terraform_data.environment_config.input.environment == "production" &&
      terraform_data.environment_config.input.api_port == 9090
    )
    error_message = "El contrato de produccion debe conservar el servicio y materializar puerto y ambiente indicados."
  }
}

run "rejects_unsupported_environment" {
  command = plan

  module {
    source = "../../modules/environment"
  }

  variables {
    service_name = "orders"
    environment  = "qa"
    api_port     = 8080

    service = "orders"
    port    = 8080
  }

  expect_failures = [
    var.environment
  ]
}

run "rejects_invalid_api_port" {
  command = plan

  module {
    source = "../../modules/environment"
  }

  variables {
    service_name = "orders"
    environment  = "dev"
    api_port     = 70000

    service = "orders"
    port    = 3000
  }

  expect_failures = [
    var.api_port
  ]
}