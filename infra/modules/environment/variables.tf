# Entradas del contrato compartido por todos los modulos.
# Las validaciones fallan durante el plan, antes de que un nombre, ambiente,
# puerto o tamano de matriz invalido llegue a los recursos AWS.

variable "service" {
  description = "Nombre logico del servicio; se usa como prefijo de los recursos del ambiente."
  type        = string
  default     = "orders"
  nullable    = false

  validation {
    condition = (
      var.service == lower(trimspace(var.service)) &&
      can(regex("^[a-z][a-z0-9-]{1,30}[a-z0-9]$", var.service)) &&
      !strcontains(var.service, "--")
    )
    error_message = "El servicio debe tener entre 3 y 32 caracteres, usar minusculas, numeros o guiones, comenzar con letra y no terminar con guion."
  }
}

variable "environment" {
  description = "Ambiente aislado del despliegue; e2e es el valor predeterminado del reto."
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
  description = "Region AWS donde se materializa el contrato de infraestructura."
  type        = string
  default     = "us-east-1"
  nullable    = false

  validation {
    condition = (
      var.region == lower(trimspace(var.region)) &&
      can(regex("^[a-z]{2}(-[a-z]+)+-[0-9]$", var.region))
    )
    error_message = "La region debe tener un formato AWS valido, por ejemplo us-east-1 o eu-west-1."
  }
}

variable "port" {
  description = "Puerto TCP que la aplicacion movil utilizara para consumir la API."
  type        = number
  default     = 3000
  nullable    = false

  validation {
    condition = (
      var.port == floor(var.port) &&
      var.port >= 1 &&
      var.port <= 65535
    )
    error_message = "El puerto debe ser un numero entero comprendido entre 1 y 65535."
  }
}

variable "e2e_matrix" {
  description = "Identificadores de los nodos de la matriz de pruebas de extremo a extremo."
  type        = list(number)
  default     = [1, 2, 3, 4, 5]
  nullable    = false

  validation {
    condition = (
      length(var.e2e_matrix) == 5 &&
      length(distinct(var.e2e_matrix)) == 5 &&
      alltrue([
        for node in var.e2e_matrix :
        node == floor(node) && node > 0
      ])
    )
    error_message = "La matriz e2e debe contener exactamente cinco nodos con identificadores enteros, positivos y sin duplicados."
  }
}

variable "tags" {
  description = "Etiquetas adicionales que el modulo raiz puede propagar al contrato del ambiente."
  type        = map(string)
  default     = {}
  nullable    = false
}

variable "resource_names" {
  description = "Nombres opcionales suministrados por el consumidor; el modulo conserva sus valores canonicos por defecto."
  type        = map(string)
  default     = {}
  nullable    = false
}