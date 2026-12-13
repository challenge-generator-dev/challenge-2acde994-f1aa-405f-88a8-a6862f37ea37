# Entradas del módulo de registro de contenedores.
# El módulo recibe los nombres lógicos del contrato compartido y los valida
# antes de que lleguen al repositorio ECR. Las opciones operativas tienen
# valores seguros por defecto y pueden endurecerse desde el ambiente raíz.

variable "service" {
  description = "Nombre lógico del servicio propietario del repositorio de imágenes."
  type        = string
  default     = "orders"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,30}[a-z0-9]$", var.service))
    error_message = "service debe usar minúsculas, números o guiones, comenzar con letra y terminar en un carácter alfanumérico."
  }
}

variable "service_name" {
  description = "Nombre lógico del servicio tal como lo publica el contrato compartido; se usa en etiquetas y en la trazabilidad del repositorio."
  type        = string
  default     = "orders"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,30}[a-z0-9]$", var.service_name))
    error_message = "service_name debe usar minúsculas, números o guiones, comenzar con letra y terminar en un carácter alfanumérico."
  }
}

variable "environment" {
  description = "Ambiente del despliegue; forma parte del espacio de nombres del repositorio."
  type        = string
  default     = "e2e"
  nullable    = false

  validation {
    condition = (
      length(var.environment) >= 2 &&
      length(var.environment) <= 32 &&
      can(regex("^[a-z0-9]+(?:-[a-z0-9]+)*$", var.environment))
    )
    error_message = "environment debe ser un identificador DNS corto en minúsculas, sin espacios ni caracteres especiales."
  }
}

variable "repository_name" {
  description = "Nombre del repositorio ECR privado donde se publican las imágenes de la API."
  type        = string
  default     = "orders-e2e-api"
  nullable    = false

  validation {
    condition = (
      length(var.repository_name) >= 2 &&
      length(var.repository_name) <= 256 &&
      can(regex("^[a-z0-9]+(?:[._-][a-z0-9]+)*(?:/[a-z0-9]+(?:[._-][a-z0-9]+)*)*$", var.repository_name))
    )
    error_message = "repository_name debe ser un nombre ECR válido, en minúsculas y sin espacios, por ejemplo orders-e2e-api u orders/api."
  }
}

variable "api_repository_name" {
  description = "Nombre del repositorio ECR de la API tal como lo publica la composición raíz; debe coincidir con el nombre físico del repositorio."
  type        = string
  default     = "orders-e2e-api"
  nullable    = false

  validation {
    condition = (
      length(var.api_repository_name) >= 2 &&
      length(var.api_repository_name) <= 256 &&
      can(regex("^[a-z0-9]+(?:[._-][a-z0-9]+)*(?:/[a-z0-9]+(?:[._-][a-z0-9]+)*)*$", var.api_repository_name))
    )
    error_message = "api_repository_name debe ser un nombre ECR válido, en minúsculas y sin espacios."
  }
}

variable "name_prefix" {
  description = "Prefijo servicio-ambiente opcional suministrado por el contrato compartido."
  type        = string
  default     = null
  nullable    = true
}

variable "tags" {
  description = "Etiquetas comunes que se propagan al repositorio y permiten trazabilidad por servicio y ambiente."
  type        = map(string)
  default     = {}
  nullable    = false
}

variable "force_delete" {
  description = "Permite eliminar el repositorio aunque contenga imágenes; debe permanecer deshabilitado en producción."
  type        = bool
  default     = false
  nullable    = false

  validation {
    condition = (
      !var.force_delete ||
      !contains(["prod", "production"], lower(trimspace(var.environment)))
    )
    error_message = "force_delete no puede habilitarse cuando environment corresponde a producción."
  }
}

variable "image_tag_mutability" {
  description = "Política de mutabilidad de etiquetas; IMMUTABLE preserva la trazabilidad de los artefactos desplegados."
  type        = string
  default     = "IMMUTABLE"
  nullable    = false

  validation {
    condition     = contains(["IMMUTABLE", "MUTABLE"], var.image_tag_mutability)
    error_message = "image_tag_mutability solo admite IMMUTABLE o MUTABLE."
  }
}

variable "scan_on_push" {
  description = "Indica si ECR debe analizar vulnerabilidades cada vez que se publica una imagen."
  type        = bool
  default     = true
  nullable    = false
}

variable "encryption_type" {
  description = "Tipo de cifrado del repositorio: AES256 administrado por ECR o KMS con una clave administrada por el cliente."
  type        = string
  default     = "AES256"
  nullable    = false

  validation {
    condition     = contains(["AES256", "KMS"], var.encryption_type)
    error_message = "encryption_type debe ser AES256 o KMS."
  }
}

variable "kms_key_arn" {
  description = "ARN opcional de la clave KMS cuando encryption_type es KMS."
  type        = string
  default     = null
  nullable    = true
}