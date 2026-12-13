# Salidas del registro privado de artefactos.
# La API necesita la URL para construir la referencia imagen:etiqueta y el ARN
# para comprobar que el artefacto desplegado pertenece al repositorio creado
# por este modulo, sin codificar cuentas ni regiones en el despliegue.

output "repository_url" {
  description = "URL del repositorio ECR privado donde se publican las imagenes de la API."
  value       = aws_ecr_repository.api.repository_url
}

output "repository_arn" {
  description = "ARN del repositorio ECR, util para vincular permisos y validar el origen confiable del artefacto."
  value       = aws_ecr_repository.api.arn
}

output "repository_name" {
  description = "Nombre fisico del repositorio ECR de la API."
  value       = aws_ecr_repository.api.name
}

output "registry_id" {
  description = "Identificador del registro AWS propietario del repositorio."
  value       = aws_ecr_repository.api.registry_id
}

output "repository_uri" {
  description = "Alias de la URI del repositorio para consumidores que nombran la referencia como URI."
  value       = aws_ecr_repository.api.repository_url
}

output "url" {
  description = "Alias corto de la URL del repositorio para la composicion del modulo raiz."
  value       = aws_ecr_repository.api.repository_url
}

output "arn" {
  description = "Alias corto del ARN del repositorio para politicas IAM y verificaciones de contrato."
  value       = aws_ecr_repository.api.arn
}