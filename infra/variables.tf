# Contrato de entrada raiz del aprovisionamiento.
# Estas variables son el unico punto donde se fija el contexto del despliegue:
# servicio, ambiente, red, matriz e2e, nombres, imagen, repositorio confiable
# y rol de ejecucion. El modulo raiz solo compone capacidades a partir de ellas.

variable "region" {
  description = "Region AWS donde se aprovisionan la tabla, el registro y la API. Debe coincidir con el provider para que los ARN construidos sean coherentes."
  type        = string
  default     = "us-east-1"

  validation {
    condition     = can(regex("^[a-z]{2}(-gov)?-[a-z]+-[0-9]$", var.region))
    error_message = "La region debe tener formato AWS valido, por ejemplo us-east-1."
  }
}

variable "service" {
  description = "Nombre logico del servicio de pedidos que consume la app movil. Se usa como prefijo de todos los recursos para evitar colisiones entre equipos."
  type        = string
  default     = "orders"

  validation {
    condition     = length(trimspace(var.service)) >= 3 && can(regex("^[a-z][a-z0-9-]*[a-z0-9]$", var.service))
    error_message = "El servicio debe tener al menos 3 caracteres, en minusculas, digitos o guiones, y no puede terminar en guion."
  }
}

variable "environment" {
  description = "Ambiente objetivo. El valor e2e habilita la matriz de cinco nodos y la exposicion publica de la Function URL solo para pruebas de extremo a extremo."
  type        = string
  default     = "e2e"

  validation {
    condition     = contains(["e2e", "dev", "staging", "prod"], var.environment)
    error_message = "El ambiente debe ser uno de: e2e, dev, staging o prod."
  }
}

variable "port" {
  description = "Puerto logico en el que la app movil espera alcanzar la API. El contrato HTTP del reto usa el puerto 3000 para el endpoint de pedidos."
  type        = number
  default     = 3000

  validation {
    condition     = var.port >= 1 && var.port <= 65535
    error_message = "El puerto debe estar entre 1 y 65535."
  }
}

variable "e2e_matrix" {
  description = "Matriz de nodos e2e. El reto fija cinco nodos estables e identificables; cada numero representa un nodo de ejecucion de las pruebas de extremo a extremo."
  type        = list(number)
  default     = [1, 2, 3, 4, 5]

  validation {
    condition     = length(var.e2e_matrix) == 5 && length(distinct(var.e2e_matrix)) == 5 && alltrue([for node in var.e2e_matrix : node >= 1 && node <= 5])
    error_message = "La matriz e2e debe contener exactamente cinco nodos unicos numerados del 1 al 5."
  }
}

variable "resource_names" {
  description = "Nombres base de los recursos por capacidad. Se admiten claves adicionales para que los modulos de persistencia, registro y API compartan un mismo mapa de nombres."
  type        = map(string)
  default = {
    orders_table   = "orders"
    ecr_repository = "orders-api"
    api_function   = "orders-api"
  }

  validation {
    condition     = length(var.resource_names) > 0 && alltrue([for name in values(var.resource_names) : length(trimspace(name)) > 0])
    error_message = "El mapa de nombres de recursos no puede estar vacio y ninguno de sus valores puede ser una cadena en blanco."
  }
}

variable "image" {
  description = "Imagen de contenedor de la API: repositorio logico y etiqueta. El modulo de registro resuelve la URL final del repositorio ECR a partir de este contrato."
  type = object({
    repository = string
    tag        = string
  })
  default = {
    repository = "orders-api"
    tag        = "latest"
  }

  validation {
    condition     = length(trimspace(var.image.repository)) > 0 && length(trimspace(var.image.tag)) > 0 && !can(regex("\\s", "${var.image.repository}${var.image.tag}"))
    error_message = "La imagen debe declarar repositorio y etiqueta sin espacios en blanco."
  }
}

variable "trusted_repository" {
  description = "Repositorio de codigo confiable en formato organizacion/repositorio. Es la fuente autorizada para construir y publicar la imagen que se despliega en el ambiente e2e."
  type        = string
  default     = "pragma/mobile-orders-app"

  validation {
    condition     = can(regex("^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$", var.trusted_repository))
    error_message = "El repositorio confiable debe tener formato organizacion/repositorio."
  }
}

variable "execution_role" {
  description = "Contrato del rol de ejecucion de la API. El nombre se usa al crear el rol y la ruta permite alinearlo con las convenciones IAM de la organizacion sin credenciales embebidas."
  type = object({
    name = string
    path = string
  })
  default = {
    name = "orders-api-execution"
    path = "/"
  }

  validation {
    condition     = length(trimspace(var.execution_role.name)) >= 3 && can(regex("^/([A-Za-z0-9/_-]+/)?$", var.execution_role.path))
    error_message = "El rol de ejecucion requiere un nombre de al menos 3 caracteres y una ruta IAM que empiece y termine en /."
  }
}

variable "tags" {
  description = "Etiquetas comunes aplicadas a todos los recursos. Facilitan trazabilidad de costos y gobierno sin incluir identificadores de cuenta ni secretos."
  type        = map(string)
  default = {
    ManagedBy   = "terraform"
    Application = "mobile-orders"
  }

  validation {
    condition     = alltrue([for key, value in var.tags : length(trimspace(key)) > 0 && length(trimspace(value)) > 0])
    error_message = "Las etiquetas comunes no pueden tener claves ni valores vacios."
  }
}