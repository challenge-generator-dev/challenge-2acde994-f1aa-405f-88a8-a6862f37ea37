# Repositorio privado de las imagenes de la API.
# Las etiquetas inmutables hacen que una version publicada no pueda ser
# reemplazada accidentalmente; el escaneo al publicar detecta vulnerabilidades
# antes de que la imagen llegue al entorno de ejecucion.

locals {
  registry_is_production = contains(
    ["prod", "production"],
    lower(trimspace(var.environment))
  )

  registry_environment_prefix = (
    "${trimspace(var.service_name)}-${lower(trimspace(var.environment))}"
  )

  registry_requested_name = trimspace(var.api_repository_name)

  # Acepta tanto el nombre completo orders-dev-api como el sufijo api y
  # materializa siempre el espacio de nombres servicio-ambiente.
  registry_repository_name = (
    local.registry_requested_name == ""
    ? "${local.registry_environment_prefix}-api"
    : startswith(
      local.registry_requested_name,
      "${local.registry_environment_prefix}-"
    )
    ? local.registry_requested_name
    : "${local.registry_environment_prefix}-${local.registry_requested_name}"
  )
}

resource "aws_ecr_repository" "api" {
  # TODO(reto): implementa este bloque
}