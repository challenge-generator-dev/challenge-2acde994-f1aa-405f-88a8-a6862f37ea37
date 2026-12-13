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