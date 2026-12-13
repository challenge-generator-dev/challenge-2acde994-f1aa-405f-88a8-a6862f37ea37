# Salidas del modulo de persistencia.
# La API necesita dos datos concretos para operar: el nombre de la tabla como
# variable de entorno y el ARN para construir la politica de minimo privilegio.
# Se publican alias en singular y con prefijo para que los consumidores no
# dependan de una convencion de nombres distinta.

output "table_name" {
  description = "Nombre fisico de la tabla DynamoDB de pedidos."
  value       = aws_dynamodb_table.orders.name
}

output "table_arn" {
  description = "ARN completo de la tabla de pedidos, usado en las politicas IAM de la API."
  value       = aws_dynamodb_table.orders.arn
}

output "name" {
  description = "Alias corto del nombre de la tabla para composicion entre modulos."
  value       = aws_dynamodb_table.orders.name
}

output "arn" {
  description = "Alias corto del ARN de la tabla para composicion entre modulos."
  value       = aws_dynamodb_table.orders.arn
}

output "table_id" {
  description = "Identificador de la tabla, equivalente al nombre en DynamoDB y util para pruebas de aceptacion."
  value       = aws_dynamodb_table.orders.id
}

output "orders_table_name" {
  description = "Alias semantico del nombre de la tabla de pedidos."
  value       = aws_dynamodb_table.orders.name
}

output "orders_table_arn" {
  description = "Alias semantico del ARN de la tabla de pedidos."
  value       = aws_dynamodb_table.orders.arn
}

output "table_index_arn" {
  description = "Patron ARN de los indices secundarios, necesario si la API consulta por cliente o por estado."
  value       = "${aws_dynamodb_table.orders.arn}/index/*"
}

output "iam_resource_arns" {
  description = "Lista de recursos autorizables para operaciones de lectura y escritura sobre la tabla y sus indices."
  value = [
    aws_dynamodb_table.orders.arn,
    "${aws_dynamodb_table.orders.arn}/index/*"
  ]
}