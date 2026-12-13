# La API se despliega como una imagen inmutable previamente publicada en el
# repositorio confiable. Las precondiciones impiden combinar artefactos ajenos
# al servicio con una configuracion incompleta de ejecucion.

locals {
  api_lambda_image_uri = trimspace(var.api_image_uri)
  api_lambda_trusted_repository = trimsuffix(
    trimspace(var.trusted_image_repository_url),
    "/"
  )
  api_lambda_orders_table_name = trimspace(var.orders_table_name)

  api_lambda_image_is_trusted = (
    local.api_lambda_image_uri != "" &&
    local.api_lambda_trusted_repository != "" &&
    (
      startswith(
        local.api_lambda_image_uri,
        "${local.api_lambda_trusted_repository}:"
      ) ||
      startswith(
        local.api_lambda_image_uri,
        "${local.api_lambda_trusted_repository}@sha256:"
      )
    )
  )
}

resource "aws_lambda_function" "api" {
  # TODO(reto): implementa este bloque
}