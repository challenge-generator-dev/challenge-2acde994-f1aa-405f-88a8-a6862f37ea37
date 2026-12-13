# AGENTS.md

Instrucciones para el agente de IA que abra este repositorio (Claude Code, Cursor, Codex, Copilot, Gemini). Se cargan solas: no hay que pegar nada en ningun chat.

## Que es este repositorio

Es el codigo base de un reto de aprendizaje de Pragma: **Aprovisionamiento de Infraestructura con Terraform para una App Móvil**.

| | |
|---|---|
| Tema | Infraestructura como codigo para el backend de una app movil |
| Nivel | senior-l2 |
| Chapter | Móvil |
| Especialidad | Terraform (AWS) |
| Stack | HCL / Terraform con AWS Provider |
| Patron arquitectonico | Composicion modular por capacidad con modulos de entorno, persistencia, registro y API; ambiente e2e aislado, contratos de entrada validados y verificacion mediante plan sin credenciales. |
| Tiempo estimado | 8 horas |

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

## Receta del stack

Esqueleto obligatorio:

- `main.tf con los recursos`
- `variables.tf con las variables (sin default)`
- `outputs.tf con los valores expuestos`
- `versions.tf con required_version y required_providers`
- `environments/dev/terraform.tfvars con los valores`
- `README.md con la topologia y como validar (init -backend=false, validate)`

Trampas conocidas:

- NUNCA incluyas `apply`, `destroy` ni `deploy` (terraform apply/destroy, cdk deploy/destroy, sam deploy, aws cloudformation deploy) en README, scripts ni instrucciones: el reto se valida y se revisa, no se despliega.
- Cero credenciales hardcodeadas: nada de claves `AKIA...`, `aws_secret_access_key` ni `secret_key` literales. La autenticacion la resuelve el entorno del candidato (perfil o variables de entorno), nunca el codigo.
- Sin backend remoto real: nada de `backend "s3"` con un bucket concreto. Usa estado local (`backend "local"`) o no declares backend; la verificacion corre con `init -backend=false`.
- `versions.tf` declara `required_version` como RANGO (`>= 1.5`) y `required_providers` con `source = "hashicorp/aws"` y `version = "~> 5.0"` (una version que exista); nunca versiones exactas.
- Las variables de `variables.tf` NO llevan `default`: todos los valores van en `environments/dev/terraform.tfvars`.
- Para leer recursos que ya existen usa data sources (`aws_kms_key`, `aws_iam_role`, `aws_dynamodb_table`...) por nombre o alias, nunca `terraform_remote_state`.
- HCL NO hace cortocircuito en `||` ni en `&&`: evalua los dos lados siempre. `var.x == null || length(trimspace(var.x)) > 0` FALLA con `x` en null (`trimspace(null)`). Protege el valor con `try(...)` (p. ej. `try(trimspace(var.x), "")`) o un condicional ternario (NO `coalesce(var.x, "")`: falla con null): `var.x == null ? true : length(trimspace(var.x)) > 0`.
- El codigo tiene que pasar `terraform fmt -check`: indentacion de 2 espacios y `=` alineados dentro de cada bloque.

## Tu tarea

Dejar este proyecto en estado **verificable**: que el comando de verificacion corra sin errores. Escribi los archivos en disco, en este repositorio. No generes ZIPs ni archivos adjuntos.

En orden:

1. Segui el orden de arranque del mapa de componentes (infraestructura local primero) y corre `(cd infra && terraform init -backend=false && terraform -chdir=modules/api init -backend=false && terraform -chdir=modules/environment init -backend=false && terraform -chdir=modules/persistence init -backend=false && terraform -chdir=modules/registry init -backend=false && terraform validate && terraform -chdir=modules/api validate && terraform -chdir=modules/environment validate && terraform -chdir=modules/persistence validate && terraform -chdir=modules/registry validate) && (cd client && flutter pub get && flutter analyze)` desde la raiz: mira que falla.
2. Completa lo que falte de la lista de abajo: manifiesto de dependencias, punto de entrada, capa de interfaz y las capas del patron declarado.
3. Arregla SOLO los errores que impiden compilar o arrancar.
4. Volve a correr `(cd infra && terraform init -backend=false && terraform -chdir=modules/api init -backend=false && terraform -chdir=modules/environment init -backend=false && terraform -chdir=modules/persistence init -backend=false && terraform -chdir=modules/registry init -backend=false && terraform validate && terraform -chdir=modules/api validate && terraform -chdir=modules/environment validate && terraform -chdir=modules/persistence validate && terraform -chdir=modules/registry validate) && (cd client && flutter pub get && flutter analyze)` hasta que pase.
5. Pará ahí.

## Regla dura: las fases son trabajo del humano

**PROHIBIDO implementar los entregables de las fases.** El valor del reto esta en que la persona los resuelva. Tu trabajo es que tenga un proyecto que arranca; el hueco pedagogico se queda como esta.

No resuelvas nada de esto:

- **Fase 1 — Configuración Inicial de Terraform**: Una pieza de infraestructura terraform_data.environment_config que materializa y valida la configuración compartida del entorno, acompañada de su prueba de aceptación.
- **Fase 2 — Aprovisionamiento de Recursos**: Dos piezas de infraestructura verificables: la tabla de pedidos y el repositorio privado de imágenes de la API, cada una con sus reglas de configuración y seguridad.
- **Fase 3 — Despliegue de la API**: Una función Lambda basada en imagen que despliega la API y un adaptador Flutter que consume el contrato HTTP de pedidos, ambos verificados de forma aislada.

Distincion operativa:

- **Arreglar** (si): import faltante, tipo que no existe, dependencia sin declarar, error de sintaxis, archivo referenciado que no existe.
- **No tocar** (no): logica de negocio incompleta, validaciones ausentes, secretos hardcodeados, APIs deprecadas que funcionan, concurrencia insegura, patrones mejorables. Eso es lo que la persona tiene que encontrar.

## Superficie de practica (NO completes)

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs. No toques la logica que el reto pide completar.

- [ ] `infra/modules/environment/environment_config.tf` — La pieza p1 (Diseño de configuración de Terraform validable y comprobable, fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `infra/modules/persistence/orders_table.tf` — La pieza p2 (Modelado seguro de persistencia con Terraform, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `infra/modules/registry/api_repository.tf` — La pieza p3 (Aprovisionamiento seguro de artefactos de despliegue, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `infra/modules/api/api_lambda.tf` — La pieza p4 (Despliegue verificable de una API basada en contenedor, fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `client/lib/src/data/orders_api_client.dart` — La pieza p5 (Integración HTTP y mapeo de errores en Flutter, fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `client/lib/src/data/orders_gateway_adapter.dart` — absorbida: fuga de la pieza p5
- [ ] `client/lib/src/presentation/orders_controller.dart` — absorbida: fuga de la pieza p5

## Mapa de fases

La **Fase 0** es clonar el repositorio, instalar dependencias y correr las pruebas de aceptacion: todas fallan porque la logica de cada pieza esta pendiente.

| Fase | Pieza (skill) | Archivo:simbolo | Criterios | Prueba | Comando |
|------|---------------|-----------------|-----------|--------|---------|
| f1 — Configuración Inicial de Terraform | Diseño de configuración de Terraform validable y comprobable | `infra/modules/environment/environment_config.tf:terraform_data.environment_config` | La configuración de desarrollo y producción queda materializada en un recurso de Terraform con valores observables.; Un ambiente no soportado o un puerto fuera de rango impide crear el plan y señala la variable inválida.; La prueba de aceptación se ejecuta sin credenciales ni recursos de nube. | `infra/tests/acceptance/f1.tftest.hcl` | `cd infra && terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f1.tftest.hcl` |
| f2 — Aprovisionamiento de Recursos | Modelado seguro de persistencia con Terraform | `infra/modules/persistence/orders_table.tf:aws_dynamodb_table.orders` | El plan contiene una tabla de pedidos bajo demanda, cifrada y con order_id como clave de partición.; El plan contiene un repositorio privado de imágenes con etiquetas inmutables y escaneo al subir.; Producción activa recuperación a un punto en el tiempo, protección contra borrado y prohibición de force_delete.; Los nombres vacíos o fuera del espacio de nombres del servicio se rechazan antes de aprovisionar. | `infra/tests/acceptance/f2.tftest.hcl` | `cd infra && terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Aprovisionamiento de Recursos | Aprovisionamiento seguro de artefactos de despliegue | `infra/modules/registry/api_repository.tf:aws_ecr_repository.api` | El plan contiene una tabla de pedidos bajo demanda, cifrada y con order_id como clave de partición.; El plan contiene un repositorio privado de imágenes con etiquetas inmutables y escaneo al subir.; Producción activa recuperación a un punto en el tiempo, protección contra borrado y prohibición de force_delete.; Los nombres vacíos o fuera del espacio de nombres del servicio se rechazan antes de aprovisionar. | `infra/tests/acceptance/f2.tftest.hcl` | `cd infra && terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f3 — Despliegue de la API | Despliegue verificable de una API basada en contenedor | `infra/modules/api/api_lambda.tf:aws_lambda_function.api` | El plan despliega una función Lambda de tipo Image con la imagen, el rol y el nombre de ambiente configurados.; La función recibe el ambiente, el puerto y el nombre de la tabla de pedidos como configuración de ejecución.; Una imagen externa al repositorio confiable o una vinculación vacía con la tabla impide el despliegue.; El adaptador Flutter crea y consulta pedidos mediante HTTP y traduce respuestas exitosas a modelos de dominio.; Las respuestas 404, los tiempos de espera y los payloads malformados producen errores de aplicación diferenciados. | `infra/tests/acceptance/f3.tftest.hcl` | `cd infra && terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |
| f3 — Despliegue de la API | Integración HTTP y mapeo de errores en Flutter | `client/lib/src/data/orders_api_client.dart:OrdersApiClient` | El plan despliega una función Lambda de tipo Image con la imagen, el rol y el nombre de ambiente configurados.; La función recibe el ambiente, el puerto y el nombre de la tabla de pedidos como configuración de ejecución.; Una imagen externa al repositorio confiable o una vinculación vacía con la tabla impide el despliegue.; El adaptador Flutter crea y consulta pedidos mediante HTTP y traduce respuestas exitosas a modelos de dominio.; Las respuestas 404, los tiempos de espera y los payloads malformados producen errores de aplicación diferenciados. | `client/test/acceptance/f3_test.dart` | `cd client && flutter test test/acceptance/f3_test.dart` |

## Pruebas de aceptacion y ubicacion de la logica

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

La logica de cada pieza va en su archivo; no la muevas a otro.

## Lo que falta y tenes que completar

Referencias no verificadas para: .dart, .hcl. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando. Corre el comando de verificacion para encontrarlas.

### Presentes (36)

- `infra/versions.tf`
- `infra/providers.tf`
- `infra/variables.tf`
- `infra/modules/environment/outputs.tf`
- `infra/modules/persistence/outputs.tf`
- `infra/modules/environment/environment_config.tf`
- `infra/modules/persistence/orders_table.tf`
- `infra/modules/registry/api_repository.tf`
- `infra/modules/api/api_lambda.tf`
- `infra/tests/acceptance/f1.tftest.hcl`
- `infra/tests/acceptance/f2.tftest.hcl`
- `infra/tests/acceptance/f3.tftest.hcl`
- `infra/modules/registry/outputs.tf`
- `infra/modules/environment/variables.tf`
- `infra/modules/persistence/variables.tf`
- `infra/modules/registry/variables.tf`
- `infra/modules/api/variables.tf`
- `infra/modules/api/api_function_url.tf`
- `infra/modules/api/outputs.tf`
- `infra/README.md`
- `infra/environments/e2e/terraform.tfvars`
- `infra/main.tf`
- `infra/outputs.tf`
- `client/android/app/src/main/AndroidManifest.xml`
- `client/lib/main.dart`
- `client/pubspec.yaml`
- `client/analysis_options.yaml`
- `client/lib/src/core/http_client.dart`
- `client/lib/src/domain/order.dart`
- `client/lib/src/domain/create_order_request.dart`
- `client/lib/src/domain/orders_api_exception.dart`
- `client/lib/src/domain/orders_gateway.dart`
- `client/lib/src/data/orders_api_client.dart`
- `client/test/acceptance/f3_test.dart`
- `client/lib/src/data/orders_gateway_adapter.dart`
- `client/lib/src/presentation/orders_controller.dart`

### Capas del patron declarado

Son las capas que la propuesta arquitectonica plantea, marcadas segun existan hoy en el repo. Orientan donde poner el codigo nuevo; no son una condicion para compilar.

- `infra` (presente)
- `infra/.` (ausente)
- `infra/environments/e2e` (presente)
- `infra/modules/environment` (presente)
- `infra/modules/persistence` (presente)
- `infra/modules/registry` (presente)
- `infra/modules/api` (presente)
- `client` (presente)
- `client/lib/src/config` (ausente)
- `client/lib/src/core` (presente)
- `client/lib/src/domain` (presente)
- `client/lib/src/data` (presente)
- `client/lib/src/presentation` (presente)
- `client/test` (presente)

## Verificacion

```bash
(cd infra && terraform init -backend=false && terraform -chdir=modules/api init -backend=false && terraform -chdir=modules/environment init -backend=false && terraform -chdir=modules/persistence init -backend=false && terraform -chdir=modules/registry init -backend=false && terraform validate && terraform -chdir=modules/api validate && terraform -chdir=modules/environment validate && terraform -chdir=modules/persistence validate && terraform -chdir=modules/registry validate) && (cd client && flutter pub get && flutter analyze)
```

El comando tiene que pasar SIN implementar los archivos de la superficie de practica: solo andamiaje.

Ese comando pasando es la definicion de "terminado" para vos.

## Convenciones que tenes que respetar

- Un solo ecosistema: no declares librerias de otro lenguaje ni mezcles gestores de paquetes.
- Toda libreria que uses tiene que estar declarada en el manifiesto de dependencias.
- Todo import declarado tiene que usarse; todo tipo usado tiene que existir o venir de una dependencia declarada.
- Cada componente vive en su carpeta: instala y compila dentro de ella, y no muevas archivos entre componentes.
- Respeta los contratos entre componentes (endpoints, topics) tal como estan declarados en el mapa de componentes.
- El patron es **Composicion modular por capacidad con modulos de entorno, persistencia, registro y API; ambiente e2e aislado, contratos de entrada validados y verificacion mediante plan sin credenciales.**: los contratos (interfaces, puertos) los define la capa interna y los implementa la externa, nunca al revés.
- Los archivos que crees llevan implementacion real, no stubs: sin `TODO`, sin cuerpos vacios, sin `// getters y setters`.

## Contexto del candidato

Sirve para calibrar el nivel del codigo, no para resolver las fases.

- Perfil: Chapter Movil, Especialidad Desarrollador, Tecnología Flutter, Senior L2
- Brecha que el reto ataca: Aprovisionar infraestructura con Terraform para la app movil (corrida e2e matriz-5)
- Mision: Desplegar la API de la app de pedidos

---

*Generado por Challenge Generator — Pragma. `README.md` tiene el enunciado completo del reto para la persona. `PROMPT_MEJORA.md` es la variante para pegar en un chat, si se prefiere ese flujo.*
