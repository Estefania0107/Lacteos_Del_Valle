
# Reglas de negocio – TID-A1 y TID-A2

## Lácteos del Valle S.A.S.

**Asignatura:** Modelado y Construcción de Bases de Datos Relacionales  
**Grupo:** 5  
**Versión:** 1.1  
**Fecha de actualización:** 7 de diciembre de 2026  
**Estado:** Propuesta actualizada según retroalimentación docente, pendiente de validación final.

### Integrantes

- Estefanía Garcés Mejía.
- María Catalina Dinas Mina.
- Handryk Ferney Riascos Mosquera.

**Docente:** Paola Andrea Bedoya Toro.

---

## 1. Introducción

El presente documento establece las reglas del negocio necesarias para representar los procesos productivos, administrativos y comerciales de Lácteos del Valle S.A.S.

Estas reglas se fundamentan en el documento de requerimientos y en las observaciones realizadas por la docente durante la socialización del modelo entidad-relación del grupo 5.

Su finalidad es establecer las condiciones, restricciones, relaciones y cardinalidades que orientarán la construcción del modelo entidad-relación corregido y su posterior transformación al esquema relacional normalizado.

## 2. Objetivo

Definir y justificar las reglas del negocio de Lácteos del Valle S.A.S., garantizando la coherencia entre los requerimientos, las entidades, los atributos y las relaciones del modelo de datos.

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

Los nombres de las entidades y atributos utilizarán la convención snake_case, de acuerdo con las correcciones realizadas al documento de requerimientos.

## 4. Reglas del negocio

### 4.1. Gestión de productores y fincas

| Código | Regla del negocio |
|---|---|
| RN-01 | Cada productor debe contar con un identificador único. |
| RN-02 | Un productor puede estar asociado a una o varias fincas. |
| RN-03 | Una finca puede tener uno o varios productores asociados. |
| RN-04 | La relación entre productores y fincas se registra mediante la entidad finca_productor. |
| RN-05 | Cada finca debe contar con un administrador responsable. |
| RN-06 | No todos los productores asociados a una finca desempeñan funciones administrativas. |
| RN-07 | Como propuesta de diseño, el administrador debe ser uno de los productores asociados a la finca y se identifica mediante el atributo es_administrador. |
| RN-08 | Toda recepción de leche debe identificar la finca y el productor de origen. |
| RN-09 | El productor registrado en una recepción debe estar asociado a la finca de procedencia. |

**Justificación:**

La relación entre productores y fincas se establece como muchos a muchos, permitiendo representar diferentes formas de organización productiva.

La entidad finca_productor permite identificar las asociaciones existentes y diferenciar al productor encargado de administrar la finca.

Esta decisión deberá validarse con los integrantes del grupo, debido a que corresponde a una propuesta de diseño.

### 4.2. Gestión de centros de acopio y tanques

| Código | Regla del negocio |
|---|---|
| RN-10 | Cada centro de acopio debe contar con un identificador único. |
| RN-11 | Un centro de acopio puede tener varios tanques de almacenamiento. |
| RN-12 | Cada tanque pertenece a un único centro de acopio. |
| RN-13 | Cada tanque debe contar con un código único, capacidad máxima y estado operativo. |
| RN-14 | La capacidad máxima de un tanque debe ser mayor que cero. |
| RN-15 | La cantidad de leche almacenada no puede superar la capacidad máxima del tanque. |
| RN-16 | Los tanques fuera de servicio no pueden recibir nuevas cantidades de leche. |

**Justificación:**

La relación entre centro_acopio y tanque es de uno a muchos, debido a que un centro puede disponer de varios tanques, mientras que cada tanque pertenece a un único centro.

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

Esta entidad también facilita la integración con los datos de monitoreo ambiental y la trazabilidad de la materia prima.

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

### 4.5. Producción y trazabilidad de lotes

| Código | Regla del negocio |
|---|---|
| RN-40 | Cada lote de producción debe contar con un identificador y código únicos. |
| RN-41 | Cada lote de producción corresponde a un único producto terminado. |
| RN-42 | Un producto puede estar asociado a varios lotes de producción. |
| RN-43 | Una recepción de leche aceptada puede utilizarse para generar varios lotes de producción. |
| RN-44 | Un lote de producción puede utilizar leche procedente de uno o varios registros de almacenamiento, según la propuesta de diseño. |
| RN-45 | La relación entre lote_produccion y almacenamiento se representa mediante detalle_lote. |
| RN-46 | Cada detalle de lote debe registrar la cantidad de leche utilizada. |
| RN-47 | La cantidad de leche utilizada no puede superar la cantidad disponible del registro de almacenamiento. |
| RN-48 | Cada lote debe registrar la fecha de producción, fecha de vencimiento, cantidad producida y estado. |
| RN-49 | La fecha de vencimiento debe ser posterior a la fecha de producción. |
| RN-50 | La cantidad producida debe ser mayor que cero. |
| RN-51 | Cada lote debe conservar la trazabilidad de las recepciones, tanques, productores y fincas de origen. |

**Justificación:**

Una recepción puede distribuirse entre varios tanques y posteriormente utilizarse en diferentes procesos de producción.

La entidad detalle_lote permite identificar las cantidades de materia prima utilizadas y conservar su procedencia.

La leche se considera materia prima proveniente de las fincas, mientras que los productos terminados corresponden a los resultados de los procesos de transformación.

La posibilidad de combinar diferentes recepciones en un mismo lote corresponde a una propuesta que deberá validarse con el grupo.

### 4.6. Gestión de productos e insumos

| Código | Regla del negocio |
|---|---|
| RN-52 | Cada producto debe contar con un identificador único. |
| RN-53 | Cada producto debe registrar su nombre, descripción, categoría y unidad de medida. |
| RN-54 | Cada insumo debe contar con un identificador único. |
| RN-55 | Un lote de producción puede utilizar varios insumos. |
| RN-56 | Un insumo puede utilizarse en varios lotes de producción. |
| RN-57 | La relación entre lote_produccion e insumo se representa mediante consumo_insumo. |
| RN-58 | Cada registro de consumo debe identificar el lote, el insumo y la cantidad utilizada. |
| RN-59 | La cantidad de insumo utilizada debe ser mayor que cero. |

**Justificación:**

La entidad consumo_insumo permite resolver la relación de muchos a muchos entre los lotes de producción y los insumos utilizados durante su elaboración.

### 4.7. Gestión de inventarios

| Código | Regla del negocio |
|---|---|
| RN-60 | Cada registro de inventario debe estar asociado a un lote de producción. |
| RN-61 | Un lote puede contar con registros de inventario en diferentes ubicaciones. |
| RN-62 | Cada combinación de lote y ubicación debe ser única dentro del inventario. |
| RN-63 | La cantidad disponible no puede ser negativa. |
| RN-64 | El inventario debe registrar la fecha de actualización de las existencias. |
| RN-65 | Los productos vencidos no pueden ser despachados a los clientes. |
| RN-66 | Las cantidades despachadas no pueden superar las existencias disponibles. |

**Justificación:**

El control de inventarios por lote y ubicación permite identificar la disponibilidad de productos, controlar sus fechas de vencimiento y garantizar la trazabilidad de las existencias.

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

### 4.9. Gestión de rutas y entregas

| Código | Regla del negocio |
|---|---|
| RN-78 | Cada ruta debe contar con un identificador único. |
| RN-79 | Las rutas se clasifican en recoleccion y distribucion. |
| RN-80 | Las rutas de recolección se utilizan para transportar la leche desde las fincas hasta los centros de acopio. |
| RN-81 | Las rutas de distribución se utilizan para transportar los productos terminados hacia los clientes. |
| RN-82 | Una ruta de recolección puede estar asociada a varias recepciones. |
| RN-83 | Una recepción transportada debe estar asociada a una ruta de recolección. |
| RN-84 | Una ruta de distribución puede estar asociada a varias entregas. |
| RN-85 | Cada entrega transportada debe estar asociada a una ruta de distribución. |
| RN-86 | Un pedido puede generar una o varias entregas. |
| RN-87 | Cada entrega pertenece a un único pedido. |
| RN-88 | Cada entrega confirmada debe contener uno o varios detalles de entrega. |
| RN-89 | Cada detalle de entrega debe estar asociado a un detalle del pedido correspondiente. |
| RN-90 | La cantidad entregada debe ser mayor que cero. |
| RN-91 | La suma de las cantidades entregadas no puede superar la cantidad solicitada en el detalle del pedido. |
| RN-92 | Una entrega debe registrar su fecha y estado. |

**Justificación:**

La clasificación de las rutas permite diferenciar el transporte de la materia prima del transporte de los productos terminados.

La entidad detalle_entrega permite identificar las cantidades efectivamente entregadas de cada línea del pedido y representar entregas parciales.

### 4.10. Gestión de facturación

| Código | Regla del negocio |
|---|---|
| RN-93 | Cada factura debe contar con un identificador y número de factura únicos. |
| RN-94 | Cada factura debe estar asociada a un único pedido. |
| RN-95 | Como propuesta inicial, un pedido puede generar como máximo una factura. |
| RN-96 | Cada factura emitida debe contener uno o varios detalles de factura. |
| RN-97 | Cada detalle de factura debe estar asociado a un detalle del pedido correspondiente. |
| RN-98 | Cada detalle de factura debe registrar la cantidad facturada, precio unitario y tasa de impuesto. |
| RN-99 | La cantidad facturada debe ser mayor que cero. |
| RN-100 | La cantidad total facturada por línea no puede superar la cantidad solicitada. |
| RN-101 | El precio unitario facturado no puede ser negativo. |
| RN-102 | La tasa de impuesto debe encontrarse dentro del intervalo permitido. |
| RN-103 | El subtotal se calcula multiplicando la cantidad facturada por el precio unitario. |
| RN-104 | El impuesto se calcula aplicando la tasa correspondiente al subtotal. |
| RN-105 | El total de la factura se obtiene mediante la suma de los subtotales e impuestos de sus detalles. |
| RN-106 | Cada factura debe registrar la fecha de emisión y su estado. |

**Justificación:**

La incorporación de factura y detalle_factura responde a las observaciones realizadas por la docente.

Estas entidades permiten representar las operaciones comerciales, conservar los precios aplicados y relacionar la facturación con los pedidos realizados por los clientes.

La restricción de una factura por pedido corresponde a una propuesta inicial pendiente de validación.

## 5. Relaciones y cardinalidades

La siguiente matriz establece las relaciones propuestas entre las entidades del modelo corregido.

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
| pedido | genera | factura | 1..1 | 0..1 | 1:1 |
| factura | contiene | detalle_factura | 1..1 | 1..N | 1:N |
| detalle_pedido | origina | detalle_factura | 1..1 | 0..N | 1:N |

Las cardinalidades mínimas pueden depender del estado del proceso. Por ejemplo, una recepción recién registrada puede no tener pruebas de calidad ni almacenamiento asociado, pero no podrá utilizarse en producción hasta cumplir las condiciones de aprobación.

Los pedidos, lotes, entregas y facturas definitivos deben contar con sus respectivos detalles.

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
| factura | detalle_pedido | detalle_factura | Registrar las cantidades y valores facturados. |

La incorporación de estas entidades permite representar las relaciones de manera organizada y facilita la transformación posterior al modelo relacional.

## 7. Restricciones generales de integridad

| Código | Restricción | Descripción |
|---|---|---|
| RI-01 | Integridad de entidad | Cada entidad debe contar con una clave primaria única y obligatoria. |
| RI-02 | Integridad referencial | Las claves foráneas deben referenciar registros existentes. |
| RI-03 | Integridad de dominio | Los atributos deben respetar sus tipos de datos y valores permitidos. |
| RI-04 | Unicidad | No deben existir identificadores, códigos de tanque, códigos de lote o números de factura duplicados. |
| RI-05 | Obligatoriedad | Los campos indispensables para cada proceso no pueden permanecer vacíos. |
| RI-06 | Integridad temporal | Las fechas deben mantener una secuencia cronológica coherente. |
| RI-07 | Integridad operativa | Las cantidades almacenadas y utilizadas deben respetar los límites disponibles. |
| RI-08 | Integridad comercial | Las cantidades entregadas y facturadas deben corresponder a los pedidos registrados. |
| RI-09 | Integridad de calidad | La materia prima rechazada o pendiente de aprobación no puede utilizarse en producción. |
| RI-10 | Trazabilidad | Los productos terminados deben conservar sus vínculos con la materia prima de origen. |
| RI-11 | Conservación de información | No deben eliminarse registros históricos cuando existan operaciones relacionadas que dependan de ellos. |

Las restricciones que involucran sumas de cantidades, múltiples registros o validaciones entre diferentes tablas deberán implementarse posteriormente mediante mecanismos transaccionales y controles adicionales.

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
| Facturación | RF-16 | RN-93 a RN-106 |

El requerimiento RF-14, correspondiente a la generación de reportes, utiliza la información registrada en los diferentes procesos empresariales.

## 9. Decisiones pendientes de validación

| Código | Decisión propuesta | Estado |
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

Estas decisiones corresponden a propuestas de diseño y no deben interpretarse como hechos confirmados de la organización.

## 10. Correcciones realizadas según retroalimentación docente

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

## 11. Conclusiones

La definición de las reglas del negocio permite establecer una representación organizada y coherente de los procesos de Lácteos del Valle S.A.S.

Las correcciones incorporadas fortalecen la identificación del origen de la materia prima, la distribución de leche entre tanques, el control de calidad, la producción, la gestión de inventarios y las operaciones comerciales.

Asimismo, la documentación de las relaciones, cardinalidades y restricciones proporciona los fundamentos necesarios para actualizar el modelo entidad-relación y realizar su transformación al esquema relacional normalizado.

Las decisiones pendientes de validación deberán revisarse antes de considerar definitivo el modelo de datos.

## 12. Referencias

Bedoya Toro, P. A. (2026). *Proyecto integrador y Saber 1: Modelado y normalización de datos relacionales* [Diapositivas de clase]. Institución Universitaria Antonio José Camacho.

Bedoya Toro, P. A. (2026). *Retroalimentación del modelo entidad-relación del grupo 5* [Sesión de clase, intervalo 00:41:26–01:03:58]. Institución Universitaria Antonio José Camacho.

Grupo 5. (2026). *Documento de requerimientos – TID-A1, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

---

[Consultar documento de requerimientos](requerimientos.md)

[Volver al inicio del proyecto](../README.md)

