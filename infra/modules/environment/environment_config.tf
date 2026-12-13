# Contrato compartido del entorno.
# Se materializa una sola vez en el estado para que los modulos de persistencia,
# registro y API consuman la misma combinacion de servicio, ambiente y puerto.

locals {
  environment_config_allowed_environments = toset([
    "dev",
    "e2e",
    "staging",
    "prod",
    "production"
  ])
}

resource "terraform_data" "environment_config" {
  # TODO(reto): implementa este bloque
}