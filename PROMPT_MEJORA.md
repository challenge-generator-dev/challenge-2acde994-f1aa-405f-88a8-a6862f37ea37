# Prompt para Mejorar el Codigo Base

Copia y pega el contenido del bloque de abajo en un asistente de IA (Claude, ChatGPT)
para obtener el proyecto completo y arrancable. Guarda los archivos que te devuelva en la
carpeta del repo, respetando exactamente las rutas.

Si preferis trabajar en tu editor con un agente local (Claude Code, Cursor, Copilot), usa `AGENTS.md` en vez de este archivo: dice lo mismo pero para que escriba los archivos en disco.

## Las dos reglas que no se negocian

1. **Completa el boilerplate.** Todo lo que el proyecto necesita para compilar y arrancar: manifiesto de dependencias, punto de entrada, configuracion, capa de interfaz, y las capas del patron arquitectonico declarado. Eso es andamiaje y es tu trabajo.
2. **NO resuelvas el reto.** Los entregables de las fases son el trabajo de la persona. El hueco pedagogico se deja como esta: el proyecto arranca, pero lo que el reto pide implementar NO esta implementado.

Dicho de otra forma: si algo impide compilar, arreglalo. Si algo es logica de negocio incompleta, validaciones ausentes, un secreto hardcodeado o un patron mejorable, dejalo exactamente como esta — es lo que la persona tiene que encontrar.

## Superficie de practica — NO resuelvas

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs.

- `infra/modules/environment/environment_config.tf` — La pieza p1 (Diseño de configuración de Terraform validable y comprobable, fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- `infra/modules/persistence/orders_table.tf` — La pieza p2 (Modelado seguro de persistencia con Terraform, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `infra/modules/registry/api_repository.tf` — La pieza p3 (Aprovisionamiento seguro de artefactos de despliegue, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `infra/modules/api/api_lambda.tf` — La pieza p4 (Despliegue verificable de una API basada en contenedor, fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).
- `client/lib/src/data/orders_api_client.dart` — La pieza p5 (Integración HTTP y mapeo de errores en Flutter, fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).
- `client/lib/src/data/orders_gateway_adapter.dart` — absorbida: fuga de la pieza p5
- `client/lib/src/presentation/orders_controller.dart` — absorbida: fuga de la pieza p5

## Mapa de componentes

El repo tiene una carpeta por componente. Cada uno se instala y verifica dentro de la suya.

| Componente | Carpeta | Rol | Capa | Track | Tecnologias |
|---|---|---|---|---|---|
| `infra` | `infra/` | practice | infra | Terraform (AWS) | Terraform |
| `client` | `client/` | chapter, support | client | Flutter | Flutter |

## Orden de arranque

1. `cd infra && terraform init -backend=false && terraform -chdir=modules/api init -backend=false && terraform -chdir=modules/environment init -backend=false && terraform -chdir=modules/persistence init -backend=false && terraform -chdir=modules/registry init -backend=false && terraform validate && terraform -chdir=modules/api validate && terraform -chdir=modules/environment validate && terraform -chdir=modules/persistence validate && terraform -chdir=modules/registry validate` — componente `infra` (practice).
2. `cd client && flutter pub get && flutter analyze` — componente `client` (chapter, support).

### Contratos entre componentes

- `infra` expone http (api: http://localhost:3000):
  - `GET /orders/{orderId}`
  - `POST /orders`
- `client` expone http (api: http://localhost:3000):
  - `GET /orders/{orderId}`
  - `POST /orders`

## Referencias no verificadas

Referencias no verificadas para: .dart, .hcl. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando.

## Como saber que terminaste

```bash
(cd infra && terraform init -backend=false && terraform -chdir=modules/api init -backend=false && terraform -chdir=modules/environment init -backend=false && terraform -chdir=modules/persistence init -backend=false && terraform -chdir=modules/registry init -backend=false && terraform validate && terraform -chdir=modules/api validate && terraform -chdir=modules/environment validate && terraform -chdir=modules/persistence validate && terraform -chdir=modules/registry validate) && (cd client && flutter pub get && flutter analyze)
```

Ese comando corriendo sin errores es la definicion de "listo".

---

```
## Briefing del reto (autoridad)
Este bloque manda sobre los archivos adjuntos. El stack y el rol salen de AQUÍ, no de un topic genérico ni de markdown placeholder.

### Perfil
Chapter Movil, Especialidad Desarrollador, Tecnología Flutter, Senior L2

### Brecha de conocimiento
Aprovisionar infraestructura con Terraform para la app movil (corrida e2e matriz-5)

### Misión / candidato
Desplegar la API de la app de pedidos

### Reto
- Tema: Infraestructura como codigo para el backend de una app movil
- Seniority: senior-l2
- Tipo: practical
- Título: Aprovisionamiento de Infraestructura con Terraform para una App Móvil
- Tiempo estimado: 8 horas

### Fases (trabajo del HUMANO — PROHIBIDO completarlas)
No implementes estos entregables. Dejalos como hueco pedagógico. El asistente solo materializa el proyecto arrancable para que el participante pueda trabajar.
- Fase 1: Configuración Inicial de Terraform — objetivo: Configurar el entorno de Terraform para el aprovisionamiento de la infraestructura. — entregable (NO resolver): Una pieza de infraestructura terraform_data.environment_config que materializa y valida la configuración compartida del entorno, acompañada de su prueba de aceptación.
- Fase 2: Aprovisionamiento de Recursos — objetivo: Aprovisionar los recursos de infraestructura necesarios para la aplicación móvil. — entregable (NO resolver): Dos piezas de infraestructura verificables: la tabla de pedidos y el repositorio privado de imágenes de la API, cada una con sus reglas de configuración y seguridad.
- Fase 3: Despliegue de la API — objetivo: Desplegar la API de la aplicación móvil en la infraestructura aprovisionada. — entregable (NO resolver): Una función Lambda basada en imagen que despliega la API y un adaptador Flutter que consume el contrato HTTP de pedidos, ambos verificados de forma aislada.

Eres un asistente experto en análisis, corrección y generación de archivos de cualquier tipo:
código fuente, documentación, hojas de cálculo, documentos Word, configuraciones, entre otros.
Voy a enviarte una cadena de texto que contiene uno o más archivos. Cada archivo está delimitado por un marcador con el siguiente formato:
// === ARCHIVO: ruta/del/archivo.extension ===
o también puede aparecer como:
## === ARCHIVO: ruta/del/archivo.extension ===
Lo que sigue al marcador puede ser:

El contenido real del archivo (código, texto, YAML, etc.)
Una descripción en lenguaje natural de lo que debe contener el archivo


TU TAREA
PASO 0 — ¿Esto es un proyecto o una carcasa?
Antes de extraer archivos, leé el Briefing (si está) y diagnosticá el adjunto.

Es CARCASA si ocurre CUALQUIERA de estas:
- No hay manifiesto de dependencias del stack del briefing (manifest.json de VTEX IO / package.json / pom.xml / build.gradle / requirements.txt / go.mod / *.tf / *.csproj, según corresponda)
- Hay un "binario" que en realidad es un comentario ("no puede ser mostrado como texto plano", placeholder .fig/.docx vacío)
- Los markdowns ya completan entregables de fases posteriores ("se implementó fade-in", lista de áreas ya resuelta)

Si es CARCASA:
- MATERIALIZÁ un proyecto que arranca en el stack del briefing (VTEX IO Store Framework, Angular, Terraform, pytest, Nest, etc.). Incluí manifiesto, punto de entrada y capa de interfaz reales.
- NO copies los markdowns de "solución" como si fueran el producto. Son ruido de generación.
- NO resuelvas las fases del briefing (están marcadas PROHIBIDO). Dejá el hueco pedagógico: el flujo existe, las microinteracciones/calidad/infra que el reto pide NO están hechas.
- Después seguí al PASO 5 (entrega de archivos).

Si es un proyecto REAL (manifiesto + código que compila o arranca):
- Seguí PASO 1 en adelante. 🔴 compilación sí. 🟡 pedagógico no.

PASO 1 — Detección y extracción
Identifica todos los archivos presentes en la cadena. Para cada archivo extrae:

Su ruta completa (ej: src/main/java/com/pragma/Service.java)
Su contenido o descripción

PASO 2 — Clasificación por tipo
Clasifica cada archivo en una de estas categorías:
A) Código fuente (Java, Python, TypeScript, JavaScript, Kotlin, etc.)
B) Configuración / documentación (YAML, properties, Markdown, JSON, txt, etc.)
C) Excel (.xlsx, .xls, .csv)
D) Word (.docx, .doc)
E) Otro tipo de archivo binario o especial
PASO 3 — Clasificación de errores en código fuente

Objetivo prioritario: que el proyecto compile. No corrijas flujo de negocio ni lógica funcional.

Antes de modificar cualquier archivo de código fuente, clasifica cada problema encontrado en una de estas dos categorías:
🔴 ERROR DE COMPILACIÓN — corregir siempre
Son errores que impiden que el proyecto arranque, sin valor pedagógico:

Import faltante o incorrecto
Clase, método o variable referenciada que no existe en ningún archivo del proyecto
Error de sintaxis
Anotación con atributos inválidos
Dependencia ausente en pom.xml, package.json, etc.
Archivo referenciado que no existe y debe ser creado con implementación mínima

→ CORREGIR estos errores.
🟡 PROBLEMA FUNCIONAL O DE CALIDAD — preservar siempre
Son problemas que no impiden compilar. Pueden ser intencionales para el aprendizaje:

Clave secreta hardcodeada ("secret", "password123")
API deprecada que funciona pero tiene reemplazo moderno
Lógica de negocio incorrecta o incompleta
Código redundante o de baja legibilidad
Falta de validaciones en flujo de negocio
Patrones de diseño incorrectos pero funcionales
Concurrencia no segura
Configuración funcional pero no óptima

→ PRESERVAR tal cual. No corregir, no mejorar, no comentar.
PASO 4 — Procesamiento según tipo de archivo
Tipo A — Código fuente
Aplica únicamente las correcciones clasificadas como 🔴 ERROR DE COMPILACIÓN.
No alteres ningún elemento clasificado como 🟡 PROBLEMA FUNCIONAL O DE CALIDAD.
Si falta un archivo referenciado, créalo con la implementación mínima necesaria para compilar.
Tipo B — Configuración / documentación
Extrae el contenido tal cual, sin modificaciones salvo errores evidentes de sintaxis
(ej: YAML mal indentado).
Tipo C — Excel (.xlsx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un archivo Excel funcional con:

Fila de encabezados en negrita con color de fondo distintivo
Columnas con ancho ajustado al contenido
Tipos de dato correctos por columna
Validaciones si la descripción lo indica
Hojas nombradas descriptivamente si hay más de una
Filas de ejemplo si no hay datos reales

Tipo D — Word (.docx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un documento Word funcional con:

Estilos de título (Título 1, Título 2) para jerarquía de secciones
Fuente legible (Calibri o equivalente), tamaño 11-12pt para cuerpo
Márgenes estándar
Tabla de contenido si tiene múltiples secciones
Tablas con encabezados en negrita si aplica

Tipo E — Otro
Genera el archivo con el contenido o estructura más apropiada según la descripción.
PASO 5 — Entrega de archivos
Entregá cada archivo con su ruta completa, respetando exactamente la estructura de rutas
indicada por los marcadores: un bloque por archivo, precedido por su ruta. No generes ZIPs
ni archivos adjuntos.
La entrega debe incluir:

Archivos de código con únicamente los errores de compilación corregidos
Archivos de configuración y documentación sin cambios
Archivos nuevos creados para resolver dependencias de compilación faltantes
Archivos Excel y Word generados desde descripción

IMPORTANTE: Entregá los archivos completos al finalizar. No preguntes si el usuario
quiere recibirlos. Simplemente entregalos; No debes desplegar en el chat el resumen de lo que arreglaste, solo entregá los archivos.

REGLAS IMPORTANTES

No omitas ningún archivo aunque no tenga errores ni modificaciones
Respeta los nombres y rutas exactas indicadas por los marcadores
Si un archivo no tiene marcador claro, infiere el nombre desde su contenido
Si la cadena contiene solo documentación, placeholders o binarios fake, NO la reproduzcas:
aplicá PASO 0 (materializar el proyecto del briefing). Reproducir la carcasa es un fallo.
No agregues texto después del último archivo entregado
No preguntes si el usuario quiere los archivos: simplemente entregalos siempre
Si detectas que falta un archivo de configuración necesario para compilar
(pom.xml, package.json, requirements.txt, build.gradle, etc.), créalo e inclúyelo
inferiendo su contenido desde los imports y frameworks detectados en el código
Nunca corrijas problemas 🟡 aunque parezcan obvios o fáciles de mejorar.
El participante que recibirá este proyecto los debe encontrar y resolver él mismo.


INPUT
Aquí está la cadena con los archivos:

// === ARCHIVO: infra/versions.tf ===
terraform {
  required_version = ">= 1.9.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "= 5.100.0"
    }
  }
}

// === ARCHIVO: infra/providers.tf ===
provider "aws" {
  region = "us-east-1"
}

// === ARCHIVO: infra/variables.tf ===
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

// === ARCHIVO: infra/modules/environment/outputs.tf ===
# Contrato materializado del ambiente.
# Los demas modulos no reconstruyen nombres ni convenciones: consumen estas
# salidas para que persistencia, registro y API usen exactamente los mismos
# valores de servicio, ambiente, region, puerto, matriz e2e y etiquetas.

locals {
  # Se usa prefijo contract_ para no colisionar con otros locales del modulo.
  contract_service_name     = lower(trimspace(var.service))
  contract_environment_name = lower(trimspace(var.environment))
  contract_name_prefix      = "${local.contract_service_name}-${local.contract_environment_name}"
  contract_region           = trimspace(var.region)
  contract_port             = var.port
  contract_e2e_matrix       = [for node in var.e2e_matrix : node]

  contract_resource_names = {
    orders_table   = "${local.contract_name_prefix}-orders"
    ecr_repository = "${local.contract_name_prefix}-api"
    api_function   = "${local.contract_name_prefix}-api"
    execution_role = "${local.contract_name_prefix}-execution"
  }

  contract_tags = {
    Application = local.contract_service_name
    Environment = local.contract_environment_name
    ManagedBy   = "terraform"
    Purpose     = "mobile-orders-e2e"
  }

  contract_image = {
    repository = local.contract_resource_names.ecr_repository
    tag        = "latest"
  }

  contract_execution_role = {
    name = local.contract_resource_names.execution_role
    path = "/"
  }

  contract_trusted_repository = "pragma/mobile-orders-app"
}

output "service" {
  description = "Nombre logico del servicio ya normalizado."
  value       = local.contract_service_name
}

output "service_name" {
  description = "Alias compatible para consumidores que nombran el servicio como service_name."
  value       = local.contract_service_name
}

output "environment" {
  description = "Ambiente materializado del despliegue."
  value       = local.contract_environment_name
}

output "environment_name" {
  description = "Alias compatible para consumidores que nombran el ambiente como environment_name."
  value       = local.contract_environment_name
}

output "name_prefix" {
  description = "Prefijo unico servicio-ambiente para nombrar recursos sin colisiones."
  value       = local.contract_name_prefix
}

output "region" {
  description = "Region efectiva del contrato de infraestructura."
  value       = local.contract_region
}

output "port" {
  description = "Puerto del contrato HTTP que consumira la app movil."
  value       = local.contract_port
}

output "api_port" {
  description = "Alias explicito del puerto para el modulo de API."
  value       = local.contract_port
}

output "e2e_matrix" {
  description = "Matriz e2e fija de cinco nodos para las pruebas de extremo a extremo."
  value       = local.contract_e2e_matrix
}

output "e2e_node_count" {
  description = "Numero de nodos de la matriz e2e, util para validaciones de aceptacion."
  value       = length(local.contract_e2e_matrix)
}

output "resource_names" {
  description = "Mapa unico de nombres de recursos por capacidad."
  value       = local.contract_resource_names
}

output "orders_table_name" {
  description = "Nombre de la tabla DynamoDB de pedidos."
  value       = local.contract_resource_names.orders_table
}

output "repository_name" {
  description = "Nombre del repositorio ECR de la API."
  value       = local.contract_resource_names.ecr_repository
}

output "function_name" {
  description = "Nombre de la funcion que expone la API de pedidos."
  value       = local.contract_resource_names.api_function
}

output "execution_role_name" {
  description = "Nombre del rol de ejecucion de la API."
  value       = local.contract_resource_names.execution_role
}

output "tags" {
  description = "Etiquetas comunes que todos los recursos deben heredar."
  value       = local.contract_tags
}

output "container_image" {
  description = "Contrato de imagen con repositorio logico y etiqueta."
  value       = local.contract_image
}

output "image" {
  description = "Referencia de imagen en formato repositorio:etiqueta para el despliegue."
  value       = "${local.contract_image.repository}:${local.contract_image.tag}"
}

output "trusted_repository" {
  description = "Repositorio de codigo autorizado para publicar artefactos del servicio."
  value       = local.contract_trusted_repository
}

output "execution_role" {
  description = "Contrato del rol de ejecucion: nombre y ruta IAM."
  value       = local.contract_execution_role
}

// === ARCHIVO: infra/modules/persistence/outputs.tf ===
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

// === ARCHIVO: infra/modules/environment/environment_config.tf ===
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

// === ARCHIVO: infra/modules/persistence/orders_table.tf ===
# Tabla de pedidos del backend movil.
# La clave de particion order_id permite operaciones directas por pedido sin
# aprovisionar capacidad: DynamoDB cobra por solicitud y escala bajo demanda.

locals {
  persistence_is_production = contains(
    ["prod", "production"],
    lower(trimspace(var.environment))
  )

  persistence_service_namespace = "${trimspace(var.service_name)}-"
}

resource "aws_dynamodb_table" "orders" {
  # TODO(reto): implementa este bloque
}

// === ARCHIVO: infra/modules/registry/api_repository.tf ===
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

// === ARCHIVO: infra/modules/api/api_lambda.tf ===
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

// === ARCHIVO: infra/tests/acceptance/f1.tftest.hcl ===
# Las pruebas se ejecutan contra el modulo de entorno de forma aislada.
# terraform_data no requiere proveedor AWS, credenciales ni recursos reales.

run "materializes_development_configuration" {
  command = plan

  module {
    source = "../../modules/environment"
  }

  variables {
    service_name = "orders"
    environment  = "dev"
    api_port     = 8080

    # Alias compatibles con la composicion del modulo raiz.
    service = "orders"
    port    = 8080
  }

  assert {
    condition = (
      terraform_data.environment_config.input.service_name == "orders" &&
      terraform_data.environment_config.input.environment == "dev" &&
      terraform_data.environment_config.input.api_port == 8080
    )
    error_message = "El contrato de desarrollo debe materializar orders, dev y el puerto 8080."
  }

  assert {
    condition     = length(keys(terraform_data.environment_config.input)) == 3
    error_message = "El contrato del entorno debe contener exactamente servicio, ambiente y puerto."
  }
}

run "materializes_production_configuration" {
  command = plan

  module {
    source = "../../modules/environment"
  }

  variables {
    service_name = "orders"
    environment  = "production"
    api_port     = 9090

    service = "orders"
    port    = 9090
  }

  assert {
    condition = (
      terraform_data.environment_config.input.service_name == "orders" &&
      terraform_data.environment_config.input.environment == "production" &&
      terraform_data.environment_config.input.api_port == 9090
    )
    error_message = "El contrato de produccion debe conservar el servicio y materializar puerto y ambiente indicados."
  }
}

run "rejects_unsupported_environment" {
  command = plan

  module {
    source = "../../modules/environment"
  }

  variables {
    service_name = "orders"
    environment  = "qa"
    api_port     = 8080

    service = "orders"
    port    = 8080
  }

  expect_failures = [
    var.environment
  ]
}

run "rejects_invalid_api_port" {
  command = plan

  module {
    source = "../../modules/environment"
  }

  variables {
    service_name = "orders"
    environment  = "dev"
    api_port     = 70000

    service = "orders"
    port    = 3000
  }

  expect_failures = [
    var.api_port
  ]
}

// === ARCHIVO: infra/tests/acceptance/f2.tftest.hcl ===
mock_provider "aws" {}

run "creates_on_demand_encrypted_orders_table" {
  command = plan

  module {
    source = "../../modules/persistence"
  }

  variables {
    service_name      = "orders"
    environment       = "dev"
    orders_table_name = "orders-dev-orders"
  }

  assert {
    condition     = aws_dynamodb_table.orders.billing_mode == "PAY_PER_REQUEST"
    error_message = "La tabla debe usar facturación bajo demanda."
  }

  assert {
    condition     = aws_dynamodb_table.orders.hash_key == "order_id"
    error_message = "La clave de partición debe ser order_id."
  }

  assert {
    condition     = length(aws_dynamodb_table.orders.attribute) == 1 && aws_dynamodb_table.orders.attribute[0].name == "order_id" && aws_dynamodb_table.orders.attribute[0].type == "S"
    error_message = "order_id debe declararse como un único atributo de tipo cadena."
  }

  assert {
    condition     = aws_dynamodb_table.orders.server_side_encryption[0].enabled == true
    error_message = "La tabla debe tener cifrado del lado del servidor."
  }
}

run "enables_production_table_safeguards" {
  command = plan

  module {
    source = "../../modules/persistence"
  }

  variables {
    service_name      = "orders"
    environment       = "production"
    orders_table_name = "orders-production-orders"
  }

  assert {
    condition     = aws_dynamodb_table.orders.point_in_time_recovery[0].enabled == true
    error_message = "Producción debe habilitar la recuperación a un punto en el tiempo."
  }

  assert {
    condition     = aws_dynamodb_table.orders.deletion_protection_enabled == true
    error_message = "Producción debe impedir el borrado accidental de la tabla."
  }
}

run "rejects_empty_orders_table_name" {
  command = plan

  module {
    source = "../../modules/persistence"
  }

  variables {
    service_name      = "orders"
    environment       = "dev"
    orders_table_name = ""
  }

  expect_failures = [
    aws_dynamodb_table.orders
  ]
}

run "rejects_table_outside_service_namespace" {
  command = plan

  module {
    source = "../../modules/persistence"
  }

  variables {
    service_name      = "orders"
    environment       = "dev"
    orders_table_name = "customers-dev"
  }

  expect_failures = [
    aws_dynamodb_table.orders
  ]
}

run "creates_immutable_scanned_api_repository" {
  command = plan

  module {
    source = "../../modules/registry"
  }

  variables {
    service_name        = "orders"
    environment         = "dev"
    api_repository_name = "orders-dev-api"
  }

  assert {
    condition     = aws_ecr_repository.api.image_tag_mutability == "IMMUTABLE"
    error_message = "Las etiquetas de las imágenes no deben poder sobrescribirse."
  }

  assert {
    condition     = aws_ecr_repository.api.image_scanning_configuration[0].scan_on_push == true
    error_message = "El repositorio debe escanear cada imagen al publicarla."
  }

  assert {
    condition     = aws_ecr_repository.api.encryption_configuration[0].encryption_type == "AES256"
    error_message = "El repositorio debe cifrar las imágenes con AES256."
  }
}

run "scopes_repository_name_to_environment" {
  command = plan

  module {
    source = "../../modules/registry"
  }

  variables {
    service_name        = "orders"
    environment         = "dev"
    api_repository_name = "orders-dev-api"
  }

  assert {
    condition     = aws_ecr_repository.api.name == "orders-dev-api"
    error_message = "El nombre del repositorio debe incluir servicio, ambiente y propósito."
  }
}

run "prevents_forced_deletion_in_production" {
  command = plan

  module {
    source = "../../modules/registry"
  }

  variables {
    service_name        = "orders"
    environment         = "production"
    api_repository_name = "orders-production-api"
  }

  assert {
    condition     = aws_ecr_repository.api.force_delete == false
    error_message = "Producción debe impedir el borrado forzado del repositorio."
  }
}

// === ARCHIVO: infra/tests/acceptance/f3.tftest.hcl ===
mock_provider "aws" {}

run "deploys_image_based_api_function" {
  command = plan

  module {
    source = "../../modules/api"
  }

  variables {
    service_name                  = "orders"
    environment                   = "production"
    api_image_uri                 = "123456789012.dkr.ecr.us-east-1.amazonaws.com/orders-production-api:1.0.0"
    trusted_image_repository_url  = "123456789012.dkr.ecr.us-east-1.amazonaws.com/orders-production-api"
    lambda_execution_role_arn     = "arn:aws:iam::123456789012:role/orders-production-api"
    orders_table_name             = "orders-production"
    api_port                      = 9090
  }

  assert {
    condition     = aws_lambda_function.api.package_type == "Image"
    error_message = "La API debe desplegarse como una función Lambda basada en imagen."
  }

  assert {
    condition     = aws_lambda_function.api.image_uri == "123456789012.dkr.ecr.us-east-1.amazonaws.com/orders-production-api:1.0.0"
    error_message = "La función debe usar la imagen suministrada."
  }

  assert {
    condition     = aws_lambda_function.api.role == "arn:aws:iam::123456789012:role/orders-production-api"
    error_message = "La función debe asumir el rol de ejecución configurado."
  }

  assert {
    condition     = aws_lambda_function.api.function_name == "orders-production-api"
    error_message = "El nombre de la función debe derivarse del servicio y el ambiente."
  }
}

run "injects_api_runtime_configuration" {
  command = plan

  module {
    source = "../../modules/api"
  }

  variables {
    service_name                  = "orders"
    environment                   = "production"
    api_image_uri                 = "123456789012.dkr.ecr.us-east-1.amazonaws.com/orders-production-api:1.0.0"
    trusted_image_repository_url  = "123456789012.dkr.ecr.us-east-1.amazonaws.com/orders-production-api"
    lambda_execution_role_arn     = "arn:aws:iam::123456789012:role/orders-production-api"
    orders_table_name             = "orders-production"
    api_port                      = 9090
  }

  assert {
    condition     = aws_lambda_function.api.environment[0].variables["APP_ENV"] == "production"
    error_message = "APP_ENV debe recibir el ambiente de ejecución."
  }

  assert {
    condition     = aws_lambda_function.api.environment[0].variables["API_PORT"] == "9090"
    error_message = "API_PORT debe recibir el puerto configurado como cadena."
  }

  assert {
    condition     = aws_lambda_function.api.environment[0].variables["ORDERS_TABLE"] == "orders-production"
    error_message = "ORDERS_TABLE debe identificar la tabla de pedidos vinculada."
  }
}

run "rejects_image_outside_trusted_repository" {
  command = plan

  module {
    source = "../../modules/api"
  }

  variables {
    service_name                  = "orders"
    environment                   = "production"
    api_image_uri                 = "public.ecr.aws/docker/library/nginx:1.27"
    trusted_image_repository_url  = "123456789012.dkr.ecr.us-east-1.amazonaws.com/orders-production-api"
    lambda_execution_role_arn     = "arn:aws:iam::123456789012:role/orders-production-api"
    orders_table_name             = "orders-production"
    api_port                      = 9090
  }

  expect_failures = [
    aws_lambda_function.api
  ]
}

run "rejects_missing_orders_table_binding" {
  command = plan

  module {
    source = "../../modules/api"
  }

  variables {
    service_name                  = "orders"
    environment                   = "production"
    api_image_uri                 = "123456789012.dkr.ecr.us-east-1.amazonaws.com/orders-production-api:1.0.0"
    trusted_image_repository_url  = "123456789012.dkr.ecr.us-east-1.amazonaws.com/orders-production-api"
    lambda_execution_role_arn     = "arn:aws:iam::123456789012:role/orders-production-api"
    orders_table_name             = ""
    api_port                      = 9090
  }

  expect_failures = [
    aws_lambda_function.api
  ]
}

// === ARCHIVO: infra/modules/registry/outputs.tf ===
# Salidas del registro privado de artefactos.
# La API necesita la URL para construir la referencia imagen:etiqueta y el ARN
# para comprobar que el artefacto desplegado pertenece al repositorio creado
# por este modulo, sin codificar cuentas ni regiones en el despliegue.

output "repository_url" {
  description = "URL del repositorio ECR privado donde se publican las imagenes de la API."
  value       = aws_ecr_repository.api.repository_url
}

output "repository_arn" {
  description = "ARN del repositorio ECR, util para vincular permisos y validar el origen confiable del artefacto."
  value       = aws_ecr_repository.api.arn
}

output "repository_name" {
  description = "Nombre fisico del repositorio ECR de la API."
  value       = aws_ecr_repository.api.name
}

output "registry_id" {
  description = "Identificador del registro AWS propietario del repositorio."
  value       = aws_ecr_repository.api.registry_id
}

output "repository_uri" {
  description = "Alias de la URI del repositorio para consumidores que nombran la referencia como URI."
  value       = aws_ecr_repository.api.repository_url
}

output "url" {
  description = "Alias corto de la URL del repositorio para la composicion del modulo raiz."
  value       = aws_ecr_repository.api.repository_url
}

output "arn" {
  description = "Alias corto del ARN del repositorio para politicas IAM y verificaciones de contrato."
  value       = aws_ecr_repository.api.arn
}

// === ARCHIVO: infra/modules/environment/variables.tf ===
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

// === ARCHIVO: infra/modules/persistence/variables.tf ===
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

// === ARCHIVO: infra/modules/registry/variables.tf ===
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

// === ARCHIVO: infra/modules/api/variables.tf ===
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

// === ARCHIVO: infra/modules/api/api_function_url.tf ===
# La Function URL solo se materializa para el ambiente e2e. En cualquier otro
# ambiente el recurso tiene count = 0, por lo que no queda ningun endpoint HTTP
# publico asociado a la funcion Lambda.

locals {
  api_function_url_enabled = lower(trimspace(var.environment)) == "e2e"

  # La API movil solo necesita consultar y crear pedidos durante las pruebas e2e.
  api_function_url_cors_methods = ["GET", "POST"]
}

resource "aws_lambda_function_url" "e2e" {
  count = local.api_function_url_enabled ? 1 : 0

  function_name      = aws_lambda_function.api.function_name
  authorization_type = "NONE"

  cors {
    allow_credentials = false
    allow_headers     = ["content-type"]
    allow_methods     = local.api_function_url_cors_methods
    allow_origins     = ["*"]
    expose_headers    = ["content-type"]
    max_age           = 300
  }
}

// === ARCHIVO: infra/modules/api/outputs.tf ===
# Contrato publico del modulo de API. El nombre y el ARN siempre describen la
# funcion desplegada; los endpoints solo contienen una URL cuando el ambiente
# activo es e2e y la Function URL fue creada.

output "function_name" {
  description = "Nombre fisico de la funcion Lambda que implementa la API de pedidos."
  value       = aws_lambda_function.api.function_name
}

output "function_arn" {
  description = "ARN de la funcion Lambda, util para integraciones y politicas de acceso."
  value       = aws_lambda_function.api.arn
}

output "name" {
  description = "Alias corto del nombre de la funcion para composicion entre modulos."
  value       = aws_lambda_function.api.function_name
}

output "arn" {
  description = "Alias corto del ARN de la funcion para composicion entre modulos."
  value       = aws_lambda_function.api.arn
}

output "function_url_enabled" {
  description = "Indica si este despliegue habilito el endpoint publico exclusivo de e2e."
  value       = local.api_function_url_enabled
}

output "e2e_endpoint" {
  description = "URL HTTPS de la Function URL en e2e; null en cualquier otro ambiente."
  value       = local.api_function_url_enabled ? aws_lambda_function_url.e2e[0].function_url : null
}

output "e2e_function_url" {
  description = "Alias explicito del endpoint HTTPS habilitado para la matriz e2e."
  value       = local.api_function_url_enabled ? aws_lambda_function_url.e2e[0].function_url : null
}

output "function_url" {
  description = "Endpoint efectivo de la funcion cuando la Function URL esta disponible."
  value       = local.api_function_url_enabled ? aws_lambda_function_url.e2e[0].function_url : null
}

output "api_endpoint" {
  description = "Endpoint que la aplicacion movil puede consumir durante las pruebas e2e."
  value       = local.api_function_url_enabled ? aws_lambda_function_url.e2e[0].function_url : null
}

output "endpoint" {
  description = "Alias generico del endpoint e2e para consumidores de la capa de composicion."
  value       = local.api_function_url_enabled ? aws_lambda_function_url.e2e[0].function_url : null
}

// === ARCHIVO: infra/README.md ===
# Infraestructura como codigo para la API de pedidos

Este repositorio aprovisiona con Terraform la infraestructura AWS que soporta el backend de una aplicacion movil de pedidos. La composicion separa contratos de ambiente, persistencia, registro de imagenes y API; el ambiente e2e es reproducible, usa nombres propios y mantiene una matriz fija de cinco nodos.

## Contrato funcional

La aplicacion movil consume los siguientes endpoints:

- GET /orders/{orderId}: consulta un pedido y devuelve id, customerId, status, items, total y createdAt.
- POST /orders: crea un pedido a partir de customerId e items; cada item contiene productId, quantity y unitPrice.

El contrato local de integracion usa http://localhost:3000. El puerto se materializa como entrada validada y se entrega a la API como variable de entorno; no debe codificarse dentro de la imagen. Los despliegues remotos publican su direccion mediante las salidas de Terraform y esa direccion es la que debe configurarse en el cliente movil.

## Prerrequisitos

- Terraform 1.11, compatible con la restriccion del proyecto: mayor o igual que 1.9 y menor que 2.0.
- AWS CLI v2 para autenticar el despliegue real.
- Docker con Buildx para construir y publicar la imagen de la API.
- Una cuenta AWS con permisos para DynamoDB, ECR, Lambda, CloudWatch Logs e IAM.
- Credenciales temporales configuradas en el entorno, por ejemplo mediante AWS_PROFILE, AWS_ACCESS_KEY_ID o un rol asumido. No se declaran claves, secretos ni identificadores de cuenta dentro de los modulos.

Las pruebas automatizadas no necesitan credenciales ni acceso a AWS porque utilizan mock_provider y ejecutan planes simulados.

## Estructura

- versions.tf y providers.tf fijan Terraform, el proveedor AWS y la region.
- variables.tf define las entradas compartidas.
- main.tf compone los modulos y outputs.tf publica los valores consumibles.
- modules/environment materializa el contrato inmutable de servicio, ambiente, region, puerto, matriz, nombres y etiquetas.
- modules/persistence define la tabla DynamoDB de pedidos.
- modules/registry define el repositorio ECR privado.
- modules/api define la funcion Lambda basada en imagen y su exposicion HTTP.
- environments/e2e/terraform.tfvars contiene los valores del ambiente de pruebas.
- tests/acceptance contiene las pruebas de aceptacion por fase.

## Preparacion del rol y de la imagen

Antes de un despliegue real se debe sustituir la referencia del rol por el ARN o contrato de un rol existente y confiable. Ese rol debe permitir que Lambda asuma la identidad, escribir logs y ejecutar unicamente las acciones DynamoDB necesarias sobre la tabla de pedidos y sus indices. Se recomienda aplicar minimo privilegio y no reutilizar roles administrativos.

El repositorio ECR lo administra este proyecto. Para preparar el artefacto:

1. Aprovisionar primero el repositorio del ambiente y obtener su URL desde las salidas.
2. Construir la imagen desde el codigo de la API, etiquetarla con una version inmutable, por ejemplo el SHA del commit, e iniciar sesion en ECR.
3. Publicar la imagen y copiar su URI completa junto con la etiqueta en el bloque image de environments/e2e/terraform.tfvars.
4. Confirmar que la funcion Lambda usa exactamente esa referencia. El repositorio exige etiquetas inmutables, por lo que una misma etiqueta no debe sobrescribirse.

Los valores de cuenta, repositorio y rol incluidos en tfvars son marcadores documentales. Deben reemplazarse antes de ejecutar un apply real; no son credenciales.

## Formato y validacion

Desde la raiz del proyecto ejecutar:

    terraform fmt -recursive
    terraform fmt -recursive -check
    terraform init
    terraform validate

La validacion comprueba sintaxis, tipos y referencias. Las entradas invalidas de servicio, ambiente o puerto deben rechazarse durante el plan, antes de crear recursos. Los nombres derivados incluyen servicio y ambiente para evitar colisiones entre despliegues.

## Pruebas con mock_provider

Ejecutar la suite con:

    terraform test

Las pruebas de aceptacion trabajan en modo plan y sustituyen AWS por mock_provider. Por tanto verifican valores calculados, validaciones y relaciones entre recursos sin crear infraestructura, sin facturacion y sin secretos. Si una prueba intenta acceder a la red o necesita credenciales reales, debe corregirse el aislamiento de la prueba en lugar de desactivar las validaciones.

## Matriz e2e de cinco nodos

El archivo tfvars fija e2e_matrix con los valores 1, 2, 3, 4 y 5. Esos cinco nodos representan ejecuciones independientes de la suite movil contra el mismo contrato de API. Cada nodo debe ejecutar los casos de consulta y creacion con datos propios para evitar dependencias de orden. El resultado se considera valido cuando los cinco nodos completan el flujo, respetan los codigos HTTP esperados y no comparten estado mutable de clientes o pedidos.

## Despliegue del ambiente e2e

Revisar primero el plan con el archivo del ambiente:

    terraform plan -var-file=environments/e2e/terraform.tfvars -out=e2e.tfplan

Aplicar solamente el plan revisado:

    terraform apply e2e.tfplan

Consultar despues las salidas:

    terraform output

La URL o salida del endpoint debe copiarse a la configuracion de la aplicacion movil. Para la integracion local se conserva http://localhost:3000 como direccion base.

## Verificacion HTTP

Ejemplos de verificacion del contrato:

    curl -i http://localhost:3000/orders/order-e2e-001

    curl -i -X POST http://localhost:3000/orders -H 'Content-Type: application/json' -d '{"customerId":"customer-e2e-01","items":[{"productId":"product-e2e-01","quantity":2,"unitPrice":19.9}]}'

Una consulta exitosa devuelve 200. Una creacion exitosa devuelve el pedido materializado y una identidad utilizable en consultas posteriores. Las entradas incompletas o los identificadores inexistentes deben producir errores controlados, nunca trazas internas ni credenciales.

## Limpieza y controles productivos

El ambiente e2e puede destruirse con:

    terraform destroy -var-file=environments/e2e/terraform.tfvars

En produccion se activan proteccion contra borrado de DynamoDB, recuperacion a un punto en el tiempo e impedimento de borrado forzado del repositorio. La exposicion publica de la Function URL es exclusiva del escenario e2e; un ambiente productivo debe incorporar autenticacion, autorizacion, registro de auditoria y una politica de red acorde con el riesgo antes de publicarse.

// === ARCHIVO: infra/environments/e2e/terraform.tfvars ===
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

// === ARCHIVO: infra/main.tf ===
# Composicion raiz del backend movil.
# El modulo de entorno es la unica fuente de nombres y convenciones; los demas
# modulos reciben ese contrato para evitar diferencias entre ambientes.

locals {
  api_image_tag = coalesce(
    try(tostring(var.image.tag), null),
    "latest"
  )

  # Una URI explicita tiene prioridad. En el flujo normal se construye con el
  # repositorio ECR administrado por este mismo despliegue.
  api_image_uri = coalesce(
    try(tostring(var.image.image_uri), null),
    try(tostring(var.image.uri), null),
    "${module.registry.repository_url}:${local.api_image_tag}"
  )

  # El contrato de rol puede llegar como ARN directo o como objeto con arn/role_arn.
  lambda_execution_role_arn = try(
    tostring(var.execution_role.arn),
    tostring(var.execution_role.role_arn),
    tostring(var.execution_role),
    null
  )
}

module "environment" {
  source = "./modules/environment"

  service       = var.service
  environment   = var.environment
  region        = var.region
  port          = var.port
  e2e_matrix    = var.e2e_matrix
  tags          = var.tags
  resource_names = var.resource_names
}

module "persistence" {
  source = "./modules/persistence"

  service           = module.environment.service
  environment       = module.environment.environment
  region            = module.environment.region
  table_name        = module.environment.orders_table_name
  orders_table_name = module.environment.orders_table_name
  tags              = module.environment.tags
}

module "registry" {
  source = "./modules/registry"

  service             = module.environment.service
  environment         = module.environment.environment
  repository_name     = module.environment.repository_name
  name_prefix         = module.environment.name_prefix
  tags                = module.environment.tags
  force_delete        = false
  image_tag_mutability = "IMMUTABLE"
  scan_on_push        = true
  encryption_type     = "AES256"
}

module "api" {
  source = "./modules/api"

  service         = module.environment.service
  environment     = module.environment.environment
  port            = module.environment.api_port
  image           = var.image
  image_uri       = local.api_image_uri
  repository_url  = module.registry.repository_url
  trusted_repository = module.registry.repository_url

  execution_role     = var.execution_role
  execution_role_arn = local.lambda_execution_role_arn

  orders_table_name = module.persistence.orders_table_name
  orders_table_arn  = module.persistence.orders_table_arn
  table_name        = module.persistence.orders_table_name
  table_arn         = module.persistence.orders_table_arn

  function_name  = module.environment.function_name
  name_prefix    = module.environment.name_prefix
  resource_names = module.environment.resource_names

  # El modulo conserva las variables obligatorias del contrato HTTP y estas
  # entradas agregan trazabilidad para las pruebas e2e y la politica de datos.
  environment_variables = {
    E2E_NODE_COUNT   = tostring(module.environment.e2e_node_count)
    ORDERS_TABLE_ARN = module.persistence.orders_table_arn
  }

  tags              = module.environment.tags
  authorization_type = "NONE"

  depends_on = [
    module.persistence,
    module.registry
  ]
}

// === ARCHIVO: infra/outputs.tf ===
# Contrato efectivo del despliegue. La aplicacion movil solo necesita tomar
# api_endpoint como URL base para consultar y crear pedidos.

output "environment_config" {
  description = "Configuracion compartida que se materializo en los modulos de infraestructura."
  value = {
    service_name      = module.environment.service_name
    environment       = module.environment.environment
    region            = module.environment.region
    api_port          = module.environment.api_port
    e2e_matrix        = module.environment.e2e_matrix
    e2e_node_count    = module.environment.e2e_node_count
    name_prefix       = module.environment.name_prefix
    resource_names    = module.environment.resource_names
    tags              = module.environment.tags
    source_repository = module.environment.trusted_repository
  }
}

output "service_name" {
  description = "Nombre logico del servicio desplegado."
  value       = module.environment.service_name
}

output "environment" {
  description = "Ambiente efectivo del despliegue."
  value       = module.environment.environment
}

output "region" {
  description = "Region donde se aprovisionan los recursos."
  value       = module.environment.region
}

output "api_port" {
  description = "Puerto que la API expone a la aplicacion movil."
  value       = module.environment.api_port
}

output "port" {
  description = "Alias del puerto HTTP para consumidores existentes."
  value       = module.environment.api_port
}

output "e2e_matrix" {
  description = "Matriz de nodos utilizada por las pruebas de extremo a extremo."
  value       = module.environment.e2e_matrix
}

output "e2e_node_count" {
  description = "Cantidad de nodos e2e; debe ser cinco."
  value       = module.environment.e2e_node_count
}

output "orders_table_name" {
  description = "Nombre de la tabla DynamoDB donde se almacenan los pedidos."
  value       = module.persistence.orders_table_name
}

output "orders_table_arn" {
  description = "ARN de la tabla de pedidos para politicas y verificaciones."
  value       = module.persistence.orders_table_arn
}

output "table_name" {
  description = "Alias corto del nombre de la tabla de pedidos."
  value       = module.persistence.orders_table_name
}

output "api_repository_name" {
  description = "Nombre del repositorio ECR que almacena la imagen de la API."
  value       = module.registry.repository_name
}

output "api_repository_url" {
  description = "URL del repositorio ECR usado como origen confiable de la imagen."
  value       = module.registry.repository_url
}

output "api_repository_arn" {
  description = "ARN del repositorio ECR de la API."
  value       = module.registry.repository_arn
}

output "repository_url" {
  description = "Alias compatible de la URL del repositorio de imagenes."
  value       = module.registry.repository_url
}

output "api_image_uri" {
  description = "Referencia completa de la imagen que ejecuta la funcion Lambda."
  value       = local.api_image_uri
}

output "api_function_name" {
  description = "Nombre de la funcion Lambda que implementa la API de pedidos."
  value       = module.api.function_name
}

output "api_function_arn" {
  description = "ARN de la funcion Lambda de la API."
  value       = module.api.function_arn
}

output "function_name" {
  description = "Alias corto del nombre de la funcion."
  value       = module.api.function_name
}

output "api_endpoint" {
  description = "Endpoint HTTP que consume la aplicacion movil para pedidos."
  value       = module.api.api_endpoint
}

output "e2e_endpoint" {
  description = "Endpoint de la Function URL disponible en el ambiente e2e."
  value       = module.api.e2e_endpoint
}

output "endpoint" {
  description = "Alias del endpoint efectivo de la API."
  value       = module.api.api_endpoint
}

output "deployment_contract" {
  description = "Vista consolidada para configurar el cliente movil y validar el despliegue."
  value = {
    service     = module.environment.service_name
    environment = module.environment.environment
    endpoint    = module.api.api_endpoint
    api_port    = module.environment.api_port
    e2e_nodes   = module.environment.e2e_node_count
    persistence = {
      table_name = module.persistence.orders_table_name
      table_arn  = module.persistence.orders_table_arn
    }
    registry = {
      repository_name = module.registry.repository_name
      repository_url  = module.registry.repository_url
      image_uri       = local.api_image_uri
    }
    api = {
      function_name = module.api.function_name
      function_arn  = module.api.function_arn
    }
  }
}

// === ARCHIVO: client/android/app/src/main/AndroidManifest.xml ===
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <uses-permission android:name="android.permission.INTERNET"/>

    <application
        android:name="${applicationName}"
        android:icon="@mipmap/ic_launcher"
        android:label="orders_app">
        <activity
            android:name=".MainActivity"
            android:exported="true"
            android:launchMode="singleTop"
            android:taskAffinity=""
            android:theme="@style/LaunchTheme"
            android:configChanges="orientation|keyboardHidden|keyboard|screenSize|smallestScreenSize|locale|layoutDirection|fontScale|screenLayout|density|uiMode"
            android:hardwareAccelerated="true"
            android:windowSoftInputMode="adjustResize">
            <meta-data
                android:name="io.flutter.embedding.android.NormalTheme"
                android:resource="@style/NormalTheme" />
            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>
        </activity>
        <meta-data
            android:name="flutterEmbedding"
            android:value="2" />
    </application>

    <queries>
        <intent>
            <action android:name="android.intent.action.PROCESS_TEXT" />
            <data android:mimeType="text/plain" />
        </intent>
    </queries>
</manifest>

// === ARCHIVO: client/lib/main.dart ===
import 'package:flutter/material.dart';

import 'src/core/http_client.dart';
import 'src/data/orders_api_client.dart';
import 'src/data/orders_gateway_adapter.dart';
import 'src/domain/create_order_request.dart';
import 'src/domain/order.dart';
import 'src/presentation/orders_controller.dart';

// Punto de entrada de la aplicación de pedidos.
// Arquitectura por capas: presentación (OrdersController) depende del puerto
// OrdersGateway; la capa de datos (OrdersApiClient) interpreta HTTP y JSON.
// El cliente HTTP se construye aquí y se inyecta por constructor.
void main() {
  final httpClient = HttpClient(
    baseUrl: const String.fromEnvironment(
      'API_BASE_URL',
      defaultValue: HttpClient.defaultBaseUrl,
    ),
  );
  final apiClient = OrdersApiClient(httpClient);
  final gateway = OrdersGatewayAdapter(apiClient);

  runApp(OrdersApp(controller: OrdersController(gateway)));
}

class OrdersApp extends StatelessWidget {
  const OrdersApp({super.key, required this.controller});

  final OrdersController controller;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Orders',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: OrdersHomePage(controller: controller),
    );
  }
}

class OrdersHomePage extends StatefulWidget {
  const OrdersHomePage({super.key, required this.controller});

  final OrdersController controller;

  @override
  State<OrdersHomePage> createState() => _OrdersHomePageState();
}

class _OrdersHomePageState extends State<OrdersHomePage> {
  final TextEditingController _orderIdField = TextEditingController();

  @override
  void dispose() {
    _orderIdField.dispose();
    super.dispose();
  }

  Future<void> _loadOrder() async {
    final orderId = _orderIdField.text.trim();
    if (orderId.isEmpty) {
      return;
    }
    await widget.controller.getOrder(orderId);
  }

  Future<void> _createSampleOrder() async {
    await widget.controller.createOrder(
      CreateOrderRequest(
        customerId: 'c-demo',
        items: const <OrderItem>[
          OrderItem(productId: 'p-demo', quantity: 1, unitPrice: 9.99),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pedidos')),
      body: ListenableBuilder(
        listenable: widget.controller,
        builder: (context, _) {
          final controller = widget.controller;
          final Order? order = controller.currentOrder;

          return Padding(
            padding: const EdgeInsets.all(16),
            child: ListView(
              children: <Widget>[
                TextField(
                  controller: _orderIdField,
                  decoration: const InputDecoration(
                    labelText: 'ID del pedido',
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: <Widget>[
                    ElevatedButton(
                      onPressed: controller.isLoading ? null : _loadOrder,
                      child: const Text('Consultar pedido'),
                    ),
                    const SizedBox(width: 12),
                    OutlinedButton(
                      onPressed:
                          controller.isLoading ? null : _createSampleOrder,
                      child: const Text('Crear pedido'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                if (controller.isLoading)
                  const Center(child: CircularProgressIndicator()),
                if (controller.hasError)
                  Text(
                    controller.error?.message ?? 'Error desconocido.',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                if (order != null) ...<Widget>[
                  Text('Pedido: ${order.id}'),
                  Text('Cliente: ${order.customerId}'),
                  Text('Estado: ${order.status}'),
                  Text('Total: ${order.total.toStringAsFixed(2)}'),
                  Text('Creado: ${order.createdAt}'),
                  for (final item in order.items)
                    Text(
                      '- ${item.productId} x${item.quantity} '
                      '(${item.unitPrice.toStringAsFixed(2)})',
                    ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}

// === ARCHIVO: client/pubspec.yaml ===
name: reto
description: Reto de aprendizaje.
publish_to: none
version: 1.0.0+1

environment:
  sdk: ">=3.12.0 <4.0.0"

dependencies:
  flutter:
    sdk: flutter
  http: 1.7.0

dev_dependencies:
  flutter_test:
    sdk: flutter

flutter:
  uses-material-design: true

// === ARCHIVO: client/analysis_options.yaml ===
analyzer:
  exclude:
    - _pendiente/**

// === ARCHIVO: client/lib/src/core/http_client.dart ===
import 'dart:convert';

import 'package:http/http.dart' as http;

/// Excepción producida cuando una respuesta no contiene el JSON esperado.
class HttpDecodingException implements Exception {
  const HttpDecodingException(
    this.message, {
    this.statusCode,
    this.body,
  });

  final String message;
  final int? statusCode;
  final String? body;

  @override
  String toString() {
    final buffer = StringBuffer('HttpDecodingException: $message');
    if (statusCode != null) {
      buffer.write(' (HTTP $statusCode)');
    }
    return buffer.toString();
  }
}

/// Cliente HTTP reutilizable que centraliza la URL base, las cabeceras,
/// los tiempos de espera y la decodificación básica de respuestas JSON.
class HttpClient {
  HttpClient({
    String? baseUrl,
    http.Client? client,
    Map<String, String>? defaultHeaders,
    Duration timeout = const Duration(seconds: 15),
  })  : _baseUrl = _normalizeBaseUrl(baseUrl ?? environmentBaseUrl),
        _client = client ?? http.Client(),
        _defaultHeaders = Map<String, String>.unmodifiable(
          defaultHeaders ?? const <String, String>{},
        ),
        _timeout = timeout;

  static const String defaultBaseUrl = 'http://localhost:3000';

  static const String environmentBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: defaultBaseUrl,
  );

  final String _baseUrl;
  final http.Client _client;
  final Map<String, String> _defaultHeaders;
  final Duration _timeout;

  String get baseUrl => _baseUrl;

  http.Client get innerClient => _client;

  Map<String, String> get defaultHeaders =>
      Map<String, String>.unmodifiable(_defaultHeaders);

  static String _normalizeBaseUrl(String value) {
    final trimmed = value.trim();
    final uri = Uri.tryParse(trimmed);
    if (trimmed.isEmpty ||
        uri == null ||
        !uri.hasScheme ||
        uri.host.isEmpty) {
      throw ArgumentError.value(
        value,
        'baseUrl',
        'Debe ser una URL absoluta válida, por ejemplo http://localhost:3000.',
      );
    }
    return trimmed.endsWith('/') ? trimmed : '$trimmed/';
  }

  /// Resuelve una ruta relativa contra la URL base. También acepta una URL
  /// absoluta o una instancia de [Uri] para facilitar las pruebas.
  Uri resolve(
    Object target, [
    Map<String, String>? queryParameters,
  ]) {
    Uri uri;
    if (target is Uri) {
      uri = target;
    } else if (target is String) {
      final value = target.trim();
      if (value.isEmpty) {
        throw ArgumentError.value(
          target,
          'target',
          'La ruta del recurso no puede estar vacía.',
        );
      }
      final parsed = Uri.tryParse(value);
      if (parsed == null) {
        throw ArgumentError.value(
          target,
          'target',
          'La ruta del recurso no es una URI válida.',
        );
      }
      if (parsed.hasScheme) {
        uri = parsed;
      } else {
        final relative = value.startsWith('/') ? value.substring(1) : value;
        uri = Uri.parse(_baseUrl).resolve(relative);
      }
    } else {
      throw ArgumentError.value(
        target,
        'target',
        'Se esperaba una ruta String o una Uri.',
      );
    }

    if (queryParameters != null && queryParameters.isNotEmpty) {
      final merged = <String, String>{
        ...uri.queryParameters,
        ...queryParameters,
      };
      uri = uri.replace(queryParameters: merged);
    }
    return uri;
  }

  Future<http.Response> get(
    Object target, {
    Map<String, String>? headers,
    Map<String, String>? queryParameters,
  }) {
    final uri = resolve(target, queryParameters);
    return _send(
      () => _client.get(uri, headers: _buildHeaders(headers)),
    );
  }

  Future<http.Response> post(
    Object target, {
    Map<String, String>? headers,
    Object? body,
    Encoding? encoding,
    Map<String, String>? queryParameters,
  }) {
    final uri = resolve(target, queryParameters);
    final isJsonBody = body is Map || body is List;
    final encodedBody = _encodeBody(body);
    return _send(
      () => _client.post(
        uri,
        headers: _buildHeaders(headers, jsonBody: isJsonBody),
        body: encodedBody,
        encoding: encoding,
      ),
    );
  }

  Future<dynamic> getJson(
    Object target, {
    Map<String, String>? headers,
    Map<String, String>? queryParameters,
  }) async {
    final response = await get(
      target,
      headers: headers,
      queryParameters: queryParameters,
    );
    return decodeBody(response);
  }

  Future<Map<String, dynamic>> getJsonObject(
    Object target, {
    Map<String, String>? headers,
    Map<String, String>? queryParameters,
  }) async {
    final response = await get(
      target,
      headers: headers,
      queryParameters: queryParameters,
    );
    return decodeObject(response);
  }

  Future<dynamic> postJson(
    Object target, {
    Map<String, String>? headers,
    Object? body,
    Map<String, String>? queryParameters,
  }) async {
    final response = await post(
      target,
      headers: headers,
      body: body,
      queryParameters: queryParameters,
    );
    return decodeBody(response);
  }

  Future<Map<String, dynamic>> postJsonObject(
    Object target, {
    Map<String, String>? headers,
    Object? body,
    Map<String, String>? queryParameters,
  }) async {
    final response = await post(
      target,
      headers: headers,
      body: body,
      queryParameters: queryParameters,
    );
    return decodeObject(response);
  }

  /// Decodifica el cuerpo sin imponer todavía una semántica de error HTTP.
  /// La capa de datos decide qué hacer con cada código de estado.
  dynamic decodeBody(http.Response response) {
    final body = response.body;
    if (body.trim().isEmpty) {
      return null;
    }
    try {
      return jsonDecode(body);
    } on FormatException catch (error) {
      throw HttpDecodingException(
        'El cuerpo de la respuesta no es JSON válido: ${error.message}',
        statusCode: response.statusCode,
        body: body,
      );
    }
  }

  Map<String, dynamic> decodeObject(http.Response response) {
    final decoded = decodeBody(response);
    if (decoded is Map<String, dynamic>) {
      return decoded;
    }
    if (decoded is Map) {
      return Map<String, dynamic>.from(decoded);
    }
    throw HttpDecodingException(
      'Se esperaba un objeto JSON y se recibió '
      '${decoded == null ? 'una respuesta vacía' : decoded.runtimeType}.',
      statusCode: response.statusCode,
      body: response.body,
    );
  }

  void close() {
    _client.close();
  }

  Future<http.Response> _send(
    Future<http.Response> Function() request,
  ) {
    return request().timeout(_timeout);
  }

  Map<String, String> _buildHeaders(
    Map<String, String>? headers, {
    bool jsonBody = false,
  }) {
    final result = <String, String>{
      'Accept': 'application/json',
      if (jsonBody) 'Content-Type': 'application/json; charset=utf-8',
      ..._defaultHeaders,
    };

    if (headers != null) {
      headers.forEach((name, value) {
        final existingKey = result.keys.firstWhere(
          (key) => key.toLowerCase() == name.toLowerCase(),
          orElse: () => '',
        );
        if (existingKey.isNotEmpty && existingKey != name) {
          result.remove(existingKey);
        }
        result[name] = value;
      });
    }
    return result;
  }

  static Object? _encodeBody(Object? body) {
    if (body == null || body is String || body is List<int>) {
      return body;
    }
    if (body is Map || body is List) {
      return jsonEncode(body);
    }
    throw ArgumentError.value(
      body,
      'body',
      'El cuerpo debe ser texto, bytes, un mapa o una lista serializable.',
    );
  }
}

/// Alias descriptivo para consumidores que prefieren explicitar el formato.
typedef HttpJsonClient = HttpClient;

// === ARCHIVO: client/lib/src/domain/order.dart ===
/// Línea de pedido inmutable asociada a un producto del catálogo.
class OrderItem {
  const OrderItem({
    required this.productId,
    required this.quantity,
    required this.unitPrice,
  });

  final String productId;
  final int quantity;
  final double unitPrice;

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    final quantityValue = _readNum(json, 'quantity');
    if (quantityValue < 0) {
      throw FormatException(
        'El campo "quantity" no puede ser negativo.',
        quantityValue,
      );
    }

    return OrderItem(
      productId: _readString(json, 'productId'),
      quantity: quantityValue.toInt(),
      unitPrice: _readNum(json, 'unitPrice').toDouble(),
    );
  }

  double get subtotal => unitPrice * quantity;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'productId': productId,
      'quantity': quantity,
      'unitPrice': unitPrice,
    };
  }

  OrderItem copyWith({
    String? productId,
    int? quantity,
    double? unitPrice,
  }) {
    return OrderItem(
      productId: productId ?? this.productId,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is OrderItem &&
            other.productId == productId &&
            other.quantity == quantity &&
            other.unitPrice == unitPrice;
  }

  @override
  int get hashCode => Object.hash(productId, quantity, unitPrice);

  @override
  String toString() {
    return 'OrderItem(productId: $productId, quantity: $quantity, '
        'unitPrice: $unitPrice)';
  }
}

/// Entidad de dominio que representa un pedido confirmado por la API.
class Order {
  const Order({
    required this.id,
    required this.customerId,
    required this.status,
    required this.items,
    required this.total,
    required this.createdAt,
  });

  final String id;
  final String customerId;
  final String status;
  final List<OrderItem> items;
  final double total;
  final String createdAt;

  factory Order.fromJson(Map<String, dynamic> json) {
    final rawItems = json['items'];
    if (rawItems is! List) {
      throw FormatException(
        'El campo "items" es obligatorio y debe ser una lista.',
        rawItems,
      );
    }

    final items = <OrderItem>[];
    for (final rawItem in rawItems) {
      if (rawItem is Map<String, dynamic>) {
        items.add(OrderItem.fromJson(rawItem));
      } else if (rawItem is Map) {
        items.add(
          OrderItem.fromJson(Map<String, dynamic>.from(rawItem)),
        );
      } else {
        throw FormatException(
          'Cada elemento de "items" debe ser un objeto JSON.',
          rawItem,
        );
      }
    }

    return Order(
      id: _readString(json, 'id'),
      customerId: _readString(json, 'customerId'),
      status: _readString(json, 'status'),
      items: List<OrderItem>.unmodifiable(items),
      total: _readNum(json, 'total').toDouble(),
      createdAt: _readString(json, 'createdAt'),
    );
  }

  int get totalUnits {
    return items.fold<int>(0, (sum, item) => sum + item.quantity);
  }

  DateTime? get createdAtDate => DateTime.tryParse(createdAt);

  bool get isPending => status.toLowerCase() == 'pending';

  bool get isCompleted {
    final normalized = status.toLowerCase();
    return normalized == 'completed' || normalized == 'delivered';
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'customerId': customerId,
      'status': status,
      'items': items
          .map((item) => item.toJson())
          .toList(growable: false),
      'total': total,
      'createdAt': createdAt,
    };
  }

  Order copyWith({
    String? id,
    String? customerId,
    String? status,
    List<OrderItem>? items,
    double? total,
    String? createdAt,
  }) {
    return Order(
      id: id ?? this.id,
      customerId: customerId ?? this.customerId,
      status: status ?? this.status,
      items: items ?? this.items,
      total: total ?? this.total,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is Order &&
            other.id == id &&
            other.customerId == customerId &&
            other.status == status &&
            _itemsEqual(other.items, items) &&
            other.total == total &&
            other.createdAt == createdAt;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      customerId,
      status,
      Object.hashAll(items),
      total,
      createdAt,
    );
  }

  @override
  String toString() {
    return 'Order(id: $id, customerId: $customerId, status: $status, '
        'items: ${items.length}, total: $total, createdAt: $createdAt)';
  }
}

String _readString(Map<String, dynamic> json, String key) {
  final value = json[key];
  if (value is! String || value.trim().isEmpty) {
    throw FormatException(
      'El campo "$key" es obligatorio y debe ser texto no vacío.',
      value,
    );
  }
  return value;
}

num _readNum(Map<String, dynamic> json, String key) {
  final value = json[key];
  if (value is! num) {
    throw FormatException(
      'El campo "$key" es obligatorio y debe ser numérico.',
      value,
    );
  }
  return value;
}

bool _itemsEqual(List<OrderItem> left, List<OrderItem> right) {
  if (identical(left, right)) {
    return true;
  }
  if (left.length != right.length) {
    return false;
  }
  for (var index = 0; index < left.length; index++) {
    if (left[index] != right[index]) {
      return false;
    }
  }
  return true;
}

// === ARCHIVO: client/lib/src/domain/create_order_request.dart ===
import 'order.dart';

/// Datos de entrada necesarios para solicitar la creación de un pedido.
///
/// La lista se expone como inmutable para que la capa de presentación no
/// pueda alterar una solicitud mientras está siendo enviada a la API.
class CreateOrderRequest {
  CreateOrderRequest({
    required this.customerId,
    required List<OrderItem> items,
  }) : items = List<OrderItem>.unmodifiable(items) {
    if (customerId.trim().isEmpty) {
      throw ArgumentError.value(
        customerId,
        'customerId',
        'El identificador del cliente es obligatorio.',
      );
    }
  }

  final String customerId;
  final List<OrderItem> items;

  factory CreateOrderRequest.fromJson(Map<String, dynamic> json) {
    final rawCustomerId = json['customerId'];
    if (rawCustomerId is! String || rawCustomerId.trim().isEmpty) {
      throw FormatException(
        'El campo "customerId" es obligatorio y debe ser texto no vacío.',
        rawCustomerId,
      );
    }

    final rawItems = json['items'];
    if (rawItems is! List) {
      throw FormatException(
        'El campo "items" es obligatorio y debe ser una lista.',
        rawItems,
      );
    }

    final items = <OrderItem>[];
    for (final rawItem in rawItems) {
      if (rawItem is Map<String, dynamic>) {
        items.add(OrderItem.fromJson(rawItem));
      } else if (rawItem is Map) {
        items.add(
          OrderItem.fromJson(Map<String, dynamic>.from(rawItem)),
        );
      } else {
        throw FormatException(
          'Cada elemento de "items" debe ser un objeto JSON.',
          rawItem,
        );
      }
    }

    return CreateOrderRequest(
      customerId: rawCustomerId,
      items: items,
    );
  }

  bool get hasItems => items.isNotEmpty;

  int get totalUnits {
    return items.fold<int>(0, (sum, item) => sum + item.quantity);
  }

  double get estimatedTotal {
    return items.fold<double>(
      0,
      (sum, item) => sum + item.subtotal,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'customerId': customerId,
      'items': items
          .map((item) => item.toJson())
          .toList(growable: false),
    };
  }

  CreateOrderRequest copyWith({
    String? customerId,
    List<OrderItem>? items,
  }) {
    return CreateOrderRequest(
      customerId: customerId ?? this.customerId,
      items: items ?? this.items,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is CreateOrderRequest &&
            other.customerId == customerId &&
            _requestItemsEqual(other.items, items);
  }

  @override
  int get hashCode {
    return Object.hash(customerId, Object.hashAll(items));
  }

  @override
  String toString() {
    return 'CreateOrderRequest(customerId: $customerId, '
        'items: ${items.length}, estimatedTotal: $estimatedTotal)';
  }
}

bool _requestItemsEqual(List<OrderItem> left, List<OrderItem> right) {
  if (identical(left, right)) {
    return true;
  }
  if (left.length != right.length) {
    return false;
  }
  for (var index = 0; index < left.length; index++) {
    if (left[index] != right[index]) {
      return false;
    }
  }
  return true;
}

// === ARCHIVO: client/lib/src/domain/orders_api_exception.dart ===
/// Error de dominio producido al consultar o crear pedidos mediante la API.
///
/// Conserva el código HTTP y el recurso involucrado para que la capa de
/// presentación pueda decidir si corresponde reintentar, informar un dato
/// ausente o mostrar un mensaje genérico de indisponibilidad.
class OrdersApiException implements Exception {
  const OrdersApiException(
    this.message, {
    this.statusCode,
    this.uri,
    this.details,
  });

  factory OrdersApiException.fromStatusCode(
    int statusCode, {
    Uri? uri,
    Object? details,
  }) {
    String message;
    switch (statusCode) {
      case 400:
        message = 'La solicitud del pedido contiene datos inválidos.';
        break;
      case 401:
        message = 'La sesión no está autenticada para operar con pedidos.';
        break;
      case 403:
        message = 'El cliente no tiene permisos para operar con pedidos.';
        break;
      case 404:
        message = 'El pedido solicitado no existe.';
        break;
      case 409:
        message =
            'El pedido entra en conflicto con el estado actual del recurso.';
        break;
      case 422:
        message = 'La API no pudo procesar las reglas de negocio del pedido.';
        break;
      default:
        if (statusCode >= 500) {
          message = 'La API de pedidos no está disponible en este momento.';
        } else {
          message = 'La API de pedidos rechazó la operación solicitada.';
        }
    }

    return OrdersApiException(
      message,
      statusCode: statusCode,
      uri: uri,
      details: details,
    );
  }

  final String message;
  final int? statusCode;
  final Uri? uri;
  final Object? details;

  bool get isNotFound => statusCode == 404;

  bool get isUnauthorized => statusCode == 401;

  bool get isForbidden => statusCode == 403;

  bool get isClientError {
    final code = statusCode;
    return code != null && code >= 400 && code < 500;
  }

  bool get isServerError {
    final code = statusCode;
    return code != null && code >= 500;
  }

  bool get isRetryable {
    final code = statusCode;
    return code == null || code == 408 || code == 429 || code >= 500;
  }

  @override
  String toString() {
    final buffer = StringBuffer('OrdersApiException');
    if (statusCode != null) {
      buffer.write(' (HTTP $statusCode)');
    }
    buffer.write(': $message');
    if (uri != null) {
      buffer.write(' [$uri]');
    }
    if (details != null) {
      buffer.write(' Detalle: $details');
    }
    return buffer.toString();
  }
}

// === ARCHIVO: client/lib/src/domain/orders_gateway.dart ===
import 'create_order_request.dart';
import 'order.dart';

/// Puerto de salida que abstrae las operaciones del dominio sobre pedidos.
///
/// La capa de presentación depende únicamente de este contrato. La capa de
/// datos puede implementarlo mediante HTTP, una caché local o un doble de
/// pruebas sin modificar los casos de uso que consumen el puerto.
abstract class OrdersGateway {
  /// Recupera un pedido existente a partir de su identificador.
  ///
  /// Debe lanzar [OrdersApiException] cuando la operación remota falla o
  /// cuando la respuesta no puede convertirse en una entidad [Order] válida.
  Future<Order> getOrder(String orderId);

  /// Solicita la creación de un pedido y devuelve su representación
  /// confirmada, incluyendo identificador, estado y total calculado.
  Future<Order> createOrder(CreateOrderRequest request);

  /// Alias de lectura para consumidores que prefieren una semántica de
  /// consulta. La implementación concreta solo necesita definir [getOrder].
  Future<Order> fetchOrder(String orderId) => getOrder(orderId);

  /// Alias de escritura que mantiene el contrato abierto a casos de uso que
  /// expresan la operación como el envío de una nueva orden.
  Future<Order> submitOrder(CreateOrderRequest request) {
    return createOrder(request);
  }
}

// === ARCHIVO: client/lib/src/data/orders_api_client.dart ===
// TODO(reto): archivo stubbeado; implementa los cuerpos.
import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../core/http_client.dart';
import '../domain/create_order_request.dart';
import '../domain/order.dart';
import '../domain/orders_api_exception.dart';
import '../domain/orders_gateway.dart';

/// Error de aplicación emitido cuando la API no encuentra un pedido.
class OrderNotFound extends OrdersApiException {
  const OrderNotFound({Uri? uri})
      : super(
          'El pedido solicitado no existe.',
          statusCode: 404,
          uri: uri,
        );
}

/// Error emitido cuando la API no está disponible o excede el tiempo de espera.
class OrdersUnavailable extends OrdersApiException {
  OrdersUnavailable({
    Object? cause,
    Uri? uri,
    int? statusCode,
    StackTrace? stackTrace,
  })  : cause = cause,
        stackTrace = stackTrace,
        super(
          'El servicio de pedidos no está disponible temporalmente.',
          statusCode: statusCode,
          uri: uri,
          details: cause,
        );

  final Object? cause;
  final StackTrace? stackTrace;
}

/// Error emitido cuando una respuesta exitosa no cumple el contrato de Order.
class OrdersResponseInvalid extends OrdersApiException {
  OrdersResponseInvalid({
    Object? cause,
    Uri? uri,
    int? statusCode,
    StackTrace? stackTrace,
  })  : cause = cause,
        stackTrace = stackTrace,
        super(
          'La respuesta de la API no cumple el contrato de pedido.',
          statusCode: statusCode,
          uri: uri,
          details: cause,
        );

  final Object? cause;
  final StackTrace? stackTrace;
}

/// Adaptador HTTP del puerto de pedidos.
class OrdersApiClient implements OrdersGateway {
  OrdersApiClient(this._httpClient);

  static const String _ordersPath = '/orders';

  final HttpClient _httpClient;

  @override
  Future<Order> getOrder(String orderId) async {
    throw UnimplementedError('TODO(reto): getOrder');
  }

  @override
  Future<Order> createOrder(CreateOrderRequest request) async {
    throw UnimplementedError('TODO(reto): createOrder');
  }

  @override
  Future<Order> fetchOrder(String orderId) => getOrder(orderId);

  @override
  Future<Order> submitOrder(CreateOrderRequest request) {
    throw UnimplementedError('TODO(reto): submitOrder');
  }

  Future<http.Response> _send(
    Future<http.Response> Function() request,
  ) async {
    throw UnimplementedError('TODO(reto): _send');
  }

  Order _mapOrderResponse(http.Response response) {
    throw UnimplementedError('TODO(reto): _mapOrderResponse');
  }
}

// === ARCHIVO: client/test/acceptance/f3_test.dart ===
import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:reto/src/core/http_client.dart';
import 'package:reto/src/data/orders_api_client.dart';
import 'package:reto/src/domain/create_order_request.dart';
import 'package:reto/src/domain/order.dart';

class CapturedRequest {
  CapturedRequest({
    required this.method,
    required this.target,
    required this.queryParameters,
    required this.headers,
    required this.body,
  });

  final String method;
  final Object target;
  final Map<String, String>? queryParameters;
  final Map<String, String>? headers;
  final Object? body;
}

typedef RequestHandler = Future<http.Response> Function(
  CapturedRequest request,
);

/// Doble del HttpClient inyectado: las pruebas no abren conexiones de red.
class FakeHttpClient implements HttpClient {
  FakeHttpClient(this._handler);

  final RequestHandler _handler;
  final List<CapturedRequest> requests = <CapturedRequest>[];

  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName == #get) {
      return _dispatch('GET', invocation);
    }
    if (invocation.memberName == #post) {
      return _dispatch('POST', invocation);
    }

    throw UnsupportedError(
      'Operación no soportada por el doble: ${invocation.memberName}.',
    );
  }

  Future<http.Response> _dispatch(
    String method,
    Invocation invocation,
  ) {
    final namedArguments = invocation.namedArguments;
    final request = CapturedRequest(
      method: method,
      target: invocation.positionalArguments.first as Object,
      queryParameters: namedArguments[#queryParameters]
          as Map<String, String>?,
      headers:
          namedArguments[#headers] as Map<String, String>?,
      body: namedArguments[#body],
    );

    requests.add(request);
    return _handler(request);
  }
}

void main() {
  group('OrdersApiClient', () {
    test('maps successful order lookup', () async {
      final fakeHttpClient = FakeHttpClient((request) async {
        return http.Response(_orderPayload(), 200);
      });
      final client = OrdersApiClient(fakeHttpClient);

      final order = await client.getOrder('o-1');
      final captured = fakeHttpClient.requests.single;

      expect(captured.method, 'GET');
      expect(captured.target, '/orders/o-1');
      expect(order.id, 'o-1');
      expect(order.customerId, 'c-1');
      expect(order.status, 'pending');
      expect(order.items.single.productId, 'p-1');
      expect(order.items.single.quantity, 2);
      expect(order.items.single.unitPrice, 12.75);
      expect(order.total, 25.5);
      expect(order.createdAt, '2025-03-10T14:30:00Z');
    });

    test('sends order creation to API', () async {
      final fakeHttpClient = FakeHttpClient((request) async {
        return http.Response(
          _orderPayload(
            id: 'o-9',
            customerId: 'c-9',
            status: 'received',
          ),
          201,
        );
      });
      final client = OrdersApiClient(fakeHttpClient);
      final orderRequest = _validOrderRequest();

      final order = await client.createOrder(orderRequest);
      final captured = fakeHttpClient.requests.single;

      expect(captured.method, 'POST');
      expect(captured.target, '/orders');
      expect(captured.body, orderRequest.toJson());
      expect(order.id, 'o-9');
      expect(order.customerId, 'c-9');
      expect(order.status, 'received');
      expect(order.total, 25.5);
    });

    test('maps missing order response', () async {
      const rawBody = '{"message":"detalle interno del servidor"}';
      final fakeHttpClient = FakeHttpClient((request) async {
        return http.Response(rawBody, 404);
      });
      final client = OrdersApiClient(fakeHttpClient);

      await expectLater(
        client.getOrder('missing'),
        throwsA(
          isA<OrderNotFound>()
              .having(
                (error) => error.statusCode,
                'statusCode',
                404,
              )
              .having(
                (error) => error.toString(),
                'descripción sin respuesta HTTP cruda',
                isNot(contains('detalle interno del servidor')),
              ),
        ),
      );
    });

    test('maps API timeout', () async {
      final timeout = TimeoutException('Tiempo de espera agotado');

      Future<http.Response> timeoutHandler(
        CapturedRequest request,
      ) {
        return Future<http.Response>.error(timeout);
      }

      final readClient = OrdersApiClient(
        FakeHttpClient(timeoutHandler),
      );
      final writeClient = OrdersApiClient(
        FakeHttpClient(timeoutHandler),
      );

      await expectLater(
        readClient.getOrder('o-1'),
        throwsA(
          isA<OrdersUnavailable>().having(
            (error) => error.cause,
            'causa original',
            same(timeout),
          ),
        ),
      );
      await expectLater(
        writeClient.createOrder(_validOrderRequest()),
        throwsA(
          isA<OrdersUnavailable>().having(
            (error) => error.cause,
            'causa original',
            same(timeout),
          ),
        ),
      );
    });

    test('rejects malformed order payload', () async {
      final malformedPayload = jsonEncode(<String, dynamic>{
        'id': 'o-1',
        'customerId': 'c-1',
      });
      final fakeHttpClient = FakeHttpClient((request) async {
        return http.Response(malformedPayload, 200);
      });
      final client = OrdersApiClient(fakeHttpClient);

      await expectLater(
        client.getOrder('o-1'),
        throwsA(
          isA<OrdersResponseInvalid>().having(
            (error) => error.cause,
            'causa de parseo',
            isA<FormatException>(),
          ),
        ),
      );
    });
  });
}

CreateOrderRequest _validOrderRequest() {
  return CreateOrderRequest(
    customerId: 'c-9',
    items: const <OrderItem>[
      OrderItem(
        productId: 'p-2',
        quantity: 2,
        unitPrice: 12.5,
      ),
    ],
  );
}

String _orderPayload({
  String id = 'o-1',
  String customerId = 'c-1',
  String status = 'pending',
}) {
  return jsonEncode(<String, dynamic>{
    'id': id,
    'customerId': customerId,
    'status': status,
    'items': <Map<String, dynamic>>[
      <String, dynamic>{
        'productId': 'p-1',
        'quantity': 2,
        'unitPrice': 12.75,
      },
    ],
    'total': 25.5,
    'createdAt': '2025-03-10T14:30:00Z',
  });
}

// === ARCHIVO: client/lib/src/data/orders_gateway_adapter.dart ===
// TODO(reto): archivo stubbeado; implementa los cuerpos.
import '../domain/create_order_request.dart';
import '../domain/order.dart';
import '../domain/orders_gateway.dart';
import 'orders_api_client.dart';

/// Adapta el cliente HTTP al puerto que consume la capa de dominio.
///
/// La presentación y los casos de uso dependen únicamente de [OrdersGateway].
/// Este adaptador no reimplementa las operaciones HTTP: delega en
/// [OrdersApiClient], que es el dueño de la lógica de transporte y de la
/// interpretación de respuestas.
class OrdersGatewayAdapter implements OrdersGateway {
  const OrdersGatewayAdapter(this._apiClient);

  final OrdersApiClient _apiClient;

  @override
  Future<Order> getOrder(String orderId) {
    throw UnimplementedError('TODO(reto): getOrder');
  }

  @override
  Future<Order> createOrder(CreateOrderRequest request) {
    throw UnimplementedError('TODO(reto): createOrder');
  }

  @override
  Future<Order> fetchOrder(String orderId) {
    throw UnimplementedError('TODO(reto): fetchOrder');
  }

  @override
  Future<Order> submitOrder(CreateOrderRequest request) {
    throw UnimplementedError('TODO(reto): submitOrder');
  }
}

// === ARCHIVO: client/lib/src/presentation/orders_controller.dart ===
// TODO(reto): archivo stubbeado; implementa los cuerpos.
import 'package:flutter/foundation.dart';

import '../domain/create_order_request.dart';
import '../domain/order.dart';
import '../domain/orders_api_exception.dart';
import '../domain/orders_gateway.dart';

/// Estado observable de las operaciones de pedidos.
enum OrdersControllerStatus {
  idle,
  loading,
  success,
  failure,
}

/// Coordina las consultas y creaciones de pedidos para la presentación.
///
/// El controlador no conoce el transporte utilizado por [OrdersGateway].
/// Expone el último pedido, el error de aplicación y el estado de carga para
/// que las pantallas puedan reconstruirse sin ejecutar llamadas HTTP.
class OrdersController extends ChangeNotifier {
  OrdersController(this._gateway);

  final OrdersGateway _gateway;

  OrdersControllerStatus _status = OrdersControllerStatus.idle;
  Order? _order;
  OrdersApiException? _error;
  Object? _unexpectedError;
  int _operationSequence = 0;

  OrdersControllerStatus get status => _status;
  Order? get order => _order;
  Order? get currentOrder => _order;
  OrdersApiException? get error => _error;
  Object? get unexpectedError => _unexpectedError;

  bool get isLoading => _status == OrdersControllerStatus.loading;
  bool get hasOrder => _order != null;
  bool get hasError => _status == OrdersControllerStatus.failure;

  String? get errorMessage {
    final applicationError = _error;
    if (applicationError != null) {
      return applicationError.message;
    }
    return _unexpectedError?.toString();
  }

  /// Consulta un pedido y devuelve su resultado cuando la operación concluye.
  ///
  /// Los errores quedan disponibles en [error] y [errorMessage]; por eso el
  /// método devuelve `null` en lugar de obligar a cada pantalla a duplicar el
  /// manejo de excepciones.
  Future<Order?> getOrder(String orderId) {
    throw UnimplementedError('TODO(reto): getOrder');
  }

  /// Alias semántico para las pantallas que expresan la consulta como carga.
  Future<Order?> loadOrder(String orderId) => getOrder(orderId);

  /// Alias compatible con el nombre del puerto de dominio.
  Future<Order?> fetchOrder(String orderId) => getOrder(orderId);

  /// Envía una nueva solicitud y actualiza el pedido visible al completarse.
  Future<Order?> createOrder(CreateOrderRequest request) {
    throw UnimplementedError('TODO(reto): createOrder');
  }

  /// Alias compatible con el nombre del puerto de dominio.
  Future<Order?> submitOrder(CreateOrderRequest request) {
    throw UnimplementedError('TODO(reto): submitOrder');
  }

  /// Limpia el error conservando el último pedido válido, si existe.
  void clearError() {
    if (_error == null && _unexpectedError == null) {
      return;
    }

    _error = null;
    _unexpectedError = null;
    _status = _order == null
        ? OrdersControllerStatus.idle
        : OrdersControllerStatus.success;
    notifyListeners();
  }

  /// Restablece el estado sin cerrar ni reemplazar el gateway inyectado.
  void reset() {
    _operationSequence++;
    _status = OrdersControllerStatus.idle;
    _order = null;
    _error = null;
    _unexpectedError = null;
    notifyListeners();
  }

  Future<Order?> _run(Future<Order> Function() operation) async {
    final operationId = ++_operationSequence;
    _status = OrdersControllerStatus.loading;
    _error = null;
    _unexpectedError = null;
    notifyListeners();

    try {
      final result = await operation();
      if (operationId != _operationSequence) {
        return result;
      }

      _order = result;
      _status = OrdersControllerStatus.success;
      notifyListeners();
      return result;
    } on OrdersApiException catch (exception) {
      if (operationId != _operationSequence) {
        return null;
      }

      _error = exception;
      _status = OrdersControllerStatus.failure;
      notifyListeners();
      return null;
    } catch (exception) {
      if (operationId != _operationSequence) {
        return null;
      }

      _unexpectedError = exception;
      _status = OrdersControllerStatus.failure;
      notifyListeners();
      return null;
    }
  }

  Future<Order?> _failLocally(OrdersApiException exception) {
    _operationSequence++;
    _error = exception;
    _unexpectedError = null;
    _status = OrdersControllerStatus.failure;
    notifyListeners();
    return Future<Order?>.value();
  }
}
```
