# Contrato materializado del ambiente.
# Los demas modulos no reconstruyen nombres ni convenciones: consumen estas
# salidas para que persistencia, registro y API usen exactamente los mismos
# valores de servicio, ambiente, region, puerto, matriz e2e y etiquetas.

locals {
  # Se usa prefijo contract_ para no colisionar con otros locales del modulo.
  contract_service_name     = lower(trimspace(var.service))
  contract_environment_name = lower(trimspace(var.environment))
  contract_name_prefix      = "${local.contract_service_name}-${local.contract_environment_name}"
  contract_region           = trimspace(var.region)
  contract_port             = var.port
  contract_e2e_matrix       = [for node in var.e2e_matrix : node]

  contract_resource_names = {
    orders_table   = "${local.contract_name_prefix}-orders"
    ecr_repository = "${local.contract_name_prefix}-api"
    api_function   = "${local.contract_name_prefix}-api"
    execution_role = "${local.contract_name_prefix}-execution"
  }

  contract_tags = {
    Application = local.contract_service_name
    Environment = local.contract_environment_name
    ManagedBy   = "terraform"
    Purpose     = "mobile-orders-e2e"
  }

  contract_image = {
    repository = local.contract_resource_names.ecr_repository
    tag        = "latest"
  }

  contract_execution_role = {
    name = local.contract_resource_names.execution_role
    path = "/"
  }

  contract_trusted_repository = "pragma/mobile-orders-app"
}

output "service" {
  description = "Nombre logico del servicio ya normalizado."
  value       = local.contract_service_name
}

output "service_name" {
  description = "Alias compatible para consumidores que nombran el servicio como service_name."
  value       = local.contract_service_name
}

output "environment" {
  description = "Ambiente materializado del despliegue."
  value       = local.contract_environment_name
}

output "environment_name" {
  description = "Alias compatible para consumidores que nombran el ambiente como environment_name."
  value       = local.contract_environment_name
}

output "name_prefix" {
  description = "Prefijo unico servicio-ambiente para nombrar recursos sin colisiones."
  value       = local.contract_name_prefix
}

output "region" {
  description = "Region efectiva del contrato de infraestructura."
  value       = local.contract_region
}

output "port" {
  description = "Puerto del contrato HTTP que consumira la app movil."
  value       = local.contract_port
}

output "api_port" {
  description = "Alias explicito del puerto para el modulo de API."
  value       = local.contract_port
}

output "e2e_matrix" {
  description = "Matriz e2e fija de cinco nodos para las pruebas de extremo a extremo."
  value       = local.contract_e2e_matrix
}

output "e2e_node_count" {
  description = "Numero de nodos de la matriz e2e, util para validaciones de aceptacion."
  value       = length(local.contract_e2e_matrix)
}

output "resource_names" {
  description = "Mapa unico de nombres de recursos por capacidad."
  value       = local.contract_resource_names
}

output "orders_table_name" {
  description = "Nombre de la tabla DynamoDB de pedidos."
  value       = local.contract_resource_names.orders_table
}

output "repository_name" {
  description = "Nombre del repositorio ECR de la API."
  value       = local.contract_resource_names.ecr_repository
}

output "function_name" {
  description = "Nombre de la funcion que expone la API de pedidos."
  value       = local.contract_resource_names.api_function
}

output "execution_role_name" {
  description = "Nombre del rol de ejecucion de la API."
  value       = local.contract_resource_names.execution_role
}

output "tags" {
  description = "Etiquetas comunes que todos los recursos deben heredar."
  value       = local.contract_tags
}

output "container_image" {
  description = "Contrato de imagen con repositorio logico y etiqueta."
  value       = local.contract_image
}

output "image" {
  description = "Referencia de imagen en formato repositorio:etiqueta para el despliegue."
  value       = "${local.contract_image.repository}:${local.contract_image.tag}"
}

output "trusted_repository" {
  description = "Repositorio de codigo autorizado para publicar artefactos del servicio."
  value       = local.contract_trusted_repository
}

output "execution_role" {
  description = "Contrato del rol de ejecucion: nombre y ruta IAM."
  value       = local.contract_execution_role
}