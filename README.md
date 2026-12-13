# Aprovisionamiento de Infraestructura con Terraform para una App Móvil

La aplicación móvil de pedidos requiere una infraestructura robusta y escalable para su funcionamiento. Tu tarea es aprovisionar la infraestructura necesaria utilizando Terraform. La aplicación se ejecuta en un entorno de pruebas de extremo a extremo (e2e) con una matriz de 5 nodos.

## Informacion General

| Campo | Valor |
|-------|-------|
| **Tema** | Infraestructura como codigo para el backend de una app movil |
| **Nivel** | senior-l2 |
| **Tipo** | practical |
| **Tiempo estimado** | 8 horas |

## Fases del Reto

### Fase 0: Configuración del Proyecto

**Objetivo:** Tener el proyecto base del reto funcionando en tu máquina: clonar el repositorio, instalar las herramientas y ejecutar el comando de verificación antes de empezar a practicar.

**Tiempo estimado:** 15-30 minutos

**Instrucciones:**

- Instala las herramientas para ejecutar el proyecto: Flutter/Dart SDK · Terraform 1.5+.
- Clona el repositorio del reto (el enlace viene en la entrega del reto y en la sección "Repositorio del Proyecto" del PDF) y ábrelo en tu IDE.
- Instala las dependencias y ejecuta `(cd infra && terraform init -backend=false && terraform -chdir=modules/api init -backend=false && terraform -chdir=modules/environment init -backend=false && terraform -chdir=modules/persistence init -backend=false && terraform -chdir=modules/registry init -backend=false && terraform validate && terraform -chdir=modules/api validate && terraform -chdir=modules/environment validate && terraform -chdir=modules/persistence validate && terraform -chdir=modules/registry validate) && (cd client && flutter pub get && flutter analyze)` en la raíz del repositorio.
- Si el comando falla, revisa el mensaje: puede deberse a bloques de práctica (`TODO(reto)`) todavía vacíos; el resto del repositorio no debería romperlo.
- Ubica los archivos de práctica: son los que contienen `TODO(reto)` (búscalos en el repositorio). Lee el README.md y el AGENTS.md antes de empezar.

**Entregable:** Ejecuta `(cd infra && terraform init -backend=false && terraform -chdir=modules/api init -backend=false && terraform -chdir=modules/environment init -backend=false && terraform -chdir=modules/persistence init -backend=false && terraform -chdir=modules/registry init -backend=false && terraform validate && terraform -chdir=modules/api validate && terraform -chdir=modules/environment validate && terraform -chdir=modules/persistence validate && terraform -chdir=modules/registry validate) && (cd client && flutter pub get && flutter analyze)`; debe terminar sin errores. Si falla, revisa el mensaje antes de tocar código.

<details>
<summary>Pistas de conocimiento</summary>

- Los archivos con `TODO(reto)` son el ejercicio: el resto del repositorio ya está resuelto y no hace falta tocarlo.
- Si el comando de verificación falla, revisa la versión de las herramientas instaladas antes de modificar código.
- AGENTS.md describe el reto, el comando de verificación y las reglas del repositorio.

</details>

### Fase 1: Configuración Inicial de Terraform

**Objetivo:** Configurar el entorno de Terraform para el aprovisionamiento de la infraestructura.

**Tiempo estimado:** 2 horas

**Instrucciones:**

- Convierte la preparación inicial en la pieza p1, con un único recurso propietario de la configuración y sin limitarla a crear archivos o declarar variables.
- Define las variables service_name, environment y api_port con validaciones para ambientes soportados, nombres no vacíos y puertos dentro del rango permitido.
- Verifica el comportamiento mediante terraform test en modo plan, comprobando tanto la configuración resultante como el rechazo de valores inválidos.

**Entregable:** Una pieza de infraestructura terraform_data.environment_config que materializa y valida la configuración compartida del entorno, acompañada de su prueba de aceptación.

<details>
<summary>Pistas de conocimiento</summary>

- Revisa la documentación de Terraform para entender cómo definir variables y recursos.
- Utiliza Terraform para crear y gestionar la infraestructura.

</details>

### Fase 2: Aprovisionamiento de Recursos

**Objetivo:** Aprovisionar los recursos de infraestructura necesarios para la aplicación móvil.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Implementa p2 y p3 como recursos independientes, cada uno en su propio archivo dentro del módulo de infraestructura.
- Mantén fuera de las piezas los modelos y contratos de variables compartidos; cada recurso debe ser el único propietario de su dirección y configuración.
- Comprueba los planes con un proveedor de AWS simulado, incluyendo los mecanismos de seguridad de producción y el rechazo de nombres inválidos.

**Entregable:** Dos piezas de infraestructura verificables: la tabla de pedidos y el repositorio privado de imágenes de la API, cada una con sus reglas de configuración y seguridad.

<details>
<summary>Pistas de conocimiento</summary>

- Revisa la documentación de Terraform para entender cómo aprovisionar diferentes tipos de recursos.
- Utiliza Terraform para crear y gestionar la infraestructura.

</details>

### Fase 3: Despliegue de la API

**Objetivo:** Desplegar la API de la aplicación móvil en la infraestructura aprovisionada.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Reancora el despliegue en p4, validando la procedencia de la imagen, la configuración de ejecución y la vinculación con la tabla de pedidos.
- Implementa p5 como adaptador de salida Flutter con un cliente HTTP inyectado, sin acoplar la lógica de mapeo a widgets ni a red real.
- Verifica el plan de despliegue con proveedor simulado y el adaptador con respuestas HTTP controladas, incluyendo recursos inexistentes, tiempos de espera y payloads inválidos.

**Entregable:** Una función Lambda basada en imagen que despliega la API y un adaptador Flutter que consume el contrato HTTP de pedidos, ambos verificados de forma aislada.

<details>
<summary>Pistas de conocimiento</summary>

- Revisa la documentación de Terraform para entender cómo desplegar aplicaciones en la infraestructura.
- Utiliza Terraform para crear y gestionar la infraestructura.

</details>

## Dimensiones Evaluadas

- **queEs**: ¿Qué es Terraform y para qué se utiliza en este reto?
- **paraQueSirve**: ¿Para qué sirve aprovisionar la infraestructura con Terraform en este contexto?
- **comoSeUsa**: ¿Cómo se utiliza Terraform para aprovisionar los recursos de infraestructura?
- **queDecisionesImplica**: ¿Qué decisiones implica el aprovisionamiento de la infraestructura con Terraform?

## Criterios de Evaluacion

- Configuración inicial de Terraform con variables definidas.
- Recursos de infraestructura aprovisionados y configurados.
- API de la aplicación móvil desplegada y funcionando.

## Mapa de fases

La **Fase 0** es clonar el repositorio, instalar dependencias y correr las pruebas de aceptacion: todas fallan porque la logica de cada pieza esta pendiente.

| Fase | Pieza (skill) | Archivo:simbolo | Criterios | Prueba | Comando |
|------|---------------|-----------------|-----------|--------|---------|
| f1 — Configuración Inicial de Terraform | Diseño de configuración de Terraform validable y comprobable | `infra/modules/environment/environment_config.tf:terraform_data.environment_config` | La configuración de desarrollo y producción queda materializada en un recurso de Terraform con valores observables.; Un ambiente no soportado o un puerto fuera de rango impide crear el plan y señala la variable inválida.; La prueba de aceptación se ejecuta sin credenciales ni recursos de nube. | `infra/tests/acceptance/f1.tftest.hcl` | `cd infra && terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f1.tftest.hcl` |
| f2 — Aprovisionamiento de Recursos | Modelado seguro de persistencia con Terraform | `infra/modules/persistence/orders_table.tf:aws_dynamodb_table.orders` | El plan contiene una tabla de pedidos bajo demanda, cifrada y con order_id como clave de partición.; El plan contiene un repositorio privado de imágenes con etiquetas inmutables y escaneo al subir.; Producción activa recuperación a un punto en el tiempo, protección contra borrado y prohibición de force_delete.; Los nombres vacíos o fuera del espacio de nombres del servicio se rechazan antes de aprovisionar. | `infra/tests/acceptance/f2.tftest.hcl` | `cd infra && terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Aprovisionamiento de Recursos | Aprovisionamiento seguro de artefactos de despliegue | `infra/modules/registry/api_repository.tf:aws_ecr_repository.api` | El plan contiene una tabla de pedidos bajo demanda, cifrada y con order_id como clave de partición.; El plan contiene un repositorio privado de imágenes con etiquetas inmutables y escaneo al subir.; Producción activa recuperación a un punto en el tiempo, protección contra borrado y prohibición de force_delete.; Los nombres vacíos o fuera del espacio de nombres del servicio se rechazan antes de aprovisionar. | `infra/tests/acceptance/f2.tftest.hcl` | `cd infra && terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f3 — Despliegue de la API | Despliegue verificable de una API basada en contenedor | `infra/modules/api/api_lambda.tf:aws_lambda_function.api` | El plan despliega una función Lambda de tipo Image con la imagen, el rol y el nombre de ambiente configurados.; La función recibe el ambiente, el puerto y el nombre de la tabla de pedidos como configuración de ejecución.; Una imagen externa al repositorio confiable o una vinculación vacía con la tabla impide el despliegue.; El adaptador Flutter crea y consulta pedidos mediante HTTP y traduce respuestas exitosas a modelos de dominio.; Las respuestas 404, los tiempos de espera y los payloads malformados producen errores de aplicación diferenciados. | `infra/tests/acceptance/f3.tftest.hcl` | `cd infra && terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |
| f3 — Despliegue de la API | Integración HTTP y mapeo de errores en Flutter | `client/lib/src/data/orders_api_client.dart:OrdersApiClient` | El plan despliega una función Lambda de tipo Image con la imagen, el rol y el nombre de ambiente configurados.; La función recibe el ambiente, el puerto y el nombre de la tabla de pedidos como configuración de ejecución.; Una imagen externa al repositorio confiable o una vinculación vacía con la tabla impide el despliegue.; El adaptador Flutter crea y consulta pedidos mediante HTTP y traduce respuestas exitosas a modelos de dominio.; Las respuestas 404, los tiempos de espera y los payloads malformados producen errores de aplicación diferenciados. | `client/test/acceptance/f3_test.dart` | `cd client && flutter test test/acceptance/f3_test.dart` |

## Pruebas de aceptacion

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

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

## Verificacion

El proyecto esta listo para trabajar cuando este comando corre sin errores:

```bash
(cd infra && terraform init -backend=false && terraform -chdir=modules/api init -backend=false && terraform -chdir=modules/environment init -backend=false && terraform -chdir=modules/persistence init -backend=false && terraform -chdir=modules/registry init -backend=false && terraform validate && terraform -chdir=modules/api validate && terraform -chdir=modules/environment validate && terraform -chdir=modules/persistence validate && terraform -chdir=modules/registry validate) && (cd client && flutter pub get && flutter analyze)
```

---

*Reto generado automaticamente por Challenge Generator - Pragma*
