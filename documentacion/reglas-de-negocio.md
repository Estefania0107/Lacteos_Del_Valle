
# Reglas de negocio – TID-A1 y TID-A2

## Lácteos del Valle S.A.S.

**Institución:** Institución Universitaria Antonio José Camacho  
**Programa:** Especialización en Gestión de Bases de Datos  
**Asignatura:** Modelado y Construcción de Bases de Datos Relacionales  
**Docente:** Paola Andrea Bedoya Toro  
**Grupo:** 5  
**Periodo académico:** 2026-2027  
**Versión:** 1.2  
**Fecha de actualización:** 7 de diciembre de 2026  
**Estado:** Propuesta actualizada conforme a la retroalimentación docente y al análisis de normalización hasta tercera forma normal, pendiente de validación definitiva.

### Integrantes

- Estefanía Garcés Mejía.
- María Catalina Dinas Mina.
- Handryk Ferney Riascos Mosquera.

---

## 1. Introducción

El presente documento establece las reglas del negocio necesarias para representar los procesos productivos, administrativos y comerciales de Lácteos del Valle S.A.S.

Estas reglas se fundamentan en el documento de requerimientos, las observaciones realizadas por la docente durante la socialización del modelo entidad-relación del grupo 5 y los resultados obtenidos durante el desarrollo de la actividad TID-A2.

Su finalidad es establecer las condiciones, restricciones, relaciones y cardinalidades que orientan la construcción del modelo entidad-relación corregido y su transformación al esquema relacional normalizado.

La presente versión incorpora los resultados del análisis de dependencias funcionales, anomalías de inserción, actualización y eliminación, normalización hasta tercera forma normal y definición de criterios de integridad y calidad de los datos.

Se mantienen diferenciadas las reglas documentadas y las decisiones de diseño que requieren validación antes de la implementación definitiva.

## 2. Objetivos

### 2.1. Objetivo general

Definir y justificar las reglas del negocio de Lácteos del Valle S.A.S., garantizando la coherencia entre los requerimientos, las entidades, los atributos, las relaciones, las dependencias funcionales y las restricciones del esquema relacional normalizado.

### 2.2. Objetivos específicos

- Identificar las condiciones operativas de los procesos empresariales.
- Establecer las relaciones y cardinalidades entre las entidades.
- Definir las restricciones de integridad de los datos.
- Garantizar la trazabilidad de la materia prima y los productos terminados.
- Incorporar las decisiones derivadas del análisis de normalización.
- Establecer las condiciones de unicidad de los registros.
- Identificar las reglas que requieren validaciones entre diferentes relaciones.
- Mantener la coherencia entre los documentos del proyecto.
- Documentar las decisiones pendientes de validación.

## 3. Convenciones de cardinalidad

Para representar las relaciones entre entidades se utilizarán las siguientes cardinalidades:

| Cardinalidad | Descripción |
|---|---|
| 0..1 | Cero o una ocurrencia. |
| 1..1 | Exactamente una ocurrencia. |
| 0..N | Cero o muchas ocurrencias. |
| 1..N | Una o muchas ocurrencias. |
| 1:N | Relación de uno a muchos. |
| N:M | Relación de muchos a muchos. |
| 1:1 | Relación de uno a uno. |
| 1:0..1 | Relación de uno a uno con participación opcional. |

Los nombres de las entidades y atributos utilizarán la convención snake_case, de acuerdo con las correcciones realizadas al documento de requerimientos.

### 3.1. Convenciones de integridad

| Convención | Significado |
|---|---|
| PK | Clave primaria. |
| FK | Clave foránea. |
| UQ | Restricción de unicidad. |
| NN | Campo obligatorio que no admite valores nulos. |
| NULL | Campo opcional. |
| CHECK | Restricción de dominio. |
| 1FN | Primera forma normal. |
| 2FN | Segunda forma normal. |
| 3FN | Tercera forma normal. |

## 4. Reglas del negocio

### 4.1. Gestión de productores y fincas

| Código | Regla del negocio |
|---|---|
| RN-01 | Cada productor debe contar con un identificador único. |
| RN-02 | Un productor puede estar asociado a una o varias fincas, según la propuesta de diseño. |
| RN-03 | Una finca puede tener uno o varios productores asociados. |
| RN-04 | La relación entre productores y fincas se registra mediante la entidad finca_productor. |
| RN-05 | Cada finca debe contar con un administrador responsable. |
| RN-06 | No todos los productores asociados a una finca desempeñan funciones administrativas. |
| RN-07 | Como propuesta de diseño, cada finca tendrá un único administrador seleccionado entre sus productores asociados, identificado mediante el atributo es_administrador. |
| RN-08 | Toda recepción de leche debe identificar la finca y el productor de origen. |
| RN-09 | El productor registrado en una recepción debe estar asociado a la finca de procedencia. |

**Justificación:**

La relación entre productores y fincas se establece como muchos a muchos, permitiendo representar diferentes formas de organización productiva.

La entidad finca_productor permite identificar las asociaciones existentes y diferenciar al productor encargado de administrar la finca.

La combinación de id_finca e id_productor constituye una clave primaria compuesta.

Esta combinación evita registrar varias veces la misma asociación.

La relación recepcion_leche incorpora una clave foránea compuesta hacia finca_productor para garantizar que el productor registrado pertenezca a la finca correspondiente.

La propuesta de establecer un único administrador por finca deberá validarse con los integrantes del grupo.

### 4.2. Gestión de centros de acopio y tanques

| Código | Regla del negocio |
|---|---|
| RN-10 | Cada centro de acopio debe contar con un identificador único. |
| RN-11 | Un centro de acopio puede tener varios tanques de almacenamiento. |
| RN-12 | Cada tanque pertenece a un único centro de acopio. |
| RN-13 | Cada tanque debe contar con un código único, capacidad máxima y estado operativo. |
| RN-14 | La capacidad máxima de un tanque debe ser mayor que cero. |
| RN-15 | La cantidad de leche almacenada simultáneamente no puede superar la capacidad máxima del tanque. |
| RN-16 | Los tanques fuera de servicio no pueden recibir nuevas cantidades de leche. |

**Justificación:**

La relación entre centro_acopio y tanque es de uno a muchos, debido a que un centro puede disponer de varios tanques, mientras que cada tanque pertenece a un único centro.

La información descriptiva del centro de acopio se conserva en su propia relación, evitando repetirla en los registros de los tanques.

El código del tanque constituye una clave candidata alternativa bajo la restricción de unicidad establecida.

Deberá validarse si la capacidad de almacenamiento del centro representa un límite operativo independiente o un valor derivado de las capacidades de sus tanques.

### 4.3. Recepción y almacenamiento de leche

| Código | Regla del negocio |
|---|---|
| RN-17 | Cada recepción de leche debe contar con un identificador único. |
| RN-18 | Cada recepción debe registrar el productor, finca, centro de acopio, fecha, hora, cantidad, temperatura y estado. |
| RN-19 | Cada recepción debe registrar el número de acta correspondiente. |
| RN-20 | La cantidad de leche recibida debe ser mayor que cero. |
| RN-21 | Una recepción de leche puede distribuirse entre uno o varios tanques. |
| RN-22 | Un tanque puede almacenar cantidades procedentes de diferentes recepciones. |
| RN-23 | La relación entre recepcion_leche y tanque se representa mediante la entidad almacenamiento. |
| RN-24 | Cada registro de almacenamiento debe identificar la recepción, el tanque, la cantidad y la fecha y hora de ingreso. |
| RN-25 | La fecha y hora de salida se registra cuando finaliza la permanencia de la cantidad de leche correspondiente en el tanque. |
| RN-26 | La suma de las cantidades distribuidas inicialmente entre los tanques no puede superar la cantidad de leche recibida. |
| RN-27 | El tanque utilizado debe pertenecer al centro de acopio asociado a la recepción. |
| RN-28 | La fecha y hora de salida no puede ser anterior a la fecha y hora de ingreso. |

**Justificación:**

Una recepción no necesariamente se almacena en un único tanque, debido a que su distribución depende de la capacidad disponible.

Por esta razón, se incorpora la entidad almacenamiento, que permite resolver la relación de muchos a muchos entre las recepciones y los tanques.

Esta entidad también facilita la integración futura con los datos de monitoreo ambiental y la trazabilidad de la materia prima.

La separación entre recepcion_leche y almacenamiento evita repetir la información general de una recepción por cada tanque utilizado.

Las restricciones relacionadas con las cantidades acumuladas y la capacidad de almacenamiento deberán implementarse mediante controles adicionales y operaciones transaccionales.

La unicidad del número de acta deberá confirmarse antes de establecerlo como clave candidata alternativa.

### 4.4. Control de calidad

| Código | Regla del negocio |
|---|---|
| RN-29 | Cada recepción debe someterse a las pruebas de calidad correspondientes antes de autorizar su utilización en producción. |
| RN-30 | Una recepción puede tener varias pruebas de calidad asociadas. |
| RN-31 | Cada prueba de calidad pertenece a una única recepción. |
| RN-32 | Las pruebas de calidad se clasifican en fisicoquímicas y microbiológicas. |
| RN-33 | Cada prueba debe registrar su tipo, resultado, fecha, hora y estado de aprobación. |
| RN-34 | Cada prueba debe estar asociada a un tipo de prueba previamente registrado. |
| RN-35 | Un tipo de prueba puede utilizarse en múltiples evaluaciones de calidad. |
| RN-36 | Una recepción puede encontrarse pendiente de evaluación, aceptada o rechazada. |
| RN-37 | Toda recepción rechazada debe registrar el motivo del rechazo. |
| RN-38 | La leche rechazada o pendiente de aprobación no puede utilizarse en producción. |
| RN-39 | La aprobación de una recepción debe fundamentarse en el cumplimiento de las pruebas obligatorias. |

**Justificación:**

La entidad prueba_calidad permite almacenar los resultados obtenidos durante las evaluaciones realizadas a la materia prima.

La entidad tipo_prueba permite clasificar las pruebas y evitar la repetición innecesaria de sus características.

Como ejemplos de pruebas fisicoquímicas se consideran:

- Medición del pH.
- Medición de la acidez.
- Determinación del contenido de grasa.
- Medición de la densidad.

Como ejemplos de pruebas microbiológicas se consideran:

- Recuento bacteriano.
- Recuento de microorganismos indicadores de contaminación.

Los parámetros y límites de aceptación deberán definirse y validarse posteriormente.

El estado de aprobación se conserva como información histórica de la evaluación.

Durante el análisis de dependencias funcionales se identificó la necesidad de validar si el estado de aprobación depende exclusivamente del tipo de prueba y del resultado.

Si esta condición se confirma, deberá revisarse la siguiente dependencia funcional:

```text
(id_tipo_prueba, resultado) → estado_aprobacion
```

Esta revisión permitirá determinar si se requieren modificaciones adicionales para garantizar el cumplimiento de tercera forma normal.

### 4.5. Producción y trazabilidad de lotes

| Código | Regla del negocio |
|---|---|
| RN-40 | Cada lote de producción debe contar con un identificador y código únicos. |
| RN-41 | Cada lote de producción corresponde a un único producto terminado, según la propuesta de diseño. |
| RN-42 | Un producto puede estar asociado a varios lotes de producción. |
| RN-43 | Una recepción de leche aceptada puede utilizarse para generar varios lotes de producción. |
| RN-44 | Un lote de producción puede utilizar leche procedente de uno o varios registros de almacenamiento, según la propuesta de diseño. |
| RN-45 | La relación entre lote_produccion y almacenamiento se representa mediante detalle_lote. |
| RN-46 | Cada detalle de lote debe registrar una cantidad de leche utilizada mayor que cero. |
| RN-47 | La cantidad acumulada de leche utilizada no puede superar la cantidad disponible del registro de almacenamiento. |
| RN-48 | Cada lote debe registrar la fecha de producción, fecha de vencimiento, cantidad producida y estado. |
| RN-49 | La fecha de vencimiento debe ser posterior a la fecha de producción. |
| RN-50 | La cantidad producida debe ser mayor que cero. |
| RN-51 | Cada lote debe conservar la trazabilidad de las recepciones, tanques, productores y fincas de origen. |

**Justificación:**

Una recepción puede distribuirse entre varios tanques y posteriormente utilizarse en diferentes procesos de producción.

La entidad detalle_lote permite identificar las cantidades de materia prima utilizadas y conservar su procedencia.

La leche se considera materia prima proveniente de las fincas, mientras que los productos terminados corresponden a los resultados de los procesos de transformación.

La posibilidad de combinar diferentes recepciones en un mismo lote corresponde a una propuesta que deberá validarse con el grupo.

La combinación de id_lote e id_almacenamiento constituye una clave primaria compuesta.

El atributo cantidad_litros_utilizados depende de la combinación completa de ambos identificadores.

Adicionalmente, deberá validarse si la fecha de vencimiento depende exclusivamente del producto y de la fecha de producción.

Si esta condición se confirma, deberá analizarse la siguiente dependencia funcional:

```text
(id_producto, fecha_produccion) → fecha_vencimiento
```

La fecha de vencimiento se conserva actualmente como característica histórica de cada lote.

### 4.6. Gestión de productos e insumos

| Código | Regla del negocio |
|---|---|
| RN-52 | Cada producto debe contar con un identificador único. |
| RN-53 | Cada producto debe registrar su nombre, categoría, unidad de medida y precio de referencia. La descripción podrá registrarse como información complementaria. |
| RN-54 | Cada insumo debe contar con un identificador único. |
| RN-55 | Un lote de producción puede utilizar varios insumos. |
| RN-56 | Un insumo puede utilizarse en varios lotes de producción. |
| RN-57 | La relación entre lote_produccion e insumo se representa mediante consumo_insumo. |
| RN-58 | Cada registro de consumo debe identificar el lote, el insumo y la cantidad utilizada. |
| RN-59 | La cantidad de insumo utilizada debe ser mayor que cero. |

**Justificación:**

La entidad consumo_insumo permite resolver la relación de muchos a muchos entre los lotes de producción y los insumos utilizados durante su elaboración.

La información descriptiva de los insumos se conserva en su respectivo catálogo, evitando repetirla en cada registro de consumo.

El precio de referencia del producto constituye un valor general que puede diferir del precio acordado en los pedidos y del precio aplicado en las facturas.

Deberá validarse si se permiten varios registros de consumo para una misma combinación de lote e insumo o si estos deben consolidarse en un único registro.

### 4.7. Gestión de inventarios

| Código | Regla del negocio |
|---|---|
| RN-60 | Cada registro de inventario debe estar asociado a un lote de producción. |
| RN-61 | Un lote puede contar con registros de inventario en diferentes ubicaciones, según la propuesta de diseño. |
| RN-62 | Cada combinación de lote y ubicación debe ser única dentro del inventario. |
| RN-63 | La cantidad disponible no puede ser negativa. |
| RN-64 | El inventario debe registrar la fecha y hora de actualización de las existencias. |
| RN-65 | Los productos vencidos no pueden ser despachados a los clientes. |
| RN-66 | Las cantidades despachadas no pueden superar las existencias disponibles. |

**Justificación:**

El control de inventarios por lote y ubicación permite identificar la disponibilidad de productos, controlar sus fechas de vencimiento y garantizar la trazabilidad de las existencias.

La combinación de id_lote y ubicacion constituye una clave candidata alternativa.

Esta condición deberá garantizarse mediante la siguiente restricción:

```sql
UNIQUE (id_lote, ubicacion)
```

Ambos atributos deberán ser obligatorios.

La actualización de las existencias deberá realizarse mediante operaciones transaccionales que eviten cantidades negativas e inconsistencias ocasionadas por operaciones concurrentes.

### 4.8. Gestión de clientes y pedidos

| Código | Regla del negocio |
|---|---|
| RN-67 | Cada cliente debe contar con un identificador único. |
| RN-68 | Un cliente puede realizar varios pedidos. |
| RN-69 | Cada pedido pertenece a un único cliente. |
| RN-70 | Cada pedido confirmado debe contener uno o varios detalles. |
| RN-71 | Cada detalle de pedido pertenece a un único pedido. |
| RN-72 | Cada detalle de pedido debe identificar el lote solicitado, la cantidad y el precio unitario. |
| RN-73 | Un lote de producción puede estar asociado a diferentes detalles de pedido. |
| RN-74 | La cantidad solicitada debe ser mayor que cero. |
| RN-75 | El precio unitario no puede ser negativo. |
| RN-76 | El valor de cada detalle se obtiene multiplicando la cantidad por el precio unitario. |
| RN-77 | El valor total del pedido se obtiene mediante la suma de sus detalles. |

**Justificación:**

La separación entre pedido y detalle_pedido permite representar las diferentes líneas comerciales de una misma solicitud.

Se conserva la asociación directa con el lote, definida en el documento de requerimientos, para facilitar la trazabilidad de los productos solicitados.

Los datos personales del cliente se conservan en la relación cliente y no se repiten en cada pedido.

El precio unitario del detalle corresponde al valor comercial acordado durante la operación.

Los subtotales y totales podrán calcularse mediante consultas o vistas, evitando almacenar valores derivados innecesarios.

Deberá validarse la unicidad de la identificación del cliente y la posibilidad de registrar un mismo lote en varias líneas de un pedido.

### 4.9. Gestión de rutas y entregas

| Código | Regla del negocio |
|---|---|
| RN-78 | Cada ruta debe contar con un identificador único. |
| RN-79 | Las rutas se clasifican en recoleccion y distribucion. |
| RN-80 | Las rutas de recolección se utilizan para transportar la leche desde las fincas hasta los centros de acopio. |
| RN-81 | Las rutas de distribución se utilizan para transportar los productos terminados hacia los clientes. |
| RN-82 | Una ruta de recolección puede estar asociada a varias recepciones. |
| RN-83 | Una recepción que requiera una ruta de transporte registrada debe estar asociada a una ruta de recolección. |
| RN-84 | Una ruta de distribución puede estar asociada a varias entregas. |
| RN-85 | Una entrega que requiera una ruta de transporte registrada debe estar asociada a una ruta de distribución. |
| RN-86 | Un pedido puede generar una o varias entregas, según la propuesta de entregas parciales. |
| RN-87 | Cada entrega pertenece a un único pedido. |
| RN-88 | Cada entrega confirmada debe contener uno o varios detalles de entrega. |
| RN-89 | Cada detalle de entrega debe estar asociado a un detalle del mismo pedido correspondiente a la entrega. |
| RN-90 | La cantidad entregada debe ser mayor que cero. |
| RN-91 | La suma de las cantidades efectivamente entregadas no puede superar la cantidad solicitada en el detalle del pedido. |
| RN-92 | Una entrega debe registrar su estado y la fecha y hora de realización cuando sea confirmada como efectivamente realizada. |

**Justificación:**

La clasificación de las rutas permite diferenciar el transporte de la materia prima del transporte de los productos terminados.

La entidad detalle_entrega permite identificar las cantidades efectivamente entregadas de cada línea del pedido y representar entregas parciales.

La combinación de id_entrega e id_detalle constituye una clave primaria compuesta.

La cantidad entregada depende de ambos identificadores.

La correspondencia entre el pedido asociado a la entrega y el pedido asociado a su detalle deberá garantizarse mediante controles adicionales de integridad.

La asociación con una ruta podrá ser opcional cuando la operación no requiera una ruta registrada.

### 4.10. Gestión de facturación

| Código | Regla del negocio |
|---|---|
| RN-93 | Cada factura debe contar con un identificador y número de factura únicos. |
| RN-94 | Cada factura debe estar asociada a un único pedido. |
| RN-95 | Como propuesta de diseño, un pedido puede generar como máximo una factura. |
| RN-96 | Cada factura emitida debe contener uno o varios detalles de factura. |
| RN-97 | Cada detalle de factura debe estar asociado a un detalle del mismo pedido correspondiente a la factura. |
| RN-98 | Cada detalle de factura debe registrar la cantidad facturada, precio unitario y tasa de impuesto. |
| RN-99 | La cantidad facturada debe ser mayor que cero. |
| RN-100 | La cantidad facturada por cada detalle no puede superar la cantidad solicitada. |
| RN-101 | El precio unitario facturado no puede ser negativo. |
| RN-102 | La tasa de impuesto debe expresarse como una proporción comprendida entre cero y uno. |
| RN-103 | El subtotal se calcula multiplicando la cantidad facturada por el precio unitario. |
| RN-104 | El impuesto se calcula aplicando la tasa correspondiente al subtotal. |
| RN-105 | El total de la factura se obtiene mediante la suma de los subtotales e impuestos de sus detalles. |
| RN-106 | Cada factura debe registrar la fecha y hora de emisión y su estado. |
| RN-107 | Como propuesta derivada de la normalización, cada detalle de pedido podrá aparecer como máximo en una línea de facturación. |

**Justificación:**

La incorporación de factura y detalle_factura responde a las observaciones realizadas por la docente.

Estas entidades permiten representar las operaciones comerciales, conservar los precios aplicados y relacionar la facturación con los pedidos realizados por los clientes.

La restricción de una factura por pedido corresponde a una propuesta pendiente de validación.

Durante el análisis de tercera forma normal se identificó la siguiente dependencia funcional:

```text
id_detalle → id_factura
```

Esta dependencia se presenta bajo las siguientes condiciones:

- Cada detalle pertenece a un único pedido.
- Cada pedido puede generar como máximo una factura.
- Cada detalle facturado debe pertenecer al pedido asociado a la factura.

Si un mismo detalle de pedido puede aparecer en varias líneas de facturación, id_detalle no constituye necesariamente una superclave de detalle_factura.

Esta situación puede generar un incumplimiento de tercera forma normal.

Para resolver la dependencia identificada se propone establecer una única línea de facturación por cada detalle de pedido.

La restricción correspondiente es:

```sql
UNIQUE (id_detalle)
```

El atributo id_detalle deberá conservar su condición de obligatoriedad mediante NOT NULL.

Con esta modificación se establece id_detalle como clave candidata alternativa de detalle_factura.

La cardinalidad propuesta entre detalle_pedido y detalle_factura pasa de uno a muchos a uno a cero o uno.

Esta decisión no modifica la cantidad de entidades, claves primarias ni claves foráneas del esquema relacional.

La propuesta deberá revisarse si la organización requiere múltiples líneas de facturación por detalle de pedido o varias facturas por pedido.

### 4.11. Reglas complementarias derivadas del esquema relacional

| Código | Regla del negocio |
|---|---|
| RN-108 | El documento de identificación de cada productor debe ser obligatorio y único. |
| RN-109 | La combinación de finca y productor debe ser única en finca_productor. |
| RN-110 | La combinación de lote y almacenamiento debe ser única en detalle_lote. |
| RN-111 | La combinación de entrega y detalle de pedido debe ser única en detalle_entrega. |
| RN-112 | Los lotes de producción definitivos deben contar con al menos un registro de materia prima utilizada. |
| RN-113 | Las cantidades registradas en almacenamiento deben ser mayores que cero. |
| RN-114 | El precio de referencia de un producto no puede ser negativo. |
| RN-115 | La capacidad de almacenamiento declarada de un centro de acopio debe ser mayor que cero. |
| RN-116 | La capacidad de producción de una finca debe ser mayor que cero cuando se registre. |
| RN-117 | Los atributos de estado deben utilizar valores pertenecientes a los catálogos autorizados de cada proceso. |
| RN-118 | Las operaciones que afecten simultáneamente diferentes registros o relaciones deben ejecutarse mediante mecanismos que garanticen su consistencia transaccional. |

**Justificación:**

Las reglas complementarias consolidan restricciones que ya se encuentran representadas en el esquema relacional, las dependencias funcionales y el documento de integridad y calidad.

Su incorporación permite mantener la trazabilidad entre las reglas del negocio y las restricciones técnicas propuestas.

Estas reglas no representan nuevas entidades ni cambios en la estructura general del proyecto.

Los catálogos definitivos de estados y los mecanismos de implementación deberán establecerse en las siguientes etapas.

## 5. Relaciones y cardinalidades

La siguiente matriz establece las relaciones propuestas entre las entidades del modelo corregido y normalizado.

Las columnas de cardinalidad indican cuántas ocurrencias de la entidad correspondiente pueden asociarse a una ocurrencia de la otra entidad.

| Entidad A | Verbo | Entidad B | Cantidad de A por B | Cantidad de B por A | Relación |
|---|---|---|---|---|---|
| productor | participa en | finca_productor | 1..1 | 0..N | 1:N |
| finca | tiene | finca_productor | 1..1 | 1..N | 1:N |
| finca_productor | origina | recepcion_leche | 1..1 | 0..N | 1:N |
| centro_acopio | tiene | tanque | 1..1 | 0..N | 1:N |
| centro_acopio | recibe | recepcion_leche | 1..1 | 0..N | 1:N |
| recepcion_leche | genera | almacenamiento | 1..1 | 0..N | 1:N |
| tanque | contiene | almacenamiento | 1..1 | 0..N | 1:N |
| recepcion_leche | registra | prueba_calidad | 1..1 | 0..N | 1:N |
| tipo_prueba | clasifica | prueba_calidad | 1..1 | 0..N | 1:N |
| producto | tiene | lote_produccion | 1..1 | 0..N | 1:N |
| lote_produccion | contiene | detalle_lote | 1..1 | 1..N | 1:N |
| almacenamiento | suministra | detalle_lote | 1..1 | 0..N | 1:N |
| lote_produccion | registra | consumo_insumo | 1..1 | 0..N | 1:N |
| insumo | integra | consumo_insumo | 1..1 | 0..N | 1:N |
| lote_produccion | tiene | inventario | 1..1 | 0..N | 1:N |
| cliente | realiza | pedido | 1..1 | 0..N | 1:N |
| pedido | contiene | detalle_pedido | 1..1 | 1..N | 1:N |
| lote_produccion | abastece | detalle_pedido | 1..1 | 0..N | 1:N |
| ruta | transporta | recepcion_leche | 0..1 | 0..N | 1:N |
| ruta | transporta | entrega | 0..1 | 0..N | 1:N |
| pedido | genera | entrega | 1..1 | 0..N | 1:N |
| entrega | contiene | detalle_entrega | 1..1 | 1..N | 1:N |
| detalle_pedido | origina | detalle_entrega | 1..1 | 0..N | 1:N |
| pedido | genera | factura | 1..1 | 0..1 | 1:0..1 |
| factura | contiene | detalle_factura | 1..1 | 1..N | 1:N |
| detalle_pedido | origina | detalle_factura | 1..1 | 0..1 | 1:0..1 |

Las cardinalidades mínimas pueden depender del estado del proceso.

Por ejemplo, una recepción recién registrada puede no tener pruebas de calidad ni almacenamiento asociado, pero no podrá utilizarse en producción hasta cumplir las condiciones de aprobación.

Los pedidos, lotes, entregas y facturas definitivos deben contar con sus respectivos detalles.

Los registros preliminares podrán encontrarse temporalmente incompletos bajo controles transaccionales.

Las cardinalidades de facturación se encuentran condicionadas a la validación de RN-95 y RN-107.

### 5.1. Consolidación de cardinalidades

| Tipo de relación directa | Cantidad |
|---|---:|
| Relaciones de uno a muchos | 24 |
| Relaciones de uno a uno con participación opcional | 2 |
| Total de relaciones directas | 26 |

### 5.2. Representación gráfica de las relaciones

```mermaid
erDiagram
    productor ||--o{ finca_productor : participa
    finca ||--|{ finca_productor : vincula
    finca_productor ||--o{ recepcion_leche : origina
    centro_acopio ||--o{ tanque : dispone
    centro_acopio ||--o{ recepcion_leche : recibe
    recepcion_leche ||--o{ almacenamiento : distribuye
    tanque ||--o{ almacenamiento : contiene
    recepcion_leche ||--o{ prueba_calidad : registra
    tipo_prueba ||--o{ prueba_calidad : clasifica
    producto ||--o{ lote_produccion : identifica
    lote_produccion ||--|{ detalle_lote : utiliza
    almacenamiento ||--o{ detalle_lote : suministra
    lote_produccion ||--o{ consumo_insumo : registra
    insumo ||--o{ consumo_insumo : integra
    lote_produccion ||--o{ inventario : genera
    cliente ||--o{ pedido : realiza
    pedido ||--|{ detalle_pedido : contiene
    lote_produccion ||--o{ detalle_pedido : abastece
    ruta o|--o{ recepcion_leche : transporta
    ruta o|--o{ entrega : distribuye
    pedido ||--o{ entrega : genera
    entrega ||--|{ detalle_entrega : contiene
    detalle_pedido ||--o{ detalle_entrega : origina
    pedido ||--o| factura : genera
    factura ||--|{ detalle_factura : contiene
    detalle_pedido ||--o| detalle_factura : origina
```

El diagrama representa las 23 entidades y las 26 relaciones directas del modelo.

Las cardinalidades mínimas obligatorias de los detalles corresponden a los registros definitivos.

### 5.3. Actualización de la cardinalidad de facturación

| Elemento | Versión 1.1 | Versión 1.2 |
|---|---|---|
| Relación entre detalle_pedido y detalle_factura | 1:N | 1:0..1 |
| Unicidad de detalle_factura.id_detalle | No establecida | Propuesta |
| Clave candidata alternativa de detalle_factura | Ninguna | id_detalle |
| Total de entidades | 23 | 23 |
| Total de relaciones directas | 26 | 26 |

El cambio se fundamenta en los resultados del análisis de dependencias funcionales y normalización.

Su aplicación definitiva dependerá de la validación de las reglas comerciales.

## 6. Resolución de relaciones muchos a muchos

Las relaciones de muchos a muchos se representan mediante entidades asociativas.

| Entidad principal | Entidad relacionada | Entidad asociativa | Finalidad |
|---|---|---|---|
| productor | finca | finca_productor | Identificar productores asociados y responsables de administración. |
| recepcion_leche | tanque | almacenamiento | Registrar la distribución de leche entre tanques. |
| lote_produccion | almacenamiento | detalle_lote | Identificar la materia prima utilizada en producción. |
| lote_produccion | insumo | consumo_insumo | Registrar los insumos consumidos. |
| pedido | lote_produccion | detalle_pedido | Identificar los lotes solicitados por los clientes. |
| entrega | detalle_pedido | detalle_entrega | Registrar las cantidades efectivamente entregadas. |

Se identifican seis asociaciones de muchos a muchos resueltas mediante relaciones asociativas.

La incorporación de estas entidades permite representar las relaciones de manera organizada y facilita su transformación al modelo relacional.

### 6.1. Tratamiento de detalle_factura

La entidad detalle_factura se conserva dentro del modelo de datos.

Sin embargo, bajo la nueva restricción de unicidad propuesta, la asociación entre factura y detalle_pedido no se clasifica como una relación de muchos a muchos.

Una factura puede contener varios detalles de factura, mientras que un detalle de pedido podrá aparecer como máximo en una línea de facturación.

Las relaciones correspondientes son:

```text
factura 1:N detalle_factura

detalle_pedido 1:0..1 detalle_factura
```

La modificación permite conservar las 23 entidades y resolver la dependencia funcional identificada durante la normalización.

## 7. Restricciones generales de integridad

| Código | Restricción | Descripción |
|---|---|---|
| RI-01 | Integridad de entidad | Cada entidad debe contar con una clave primaria única y obligatoria. |
| RI-02 | Integridad referencial | Las claves foráneas deben referenciar registros existentes, excepto cuando se permita una asociación opcional. |
| RI-03 | Integridad de dominio | Los atributos deben respetar sus tipos de datos y valores permitidos. |
| RI-04 | Unicidad | No deben existir valores duplicados en los atributos o combinaciones definidos como claves candidatas. |
| RI-05 | Obligatoriedad | Los campos indispensables para cada proceso no pueden permanecer vacíos. |
| RI-06 | Integridad temporal | Las fechas deben mantener una secuencia cronológica coherente. |
| RI-07 | Integridad operativa | Las cantidades almacenadas y utilizadas deben respetar los límites disponibles. |
| RI-08 | Integridad comercial | Las cantidades entregadas y facturadas deben corresponder a los pedidos registrados. |
| RI-09 | Integridad de calidad | La materia prima rechazada o pendiente de aprobación no puede utilizarse en producción. |
| RI-10 | Trazabilidad | Los productos terminados deben conservar sus vínculos con la materia prima de origen. |
| RI-11 | Conservación de información | No deben eliminarse registros históricos cuando existan operaciones relacionadas que dependan de ellos. |

Las restricciones que involucran sumas de cantidades, múltiples registros o validaciones entre diferentes tablas deberán implementarse posteriormente mediante mecanismos transaccionales y controles adicionales.

### 7.1. Restricciones de unicidad propuestas

| Código | Relación | Atributo o combinación | Regla relacionada |
|---|---|---|---|
| UQ-01 | productor | documento | RN-108 |
| UQ-02 | tanque | codigo_tanque | RN-13 |
| UQ-03 | lote_produccion | codigo_lote | RN-40 |
| UQ-04 | inventario | id_lote, ubicacion | RN-62 |
| UQ-05 | factura | numero_factura | RN-93 |
| UQ-06 | factura | id_pedido | RN-95 |
| UQ-07 | detalle_factura | id_detalle | RN-107 |

Las restricciones UQ-06 y UQ-07 corresponden a propuestas pendientes de validación de las reglas de facturación.

Los atributos que conforman las claves candidatas deberán ser obligatorios.

### 7.2. Consolidación de claves

| Elemento | Cantidad |
|---|---:|
| Relaciones del esquema | 23 |
| Claves primarias simples | 20 |
| Claves primarias compuestas | 3 |
| Total de claves primarias | 23 |
| Claves foráneas simples | 25 |
| Claves foráneas compuestas | 1 |
| Total de restricciones de clave foránea | 26 |
| Claves candidatas alternativas propuestas | 7 |
| Total de claves candidatas propuestas | 30 |

### 7.3. Restricciones declarativas propuestas

Unicidad del documento del productor:

```sql
UNIQUE (documento)
```

Unicidad del código del tanque:

```sql
UNIQUE (codigo_tanque)
```

Unicidad del código del lote:

```sql
UNIQUE (codigo_lote)
```

Unicidad del inventario por lote y ubicación:

```sql
UNIQUE (id_lote, ubicacion)
```

Unicidad del número de factura:

```sql
UNIQUE (numero_factura)
```

Una factura por pedido:

```sql
UNIQUE (id_pedido)
```

Una línea de facturación por detalle de pedido:

```sql
UNIQUE (id_detalle)
```

Cantidad de leche recibida mayor que cero:

```sql
CHECK (cantidad_litros > 0)
```

Inventario no negativo:

```sql
CHECK (cantidad_disponible >= 0)
```

Fecha de vencimiento posterior a la fecha de producción:

```sql
CHECK (fecha_vencimiento > fecha_produccion)
```

Tasa de impuesto válida:

```sql
CHECK (tasa_impuesto BETWEEN 0 AND 1)
```

Los fragmentos anteriores corresponden a ejemplos de restricciones que deberán incorporarse en las relaciones correspondientes durante la implementación física.

No constituyen instrucciones SQL ejecutadas ni pruebas de funcionamiento.

### 7.4. Validaciones entre diferentes relaciones

| Código | Validación | Mecanismo propuesto |
|---|---|---|
| VI-01 | El productor de una recepción debe estar asociado a la finca correspondiente. | Clave foránea compuesta. |
| VI-02 | El tanque debe pertenecer al centro de acopio de la recepción. | Validación entre relaciones. |
| VI-03 | La cantidad almacenada inicialmente no debe superar la cantidad recibida. | Control transaccional de cantidades acumuladas. |
| VI-04 | La cantidad almacenada simultáneamente no debe superar la capacidad del tanque. | Validación de disponibilidad y concurrencia. |
| VI-05 | La leche utilizada en producción debe estar aprobada. | Validación del estado de la recepción. |
| VI-06 | La cantidad utilizada en producción no debe superar la disponibilidad. | Control transaccional. |
| VI-07 | La cantidad entregada no debe superar la cantidad solicitada. | Validación acumulada por detalle de pedido. |
| VI-08 | Los detalles de entrega deben pertenecer al pedido correspondiente. | Validación entre relaciones. |
| VI-09 | Los detalles facturados deben pertenecer al pedido asociado a la factura. | Validación entre relaciones. |
| VI-10 | La cantidad facturada no debe superar la cantidad solicitada. | Validación comercial. |
| VI-11 | Las rutas deben corresponder al tipo de operación. | Validación del tipo de ruta. |
| VI-12 | Cada finca debe contar con un único administrador, bajo la propuesta establecida. | Índice único parcial y control transaccional. |
| VI-13 | Los registros definitivos deben contar con los detalles correspondientes. | Validación del estado del proceso. |
| VI-14 | Los productos vencidos no pueden despacharse. | Validación del lote antes de confirmar el despacho. |

Las restricciones que requieren consultar otras relaciones no deberán implementarse exclusivamente mediante CHECK.

Las operaciones que afectan cantidades acumuladas deberán considerar mecanismos de control de concurrencia.

### 7.5. Relación con la calidad de los datos

| Dimensión | Aplicación de las reglas del negocio |
|---|---|
| Exactitud | Verificar que las cantidades y resultados correspondan a las operaciones reales. |
| Completitud | Garantizar el registro de los atributos obligatorios. |
| Consistencia | Evitar contradicciones entre registros relacionados. |
| Unicidad | Impedir duplicados en las claves establecidas. |
| Validez | Garantizar el cumplimiento de los dominios y restricciones. |
| Oportunidad | Promover el registro y actualización de la información dentro de los tiempos establecidos. |
| Trazabilidad | Conservar los vínculos entre la materia prima y los productos comercializados. |

Las reglas del negocio constituyen una base para definir los indicadores y controles de calidad documentados en integridad-calidad.md.

El cumplimiento real de estas dimensiones deberá evaluarse mediante pruebas y mediciones posteriores.

## 8. Trazabilidad de las reglas del negocio

| Proceso | Requerimientos relacionados | Reglas relacionadas |
|---|---|---|
| Productores y fincas | RF-01, RF-02, RF-18 | RN-01 a RN-09 |
| Centros de acopio y tanques | RF-03 | RN-10 a RN-16 |
| Recepción y almacenamiento | RF-04, RF-15, RF-17 | RN-17 a RN-28 |
| Control de calidad | RF-05, RF-06 | RN-29 a RN-39 |
| Producción y trazabilidad | RF-07, RF-13, RF-18 | RN-40 a RN-51 |
| Productos e insumos | RF-08 | RN-52 a RN-59 |
| Inventarios | RF-09 | RN-60 a RN-66 |
| Clientes y pedidos | RF-10, RF-11 | RN-67 a RN-77 |
| Rutas y entregas | RF-12, RF-13 | RN-78 a RN-92 |
| Facturación | RF-16 | RN-93 a RN-107 |
| Integridad y normalización | Aplicación transversal | RN-108 a RN-118 |

El requerimiento RF-14, correspondiente a la generación de reportes, utiliza la información registrada en los diferentes procesos empresariales.

### 8.1. Trazabilidad de las reglas complementarias

| Regla | Relación o proceso | Requerimientos relacionados |
|---|---|---|
| RN-108 | productor | RF-01 |
| RN-109 | finca_productor | RF-01, RF-02 |
| RN-110 | detalle_lote | RF-07, RF-13 |
| RN-111 | detalle_entrega | RF-12, RF-13 |
| RN-112 | lote_produccion | RF-07, RF-13 |
| RN-113 | almacenamiento | RF-04, RF-17 |
| RN-114 | producto | RF-08 |
| RN-115 | centro_acopio | RF-03 |
| RN-116 | finca | RF-02 |
| RN-117 | Procesos operativos y comerciales | Aplicación transversal |
| RN-118 | Integridad transaccional | Aplicación transversal |

### 8.2. Relación con las dependencias funcionales

| Relación | Determinante | Regla relacionada |
|---|---|---|
| productor | documento | RN-108 |
| finca_productor | id_finca, id_productor | RN-109 |
| tanque | codigo_tanque | RN-13 |
| lote_produccion | codigo_lote | RN-40 |
| detalle_lote | id_lote, id_almacenamiento | RN-110 |
| inventario | id_lote, ubicacion | RN-62 |
| detalle_entrega | id_entrega, id_detalle | RN-111 |
| factura | numero_factura | RN-93 |
| factura | id_pedido | RN-95 |
| detalle_factura | id_detalle | RN-107 |

Las dependencias funcionales asociadas con las claves candidatas se fundamentan en las restricciones de unicidad documentadas.

La totalidad de las dependencias funcionales se encuentra desarrollada en el documento dependencias-funcionales.md.

### 8.3. Relación con las formas normales

| Forma normal | Aplicación en las reglas del negocio |
|---|---|
| Primera forma normal | Los atributos deben representar valores individuales y evitar grupos repetitivos. |
| Segunda forma normal | Los atributos no primos deben depender completamente de todas las claves candidatas. |
| Tercera forma normal | Las dependencias funcionales no triviales deben cumplir el criterio de superclave o atributo primo. |

Las reglas RN-95 y RN-107 permiten establecer las condiciones propuestas para resolver la dependencia funcional identificada en detalle_factura.

Las reglas RN-109, RN-110 y RN-111 respaldan la unicidad de las claves primarias compuestas.

La regla RN-62 respalda la clave candidata compuesta de inventario.

### 8.4. Flujo de trazabilidad documental

```mermaid
flowchart TD
    A[Requerimientos] --> B[Reglas del negocio]
    B --> C[Modelo entidad relacion]
    C --> D[Esquema relacional]
    D --> E[Dependencias funcionales]
    E --> F[Analisis de anomalias]
    F --> G[Normalizacion]
    G --> H[Integridad y calidad]
    H --> I[Justificacion tecnica]
    G --> J[Actualizacion de reglas]
    J --> B
    I --> K[Validacion definitiva]
```

La actualización de las reglas del negocio permite mantener la coherencia entre los diferentes documentos del proyecto.

## 9. Decisiones pendientes de validación

| Código | Decisión propuesta o condición por revisar | Estado |
|---|---|---|
| DV-01 | Permitir que un productor esté asociado a varias fincas. | Pendiente de validación grupal. |
| DV-02 | Establecer un único administrador por finca, seleccionado entre sus productores asociados. | Pendiente de validación grupal. |
| DV-03 | Permitir que un lote utilice leche procedente de varios registros de almacenamiento. | Pendiente de validación grupal. |
| DV-04 | Establecer un único producto terminado por lote. | Propuesto. |
| DV-05 | Permitir diferentes ubicaciones de inventario para un mismo lote. | Pendiente de validación. |
| DV-06 | Permitir entregas parciales de pedidos. | Pendiente de validación. |
| DV-07 | Definir el procedimiento de disposición de la leche rechazada. | Pendiente de validación. |
| DV-08 | Establecer los parámetros y límites de aceptación de las pruebas de calidad. | Pendiente de validación. |
| DV-09 | Permitir como máximo una factura por pedido. | Pendiente de validación. |
| DV-10 | Registrar los intervalos de permanencia de la leche en los tanques. | Propuesto. |
| DV-11 | Definir cómo se identifican los recorridos individuales de una ruta. | Pendiente de validación. |
| DV-12 | Definir cómo se registran las salidas parciales, pérdidas y movimientos de leche entre tanques. | Pendiente de validación. |
| DV-13 | Permitir como máximo una línea de facturación por detalle de pedido. | Propuesta derivada de la normalización. |
| DV-14 | Confirmar la unicidad del número de acta de recepción. | Pendiente de validación. |
| DV-15 | Confirmar la unicidad de la identificación de los clientes. | Pendiente de validación. |
| DV-16 | Confirmar si el nombre de un tipo de prueba es único. | Pendiente de validación. |
| DV-17 | Determinar si los consumos de un mismo insumo por lote deben consolidarse. | Pendiente de validación. |
| DV-18 | Determinar si un mismo lote puede aparecer en varias líneas de un pedido. | Pendiente de validación. |
| DV-19 | Determinar si la capacidad de almacenamiento del centro de acopio es independiente o derivada. | Pendiente de validación. |
| DV-20 | Confirmar si el estado de aprobación depende exclusivamente del tipo de prueba y del resultado. | Pendiente de validación para 3FN. |
| DV-21 | Confirmar si la fecha de vencimiento depende exclusivamente del producto y de la fecha de producción. | Pendiente de validación para 3FN. |
| DV-22 | Definir la correspondencia entre el precio acordado en el pedido y el precio facturado. | Pendiente de validación. |
| DV-23 | Definir los catálogos autorizados de estados para cada proceso. | Pendiente de validación. |
| DV-24 | Definir las unidades, periodos de medición y precisiones de los datos. | Pendiente de validación. |
| DV-25 | Definir las reglas de redondeo monetario y conservación de documentos fiscales. | Pendiente de validación. |

Estas decisiones corresponden a propuestas de diseño y no deben interpretarse como hechos confirmados de la organización.

### 9.1. Condiciones específicas de tercera forma normal

| Relación | Condición pendiente | Acción propuesta |
|---|---|---|
| prueba_calidad | Dependencia entre tipo de prueba, resultado y aprobación. | Validar las reglas de evaluación. |
| lote_produccion | Dependencia entre producto, fecha de producción y vencimiento. | Validar las reglas de vida útil del producto. |
| detalle_factura | Unicidad de id_detalle y reglas de facturación. | Validar RN-95 y RN-107. |

Las demás relaciones se consideran compatibles con tercera forma normal bajo las dependencias funcionales actualmente documentadas.

La validación definitiva dependerá de la confirmación de las reglas semánticas del negocio.

## 10. Correcciones realizadas

### 10.1. Correcciones según retroalimentación docente

| Observación | Corrección incorporada |
|---|---|
| Inconsistencia en los nombres de entidades y atributos. | Adopción de la convención snake_case. |
| Ausencia de facturación. | Incorporación de factura y detalle_factura. |
| Falta de clasificación de las pruebas de calidad. | Incorporación de tipo_prueba y clasificación fisicoquímica y microbiológica. |
| Una recepción puede distribuirse entre varios tanques. | Incorporación de almacenamiento. |
| Una recepción puede generar varios lotes. | Actualización de detalle_lote y las reglas de producción. |
| Falta de información sobre el rechazo de leche. | Incorporación del estado y motivo de rechazo. |
| No todos los productores administran fincas. | Incorporación de finca_productor y del atributo es_administrador. |
| Falta de identificación del origen de la materia prima. | Asociación de las recepciones con los productores y fincas. |
| Falta de claridad en las rutas. | Clasificación en rutas de recolección y distribución. |
| Verbos y cardinalidades inconsistentes. | Elaboración de una matriz de relaciones con verbos descriptivos y cardinalidades. |
| Falta de justificación de las decisiones. | Incorporación de justificaciones y decisiones pendientes de validación. |

### 10.2. Correcciones derivadas de TID-A2

| Código | Corrección | Justificación |
|---|---|---|
| CT-01 | Incorporación de RN-107. | Establecer una única línea de facturación por detalle de pedido como propuesta de normalización. |
| CT-02 | Actualización de la cardinalidad entre detalle_pedido y detalle_factura. | Representar la restricción de unicidad propuesta. |
| CT-03 | Actualización de las claves candidatas alternativas. | Incorporar id_detalle como clave candidata de detalle_factura. |
| CT-04 | Actualización de la matriz de unicidad. | Consolidar las siete restricciones propuestas. |
| CT-05 | Actualización de las asociaciones de muchos a muchos. | Diferenciar detalle_factura de las seis asociaciones N:M restantes. |
| CT-06 | Incorporación de RN-108 a RN-118. | Consolidar las restricciones complementarias del esquema relacional. |
| CT-07 | Ampliación de las restricciones de integridad. | Identificar los mecanismos declarativos y transaccionales. |
| CT-08 | Incorporación de las dimensiones de calidad. | Mantener la coherencia con el documento de integridad y calidad. |
| CT-09 | Actualización de las decisiones pendientes. | Documentar las condiciones identificadas durante la normalización. |
| CT-10 | Actualización de la trazabilidad documental. | Relacionar los requerimientos, reglas, dependencias funcionales y formas normales. |
| CT-11 | Precisión de las reglas existentes. | Mantener la coherencia con los atributos obligatorios, opcionales y las condiciones operativas del esquema relacional. |
| CT-12 | Actualización de la versión del documento. | Registrar los cambios derivados de TID-A2. |

### 10.3. Comparación entre versiones

| Elemento | Versión 1.1 | Versión 1.2 |
|---|---:|---:|
| Reglas del negocio | 106 | 118 |
| Entidades | 23 | 23 |
| Relaciones directas | 26 | 26 |
| Relaciones directas de uno a muchos | 25 | 24 |
| Relaciones directas de uno a uno con participación opcional | 1 | 2 |
| Asociaciones de muchos a muchos | 7 | 6 |
| Claves primarias | 23 | 23 |
| Restricciones de clave foránea | 26 | 26 |
| Claves candidatas alternativas propuestas | 6 | 7 |
| Total de claves candidatas propuestas | 29 | 30 |
| Decisiones pendientes de validación | 12 | 25 |

La actualización incorpora doce reglas adicionales, conserva las 106 reglas anteriores con las precisiones necesarias y mantiene la estructura general del modelo.

### 10.4. Consolidación de reglas por proceso

| Proceso | Cantidad de reglas |
|---|---:|
| Productores y fincas | 9 |
| Centros de acopio y tanques | 7 |
| Recepción y almacenamiento | 12 |
| Control de calidad | 11 |
| Producción y trazabilidad | 12 |
| Productos e insumos | 8 |
| Inventarios | 7 |
| Clientes y pedidos | 11 |
| Rutas y entregas | 15 |
| Facturación | 15 |
| Reglas complementarias | 11 |
| Total | 118 |

### 10.5. Control de versiones

| Versión | Fecha | Descripción |
|---|---|---|
| 1.1 | 7 de diciembre de 2026 | Actualización de las reglas del negocio conforme a la retroalimentación docente, consolidando 106 reglas y 26 relaciones. |
| 1.2 | 7 de diciembre de 2026 | Actualización conforme al análisis de dependencias funcionales, normalización hasta tercera forma normal y criterios de integridad y calidad, consolidando 118 reglas del negocio. |

### 10.6. Estado de validación

| Elemento | Estado |
|---|---|
| Reglas del negocio | Documentadas |
| Relaciones y cardinalidades | Actualizadas |
| Restricciones de unicidad | Documentadas |
| Dependencias funcionales | Analizadas |
| Normalización hasta tercera forma normal | Evaluada bajo las condiciones propuestas |
| Criterios de integridad | Documentados |
| Criterios de calidad | Documentados |
| Justificación técnica | Documentada |
| Validación definitiva de las reglas | Pendiente |
| Implementación física de la base de datos | Pendiente |
| Ejecución de pruebas de integridad | Pendiente |
| Medición real de indicadores de calidad | Pendiente |

## 11. Conclusiones

La definición de las reglas del negocio permite establecer una representación organizada y coherente de los procesos de Lácteos del Valle S.A.S.

Las correcciones incorporadas fortalecen la identificación del origen de la materia prima, la distribución de leche entre tanques, el control de calidad, la producción, la gestión de inventarios y las operaciones comerciales.

La actualización del documento permitió consolidar 118 reglas del negocio, distribuidas entre los diferentes procesos empresariales y las restricciones complementarias del esquema relacional.

La documentación de las relaciones, cardinalidades y restricciones proporciona los fundamentos necesarios para mantener la coherencia entre el modelo entidad-relación y el esquema relacional normalizado.

Durante el análisis de dependencias funcionales se identificó la necesidad de revisar las condiciones de facturación.

Como resultado, se propone establecer una única línea de facturación por cada detalle de pedido, incorporando una restricción de unicidad sobre id_detalle en detalle_factura.

Esta modificación permite establecer una clave candidata alternativa adicional y resolver la dependencia funcional identificada bajo las condiciones propuestas.

El modelo conserva las 23 entidades, las 23 claves primarias y las 26 restricciones de clave foránea.

Asimismo, se consolidan siete claves candidatas alternativas y un total de 30 claves candidatas propuestas.

La incorporación de restricciones de integridad y criterios de calidad contribuye a reducir redundancias, prevenir inconsistencias y fortalecer la trazabilidad de la información.

Como grupo, consideramos que las reglas del negocio constituyen un elemento fundamental para garantizar que el diseño de la base de datos responda a las necesidades identificadas en Lácteos del Valle S.A.S.

El trabajo desarrollado establece una base técnica para la futura implementación de una solución integrada de gestión de datos.

Las decisiones pendientes deberán revisarse antes de considerar definitivo el modelo.

La implementación física, la ejecución de pruebas y la medición de los indicadores de calidad permitirán comprobar posteriormente el cumplimiento de las restricciones documentadas.

## 12. Referencias

Bedoya Toro, P. A. (2026). [Retroalimentación del modelo entidad-relación del grupo 5 durante la sesión de clase, intervalo 00:41:26–01:03:58]. Institución Universitaria Antonio José Camacho.

Grupo 5. (2026). *Documento de requerimientos – TID-A1, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Reglas de negocio – TID-A1 y TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Modelo entidad-relación corregido – TID-A1 y TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Esquema relacional – TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Análisis de dependencias funcionales – TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Análisis de anomalías y normalización – TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Criterios de integridad y calidad de los datos – TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Justificación técnica del esquema relacional normalizado – TID-A2*. Proyecto integrador Lácteos del Valle S.A.S.

---

[Volver al inicio](../README.md) |
[Requerimientos](requerimientos.md) |
[Modelo entidad-relación](../modelado/modelo-entidad-relacion.md) |
[Esquema relacional](../modelado/esquema-relacional.md) |
[Dependencias funcionales](../modelado/dependencias-funcionales.md) |
[Normalización](../modelado/normalizacion.md) |
[Integridad y calidad](integridad-calidad.md) |
[Justificación técnica](justificacion-tecnica.md) |
[Bitácora](../bitacora.md)
