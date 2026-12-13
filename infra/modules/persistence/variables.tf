# Entradas del modulo de persistencia.
# El nombre fisico lo produce el contrato del ambiente para conservar el
# espacio de nombres servicio-ambiente; aqui se valida antes de planificar la
# tabla y se aceptan alias para facilitar la composicion entre modulos.

variable "service" {
  description = "Servicio propietario de la tabla de pedidos."
  type        = string
  default     = "orders"
  nullable    = false

  validation {
    condition = (
      var.service == lower(trimspace(var.service)) &&
      can(regex("^[a-z][a-z0-9-]{1,30}[a-z0-9]$", var.service)) &&
      !strcontains(var.service, "--")
    )
    error_message = "El servicio debe usar entre 3 y 32 caracteres en minusculas, con numeros o guiones, sin comenzar ni terminar con guion."
  }
}

variable "environment" {
  description = "Ambiente al que pertenece la tabla; determina las protecciones de produccion."
  type        = string
  default     = "e2e"
  nullable    = false

  validation {
    condition = contains(
      ["dev", "development", "test", "qa", "e2e", "staging", "prod", "production"],
      var.environment
    )
    error_message = "El ambiente debe ser uno de: dev, development, test, qa, e2e, staging, prod o production."
  }
}

variable "region" {
  description = "Region de referencia para los consumidores de la tabla."
  type        = string
  default     = "us-east-1"
  nullable    = false

  validation {
    condition = (
      var.region == lower(trimspace(var.region)) &&
      can(regex("^[a-z]{2}(-[a-z]+)+-[0-9]$", var.region))
    )
    error_message = "La region debe tener un formato AWS valido, por ejemplo us-east-1."
  }
}

variable "table_name" {
  description = "Nombre fisico completo de la tabla DynamoDB de pedidos, incluido el prefijo servicio-ambiente."
  type        = string
  default     = "orders-e2e-orders"
  nullable    = false

  validation {
    condition = (
      var.table_name == trimspace(var.table_name) &&
      length(var.table_name) >= 3 &&
      length(var.table_name) <= 255 &&
      can(regex("^[a-z0-9][a-z0-9_.-]*[a-z0-9]$", var.table_name)) &&
      !strcontains(var.table_name, "..")
    )
    error_message = "La tabla debe tener entre 3 y 255 caracteres, comenzar y terminar con un alfanumerico y usar solo minusculas, numeros, puntos, guiones o guiones bajos."
  }
}

variable "orders_table_name" {
  description = "Alias semantico del nombre de la tabla para consumidores que lo reciben desde el contrato del ambiente."
  type        = string
  default     = "orders-e2e-orders"
  nullable    = false

  validation {
    condition = (
      var.orders_table_name == trimspace(var.orders_table_name) &&
      length(var.orders_table_name) >= 3 &&
      length(var.orders_table_name) <= 255 &&
      can(regex("^[a-z0-9][a-z0-9_.-]*[a-z0-9]$", var.orders_table_name))
    )
    error_message = "El alias de la tabla de pedidos debe ser un nombre DynamoDB valido y no puede estar vacio."
  }
}

variable "service_name" {
  description = "Nombre lógico del servicio tal como lo publica el contrato del ambiente; se usa para componer etiquetas y nombres de recursos."
  type        = string
  default     = "orders"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,30}[a-z0-9]$", var.service_name))
    error_message = "service_name debe usar minúsculas, números o guiones, sin comenzar ni terminar con guion."
  }
}

variable "tags" {
  description = "Etiquetas comunes aplicadas a la tabla y heredadas del contrato del ambiente."
  type        = map(string)
  default     = {}
  nullable    = false
}