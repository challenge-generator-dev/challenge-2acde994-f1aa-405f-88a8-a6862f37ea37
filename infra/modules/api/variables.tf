# Entradas del módulo que despliega la API de pedidos como función Lambda.
# El módulo no reconstruye nombres ni convenciones: recibe el contrato de
# imagen, identidad, persistencia, red y etiquetado producido por los demás
# módulos y lo materializa en la configuración de ejecución.

variable "service" {
  description = "Nombre lógico del servicio; se utiliza para componer el nombre de la función."
  type        = string
  default     = "orders"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,30}[a-z0-9]$", var.service))
    error_message = "service debe ser un identificador en minúsculas válido para nombres de recursos AWS."
  }
}

variable "environment" {
  description = "Ambiente de ejecución inyectado en la función Lambda."
  type        = string
  default     = "e2e"
  nullable    = false

  validation {
    condition = (
      length(var.environment) >= 2 &&
      length(var.environment) <= 32 &&
      can(regex("^[a-z0-9]+(?:-[a-z0-9]+)*$", var.environment))
    )
    error_message = "environment debe ser un identificador corto en minúsculas, sin espacios ni caracteres especiales."
  }
}

variable "port" {
  description = "Puerto HTTP que la aplicación móvil espera consumir a través del contrato de la API."
  type        = number
  default     = 3000
  nullable    = false

  validation {
    condition     = var.port == floor(var.port) && var.port >= 1 && var.port <= 65535
    error_message = "port debe ser un número entero comprendido entre 1 y 65535."
  }
}

variable "image" {
  description = "Imagen de contenedor confiable. Acepta una referencia completa o el descriptor { repository, tag } del contrato compartido."
  type        = any
  default     = "orders-e2e-api:latest"
  nullable    = false
}

variable "image_uri" {
  description = "URI opcional ya resuelta de la imagen; si se suministra, evita recomponerla a partir del repositorio y la etiqueta."
  type        = string
  default     = null
  nullable    = true
}

variable "repository_url" {
  description = "URL opcional del repositorio ECR que publica la imagen de la API."
  type        = string
  default     = null
  nullable    = true
}

variable "api_image_uri" {
  description = "URI de la imagen de la API ya resuelta por la composición raíz; tiene prioridad sobre la recomposición local."
  type        = string
  default     = null
  nullable    = true
}

variable "trusted_repository" {
  description = "Origen de código autorizado para producir artefactos desplegables, por ejemplo pragma/mobile-orders-app."
  type        = string
  default     = "pragma/mobile-orders-app"
  nullable    = false

  validation {
    condition = (
      length(trimspace(var.trusted_repository)) >= 3 &&
      !can(regex("\\s", var.trusted_repository))
    )
    error_message = "trusted_repository debe identificar un origen no vacío y no puede contener espacios."
  }
}

variable "trusted_image_repository_url" {
  description = "URL del repositorio de imágenes confiable contra el que se valida el origen de la imagen desplegada."
  type        = string
  default     = null
  nullable    = true
}

variable "execution_role" {
  description = "Rol de ejecución suministrado como nombre, ARN o descriptor { name, path, arn } por el contrato de identidad."
  type        = any
  default = {
    name = "orders-e2e-execution"
    path = "/"
    arn  = null
  }
  nullable = false
}

variable "execution_role_arn" {
  description = "ARN opcional del rol IAM que Lambda asumirá durante la ejecución."
  type        = string
  default     = null
  nullable    = true
}

variable "orders_table_name" {
  description = "Nombre de la tabla DynamoDB de pedidos que se inyecta como variable de entorno."
  type        = string
  default     = "orders-e2e-orders"
  nullable    = false

  validation {
    condition     = length(trimspace(var.orders_table_name)) > 0
    error_message = "orders_table_name no puede estar vacío: la API debe quedar vinculada a la tabla de pedidos."
  }
}

variable "orders_table_arn" {
  description = "ARN opcional de la tabla de pedidos para construir políticas de acceso de mínimo privilegio."
  type        = string
  default     = null
  nullable    = true
}

variable "table_name" {
  description = "Alias compatible del nombre de tabla para consumidores que componen el módulo con salidas de persistencia."
  type        = string
  default     = "orders-e2e-orders"
  nullable    = true
}

variable "table_arn" {
  description = "Alias compatible del ARN de la tabla de pedidos."
  type        = string
  default     = null
  nullable    = true
}

variable "function_name" {
  description = "Nombre físico de la función Lambda que expone la API."
  type        = string
  default     = "orders-e2e-api"
  nullable    = false

  validation {
    condition     = can(regex("^[A-Za-z0-9-_]{1,64}$", var.function_name))
    error_message = "function_name debe cumplir la longitud y los caracteres permitidos por AWS Lambda."
  }
}

variable "name_prefix" {
  description = "Prefijo servicio-ambiente opcional suministrado por el contrato compartido."
  type        = string
  default     = null
  nullable    = true
}

variable "resource_names" {
  description = "Mapa opcional de nombres lógicos de recursos para mantener compatibilidad con la composición raíz."
  type        = any
  default     = {}
  nullable    = false
}

variable "memory_size" {
  description = "Memoria en MiB asignada a cada ejecución de la función."
  type        = number
  default     = 512
  nullable    = false

  validation {
    condition     = var.memory_size >= 128 && var.memory_size <= 10240 && var.memory_size == floor(var.memory_size)
    error_message = "memory_size debe ser un entero entre 128 y 10240 MiB."
  }
}

variable "timeout" {
  description = "Tiempo máximo de ejecución de la función en segundos."
  type        = number
  default     = 30
  nullable    = false

  validation {
    condition     = var.timeout >= 1 && var.timeout <= 900 && var.timeout == floor(var.timeout)
    error_message = "timeout debe ser un entero entre 1 y 900 segundos."
  }
}

variable "architectures" {
  description = "Arquitectura de CPU de la imagen Lambda."
  type        = list(string)
  default     = ["x86_64"]
  nullable    = false

  validation {
    condition     = length(var.architectures) == 1 && contains(["x86_64", "arm64"], var.architectures[0])
    error_message = "architectures debe contener exactamente x86_64 o arm64."
  }
}

variable "environment_variables" {
  description = "Variables adicionales de ejecución que no sustituyen el contrato de ambiente, puerto y tabla."
  type        = map(string)
  default     = {}
  nullable    = false
}

variable "tags" {
  description = "Etiquetas comunes de servicio, ambiente y propósito aplicadas a la función."
  type        = map(string)
  default     = {}
  nullable    = false
}

variable "authorization_type" {
  description = "Autorización de la Function URL; NONE solo se admite en el ambiente e2e efímero."
  type        = string
  default     = "NONE"
  nullable    = false

  validation {
    condition     = contains(["NONE", "AWS_IAM"], var.authorization_type)
    error_message = "authorization_type debe ser NONE o AWS_IAM."
  }
}