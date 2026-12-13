# Composicion raiz del backend movil.
# El modulo de entorno es la unica fuente de nombres y convenciones; los demas
# modulos reciben ese contrato para evitar diferencias entre ambientes.

locals {
  api_image_tag = coalesce(
    try(tostring(var.image.tag), null),
    "latest"
  )

  # Una URI explicita tiene prioridad. En el flujo normal se construye con el
  # repositorio ECR administrado por este mismo despliegue.
  api_image_uri = coalesce(
    try(tostring(var.image.image_uri), null),
    try(tostring(var.image.uri), null),
    "${module.registry.repository_url}:${local.api_image_tag}"
  )

  # El contrato de rol puede llegar como ARN directo o como objeto con arn/role_arn.
  lambda_execution_role_arn = try(
    tostring(var.execution_role.arn),
    tostring(var.execution_role.role_arn),
    tostring(var.execution_role),
    null
  )
}

module "environment" {
  source = "./modules/environment"

  service       = var.service
  environment   = var.environment
  region        = var.region
  port          = var.port
  e2e_matrix    = var.e2e_matrix
  tags          = var.tags
  resource_names = var.resource_names
}

module "persistence" {
  source = "./modules/persistence"

  service           = module.environment.service
  environment       = module.environment.environment
  region            = module.environment.region
  table_name        = module.environment.orders_table_name
  orders_table_name = module.environment.orders_table_name
  tags              = module.environment.tags
}

module "registry" {
  source = "./modules/registry"

  service             = module.environment.service
  environment         = module.environment.environment
  repository_name     = module.environment.repository_name
  name_prefix         = module.environment.name_prefix
  tags                = module.environment.tags
  force_delete        = false
  image_tag_mutability = "IMMUTABLE"
  scan_on_push        = true
  encryption_type     = "AES256"
}

module "api" {
  source = "./modules/api"

  service         = module.environment.service
  environment     = module.environment.environment
  port            = module.environment.api_port
  image           = var.image
  image_uri       = local.api_image_uri
  repository_url  = module.registry.repository_url
  trusted_repository = module.registry.repository_url

  execution_role     = var.execution_role
  execution_role_arn = local.lambda_execution_role_arn

  orders_table_name = module.persistence.orders_table_name
  orders_table_arn  = module.persistence.orders_table_arn
  table_name        = module.persistence.orders_table_name
  table_arn         = module.persistence.orders_table_arn

  function_name  = module.environment.function_name
  name_prefix    = module.environment.name_prefix
  resource_names = module.environment.resource_names

  # El modulo conserva las variables obligatorias del contrato HTTP y estas
  # entradas agregan trazabilidad para las pruebas e2e y la politica de datos.
  environment_variables = {
    E2E_NODE_COUNT   = tostring(module.environment.e2e_node_count)
    ORDERS_TABLE_ARN = module.persistence.orders_table_arn
  }

  tags              = module.environment.tags
  authorization_type = "NONE"

  depends_on = [
    module.persistence,
    module.registry
  ]
}