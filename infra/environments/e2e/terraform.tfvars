# Valores del ambiente e2e. Los nombres incluyen servicio y ambiente para que
# puedan convivir con otros despliegues sin colisiones y para facilitar la
# limpieza selectiva de recursos temporales.

region      = "us-east-1"
service     = "mobile-orders"
environment = "e2e"
port        = 3000

# Matriz contractual de cinco nodos. Cada posicion representa una ejecucion
# independiente de las pruebas de extremo a extremo de la aplicacion movil.
e2e_matrix = [1, 2, 3, 4, 5]

# Nombres separados por ambiente usados por la composicion raiz. Deben
# mantenerse alineados con las salidas del modulo de contrato de entorno.
resource_names = {
  orders_table   = "mobile-orders-e2e-orders"
  ecr_repository = "mobile-orders-e2e-api"
  api_function   = "mobile-orders-e2e-api"
  execution_role = "mobile-orders-e2e-execution"
}

# REEMPLAZAR antes de un apply real: el identificador de cuenta y la URI del
# repositorio son marcadores. La imagen debe existir previamente en ECR y usar
# una etiqueta inmutable, preferiblemente derivada del commit de la API.
image = {
  repository = "123456789012.dkr.ecr.us-east-1.amazonaws.com/mobile-orders-e2e-api"
  tag        = "e2e-2026-01-01"
}

# Repositorio de codigo autorizado para publicar los artefactos del servicio.
trusted_repository = "pragma/mobile-orders-app"

# REEMPLAZAR antes de un apply real: referencia del rol de ejecucion existente.
# El rol real debe confiar en lambda.amazonaws.com y tener permisos minimos de
# logs y DynamoDB sobre la tabla de pedidos de este ambiente.
execution_role = {
  name = "mobile-orders-e2e-execution"
  path = "/"
}

# Etiquetas comunes para trazabilidad, gobierno y control de costos.
tags = {
  Application = "mobile-orders"
  Environment = "e2e"
  ManagedBy   = "terraform"
  Purpose     = "mobile-orders-e2e"
  Owner       = "pragma-mobile-team"
  CostCenter  = "e2e-automation"
}