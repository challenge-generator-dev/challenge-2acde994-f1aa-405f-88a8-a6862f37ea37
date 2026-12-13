# Contrato efectivo del despliegue. La aplicacion movil solo necesita tomar
# api_endpoint como URL base para consultar y crear pedidos.

output "environment_config" {
  description = "Configuracion compartida que se materializo en los modulos de infraestructura."
  value = {
    service_name      = module.environment.service_name
    environment       = module.environment.environment
    region            = module.environment.region
    api_port          = module.environment.api_port
    e2e_matrix        = module.environment.e2e_matrix
    e2e_node_count    = module.environment.e2e_node_count
    name_prefix       = module.environment.name_prefix
    resource_names    = module.environment.resource_names
    tags              = module.environment.tags
    source_repository = module.environment.trusted_repository
  }
}

output "service_name" {
  description = "Nombre logico del servicio desplegado."
  value       = module.environment.service_name
}

output "environment" {
  description = "Ambiente efectivo del despliegue."
  value       = module.environment.environment
}

output "region" {
  description = "Region donde se aprovisionan los recursos."
  value       = module.environment.region
}

output "api_port" {
  description = "Puerto que la API expone a la aplicacion movil."
  value       = module.environment.api_port
}

output "port" {
  description = "Alias del puerto HTTP para consumidores existentes."
  value       = module.environment.api_port
}

output "e2e_matrix" {
  description = "Matriz de nodos utilizada por las pruebas de extremo a extremo."
  value       = module.environment.e2e_matrix
}

output "e2e_node_count" {
  description = "Cantidad de nodos e2e; debe ser cinco."
  value       = module.environment.e2e_node_count
}

output "orders_table_name" {
  description = "Nombre de la tabla DynamoDB donde se almacenan los pedidos."
  value       = module.persistence.orders_table_name
}

output "orders_table_arn" {
  description = "ARN de la tabla de pedidos para politicas y verificaciones."
  value       = module.persistence.orders_table_arn
}

output "table_name" {
  description = "Alias corto del nombre de la tabla de pedidos."
  value       = module.persistence.orders_table_name
}

output "api_repository_name" {
  description = "Nombre del repositorio ECR que almacena la imagen de la API."
  value       = module.registry.repository_name
}

output "api_repository_url" {
  description = "URL del repositorio ECR usado como origen confiable de la imagen."
  value       = module.registry.repository_url
}

output "api_repository_arn" {
  description = "ARN del repositorio ECR de la API."
  value       = module.registry.repository_arn
}

output "repository_url" {
  description = "Alias compatible de la URL del repositorio de imagenes."
  value       = module.registry.repository_url
}

output "api_image_uri" {
  description = "Referencia completa de la imagen que ejecuta la funcion Lambda."
  value       = local.api_image_uri
}

output "api_function_name" {
  description = "Nombre de la funcion Lambda que implementa la API de pedidos."
  value       = module.api.function_name
}

output "api_function_arn" {
  description = "ARN de la funcion Lambda de la API."
  value       = module.api.function_arn
}

output "function_name" {
  description = "Alias corto del nombre de la funcion."
  value       = module.api.function_name
}

output "api_endpoint" {
  description = "Endpoint HTTP que consume la aplicacion movil para pedidos."
  value       = module.api.api_endpoint
}

output "e2e_endpoint" {
  description = "Endpoint de la Function URL disponible en el ambiente e2e."
  value       = module.api.e2e_endpoint
}

output "endpoint" {
  description = "Alias del endpoint efectivo de la API."
  value       = module.api.api_endpoint
}

output "deployment_contract" {
  description = "Vista consolidada para configurar el cliente movil y validar el despliegue."
  value = {
    service     = module.environment.service_name
    environment = module.environment.environment
    endpoint    = module.api.api_endpoint
    api_port    = module.environment.api_port
    e2e_nodes   = module.environment.e2e_node_count
    persistence = {
      table_name = module.persistence.orders_table_name
      table_arn  = module.persistence.orders_table_arn
    }
    registry = {
      repository_name = module.registry.repository_name
      repository_url  = module.registry.repository_url
      image_uri       = local.api_image_uri
    }
    api = {
      function_name = module.api.function_name
      function_arn  = module.api.function_arn
    }
  }
}