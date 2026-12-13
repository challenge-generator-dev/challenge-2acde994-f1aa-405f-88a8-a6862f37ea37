# Contrato publico del modulo de API. El nombre y el ARN siempre describen la
# funcion desplegada; los endpoints solo contienen una URL cuando el ambiente
# activo es e2e y la Function URL fue creada.

output "function_name" {
  description = "Nombre fisico de la funcion Lambda que implementa la API de pedidos."
  value       = aws_lambda_function.api.function_name
}

output "function_arn" {
  description = "ARN de la funcion Lambda, util para integraciones y politicas de acceso."
  value       = aws_lambda_function.api.arn
}

output "name" {
  description = "Alias corto del nombre de la funcion para composicion entre modulos."
  value       = aws_lambda_function.api.function_name
}

output "arn" {
  description = "Alias corto del ARN de la funcion para composicion entre modulos."
  value       = aws_lambda_function.api.arn
}

output "function_url_enabled" {
  description = "Indica si este despliegue habilito el endpoint publico exclusivo de e2e."
  value       = local.api_function_url_enabled
}

output "e2e_endpoint" {
  description = "URL HTTPS de la Function URL en e2e; null en cualquier otro ambiente."
  value       = local.api_function_url_enabled ? aws_lambda_function_url.e2e[0].function_url : null
}

output "e2e_function_url" {
  description = "Alias explicito del endpoint HTTPS habilitado para la matriz e2e."
  value       = local.api_function_url_enabled ? aws_lambda_function_url.e2e[0].function_url : null
}

output "function_url" {
  description = "Endpoint efectivo de la funcion cuando la Function URL esta disponible."
  value       = local.api_function_url_enabled ? aws_lambda_function_url.e2e[0].function_url : null
}

output "api_endpoint" {
  description = "Endpoint que la aplicacion movil puede consumir durante las pruebas e2e."
  value       = local.api_function_url_enabled ? aws_lambda_function_url.e2e[0].function_url : null
}

output "endpoint" {
  description = "Alias generico del endpoint e2e para consumidores de la capa de composicion."
  value       = local.api_function_url_enabled ? aws_lambda_function_url.e2e[0].function_url : null
}