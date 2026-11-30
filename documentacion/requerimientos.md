
# Documento de requerimientos – TID-A1

## Lácteos del Valle S.A.S.

**Asignatura:** Modelado y Construcción de Bases de Datos Relacionales  
**Actividad:** TID-A1  
**Versión:** 1.0  
**Periodo:** 28 de noviembre al 4 de diciembre de 2026  
**Estado:** Preliminar, pendiente de validación  

---

## 1. Introducción

El presente documento establece los requerimientos de información necesarios para el diseño preliminar de la base de datos relacional de Lácteos del Valle S.A.S.

Su elaboración parte del análisis del contexto empresarial, la identificación de los actores involucrados y las necesidades de información asociadas a los procesos de acopio, recepción, calidad, producción, inventarios, distribución y comercialización.

El levantamiento de requerimientos constituye la base para la construcción de un modelo entidad-relación que facilite la integración, consistencia y trazabilidad de los datos empresariales.

## 2. Contexto empresarial

Lácteos del Valle S.A.S. es una empresa ficticia del sector agroindustrial del Valle del Cauca, dedicada al procesamiento y comercialización de leche y sus derivados.

La organización genera información durante las diferentes etapas de su cadena productiva. Sin embargo, la fragmentación de las fuentes de datos y la falta de interoperabilidad entre los sistemas dificultan el seguimiento de la materia prima, el control de calidad y la identificación de los productos entregados a los clientes.

Por lo anterior, se requiere una solución que permita establecer relaciones verificables entre los productores, las recepciones de leche, los tanques de almacenamiento, los lotes de producción y las operaciones comerciales.

## 3. Objetivo del levantamiento de requerimientos

Identificar y documentar las necesidades de información de Lácteos del Valle S.A.S., estableciendo los requerimientos funcionales y no funcionales, las entidades y los atributos necesarios para el diseño preliminar de una base de datos relacional orientada a la trazabilidad de la cadena láctea.

## 4. Alcance

El levantamiento de requerimientos comprende los siguientes procesos:

- Gestión de productores y fincas.
- Gestión de centros de acopio y tanques.
- Recepción de leche.
- Control de calidad.
- Transformación y producción.
- Gestión de productos e insumos.
- Control de inventarios.
- Gestión de clientes y pedidos.
- Distribución y entrega de productos.
- Trazabilidad de la cadena láctea.

En esta etapa no se contempla la implementación física de la base de datos, la ejecución de consultas SQL ni el despliegue de servicios en la nube.

## 5. Identificación de actores y necesidades

Los actores representan las personas o áreas que generan, administran y consultan información dentro de los procesos empresariales.

| Código | Actor | Necesidad de información | Decisión asociada |
|---|---|---|---|
| AC-01 | Productor de leche | Información de fincas, producción y entregas realizadas. | Planificar el suministro de leche. |
| AC-02 | Personal de acopio | Productores, cantidades recibidas, fechas, tanques y temperaturas. | Gestionar la recepción y almacenamiento. |
| AC-03 | Personal de calidad | Resultados de pruebas fisicoquímicas y microbiológicas. | Aprobar o rechazar la materia prima. |
| AC-04 | Personal de producción | Materias primas, insumos, lotes y cantidades producidas. | Planificar y controlar la producción. |
| AC-05 | Personal de inventarios | Existencias, ubicaciones, lotes y fechas de vencimiento. | Controlar la disponibilidad de productos. |
| AC-06 | Personal de logística | Pedidos, rutas, destinos y entregas. | Organizar la distribución. |
| AC-07 | Personal comercial | Clientes, pedidos, cantidades y precios. | Gestionar las operaciones comerciales. |
| AC-08 | Cliente | Productos solicitados y estado de los pedidos. | Realizar seguimiento a las compras. |
| AC-09 | Gerencia | Indicadores de calidad, producción, inventarios y ventas. | Tomar decisiones estratégicas. |
| AC-10 | Administrador de bases de datos | Integridad, seguridad y disponibilidad de la información. | Administrar los recursos de información. |

Los actores y sus responsabilidades específicas corresponden a una propuesta de análisis que deberá validarse durante las siguientes etapas del proyecto.

## 6. Requerimientos funcionales

Los requerimientos funcionales describen las operaciones que deberá permitir la solución tecnológica.

| Código | Requerimiento | Prioridad propuesta |
|---|---|---|
| RF-01 | Registrar, actualizar y consultar la información de los productores de leche. | Alta |
| RF-02 | Gestionar las fincas asociadas a los productores. | Alta |
| RF-03 | Registrar los centros de acopio y sus tanques de almacenamiento. | Alta |
| RF-04 | Registrar las recepciones de leche, incluyendo origen, cantidad, fecha, tanque y temperatura. | Alta |
| RF-05 | Registrar los resultados de las pruebas de calidad asociadas a cada recepción. | Alta |
| RF-06 | Gestionar la aprobación o rechazo de la materia prima. | Alta |
| RF-07 | Registrar los lotes de producción y las recepciones de leche utilizadas. | Alta |
| RF-08 | Gestionar los productos terminados y los insumos empleados en producción. | Alta |
| RF-09 | Consultar las existencias y fechas de vencimiento de los productos por lote. | Alta |
| RF-10 | Registrar y actualizar la información de los clientes. | Alta |
| RF-11 | Gestionar los pedidos y los lotes de productos asociados. | Alta |
| RF-12 | Registrar las rutas de distribución y las entregas realizadas. | Alta |
| RF-13 | Consultar la trazabilidad desde el origen de la leche hasta los clientes que recibieron los productos. | Alta |
| RF-14 | Generar reportes de calidad, producción, inventarios y comercialización. | Media |
| RF-15 | Facilitar la futura integración con los datos de monitoreo de los tanques. | Alta |

## 7. Requerimientos no funcionales

Los requerimientos no funcionales establecen las características de calidad que deberá satisfacer la solución.

| Código | Característica | Descripción |
|---|---|---|
| RNF-01 | Seguridad | Restringir el acceso a la información mediante usuarios y roles autorizados. |
| RNF-02 | Integridad | Garantizar la consistencia de los datos mediante identificadores y restricciones. |
| RNF-03 | Disponibilidad | Facilitar el acceso oportuno a la información empresarial. |
| RNF-04 | Escalabilidad | Permitir el crecimiento del volumen de información y de las operaciones. |
| RNF-05 | Rendimiento | Facilitar la ejecución eficiente de consultas y reportes. |
| RNF-06 | Interoperabilidad | Permitir la integración con bases de datos no relacionales y servicios en la nube. |
| RNF-07 | Recuperabilidad | Contemplar mecanismos de respaldo y recuperación de información. |
| RNF-08 | Calidad de datos | Promover la exactitud, completitud, consistencia, actualidad y unicidad de los datos. |
| RNF-09 | Mantenibilidad | Facilitar la actualización y evolución de las estructuras de información. |
| RNF-10 | Auditabilidad | Permitir el seguimiento de las operaciones relevantes realizadas sobre los datos. |

Los indicadores cuantitativos de disponibilidad, rendimiento y recuperación deberán establecerse posteriormente, debido a que no se encuentran definidos en el caso de estudio.

## 8. Identificación de entidades

A partir del análisis de los procesos empresariales, se identifican las siguientes entidades candidatas para el modelo entidad-relación preliminar.

| Código | Entidad | Descripción |
|---|---|---|
| EN-01 | Productor | Representa a los proveedores de leche. |
| EN-02 | Finca | Identifica las unidades productivas de origen. |
| EN-03 | Centro_Acopio | Representa los establecimientos de recepción y almacenamiento. |
| EN-04 | Tanque | Identifica los depósitos utilizados para almacenar leche. |
| EN-05 | Recepcion_Leche | Registra el ingreso de materia prima. |
| EN-06 | Prueba_Calidad | Almacena los resultados de las evaluaciones de calidad. |
| EN-07 | Lote_Produccion | Identifica los lotes generados durante la transformación. |
| EN-08 | Detalle_Lote | Relaciona las recepciones utilizadas en cada lote. |
| EN-09 | Producto | Representa los productos lácteos elaborados. |
| EN-10 | Insumo | Identifica los materiales utilizados en producción. |
| EN-11 | Consumo_Insumo | Registra los insumos utilizados en cada lote. |
| EN-12 | Inventario | Controla las existencias de productos por lote y ubicación. |
| EN-13 | Cliente | Representa a los compradores de productos. |
| EN-14 | Pedido | Registra las solicitudes comerciales de los clientes. |
| EN-15 | Detalle_Pedido | Identifica los lotes, cantidades y precios de cada pedido. |
| EN-16 | Ruta | Representa los recorridos de recolección o distribución. |
| EN-17 | Entrega | Registra los despachos y entregas de pedidos. |
| EN-18 | Detalle_Entrega | Identifica las cantidades efectivamente entregadas de cada línea del pedido. |

## 9. Identificación de atributos

### 9.1. Convenciones

- PK: llave primaria.
- FK: llave foránea.
- PK/FK: atributo que forma parte de una llave primaria y también referencia otra entidad.

### 9.2. Catálogo preliminar de atributos

| Entidad | Atributos |
|---|---|
| Productor | id_productor (PK), documento, nombre, telefono, correo, estado |
| Finca | id_finca (PK), id_productor (FK), nombre, municipio, direccion, capacidad_produccion |
| Centro_Acopio | id_centro (PK), nombre, municipio, direccion, capacidad_almacenamiento |
| Tanque | id_tanque (PK), id_centro (FK), codigo_tanque, capacidad_litros, estado |
| Recepcion_Leche | id_recepcion (PK), id_finca (FK), id_tanque (FK), id_ruta (FK), fecha_hora_recepcion, cantidad_litros, temperatura_recepcion, estado |
| Prueba_Calidad | id_prueba (PK), id_recepcion (FK), fecha_hora, tipo_prueba, resultado, unidad_medida, estado_aprobacion |
| Lote_Produccion | id_lote (PK), id_producto (FK), codigo_lote, fecha_produccion, fecha_vencimiento, cantidad_producida, estado |
| Detalle_Lote | id_lote (PK/FK), id_recepcion (PK/FK), cantidad_litros_utilizados |
| Producto | id_producto (PK), nombre, descripcion, categoria, unidad_medida, precio_referencia |
| Insumo | id_insumo (PK), nombre, descripcion, unidad_medida |
| Consumo_Insumo | id_consumo (PK), id_lote (FK), id_insumo (FK), cantidad_utilizada |
| Inventario | id_inventario (PK), id_lote (FK), ubicacion, cantidad_disponible, fecha_actualizacion |
| Cliente | id_cliente (PK), identificacion, nombre, tipo_cliente, direccion, telefono, correo |
| Pedido | id_pedido (PK), id_cliente (FK), fecha_pedido, estado |
| Detalle_Pedido | id_detalle (PK), id_pedido (FK), id_lote (FK), cantidad, precio_unitario |
| Ruta | id_ruta (PK), origen, destino, tipo_ruta, descripcion |
| Entrega | id_entrega (PK), id_pedido (FK), id_ruta (FK), fecha_entrega, estado |
| Detalle_Entrega | id_entrega (PK/FK), id_detalle (PK/FK), cantidad_entregada |

Los atributos e identificadores corresponden a una propuesta preliminar. Sus tipos de datos, restricciones y dependencias funcionales se definirán durante la etapa de diseño y normalización.

## 10. Trazabilidad de requerimientos

La siguiente matriz permite relacionar los requerimientos funcionales con las entidades responsables de almacenar la información.

| Requerimiento | Entidades relacionadas |
|---|---|
| RF-01 | Productor |
| RF-02 | Productor, Finca |
| RF-03 | Centro_Acopio, Tanque |
| RF-04 | Recepcion_Leche, Finca, Tanque, Ruta |
| RF-05 | Recepcion_Leche, Prueba_Calidad |
| RF-06 | Recepcion_Leche, Prueba_Calidad |
| RF-07 | Lote_Produccion, Detalle_Lote, Recepcion_Leche |
| RF-08 | Producto, Insumo, Consumo_Insumo, Lote_Produccion |
| RF-09 | Inventario, Lote_Produccion, Producto |
| RF-10 | Cliente |
| RF-11 | Pedido, Detalle_Pedido, Cliente, Lote_Produccion |
| RF-12 | Ruta, Entrega, Detalle_Entrega |
| RF-13 | Productor, Finca, Recepcion_Leche, Tanque, Detalle_Lote, Lote_Produccion, Detalle_Pedido, Pedido, Entrega, Detalle_Entrega, Cliente |
| RF-14 | Prueba_Calidad, Lote_Produccion, Inventario, Pedido, Detalle_Pedido |
| RF-15 | Tanque, Recepcion_Leche, Detalle_Lote, Lote_Produccion |

## 11. Hechos establecidos en el caso de estudio

| Código | Hecho | Evidencia documental |
|---|---|---|
| H-01 | La empresa pertenece al sector lácteo del Valle del Cauca. | Proyecto integrador y Saber 1, página 2. |
| H-02 | La organización contempla productores, fincas y centros de acopio. | Proyecto integrador y Saber 1, página 2. |
| H-03 | Los registros dispersos dificultan la trazabilidad de la leche. | Proyecto integrador y Saber 1, página 3. |
| H-04 | Se requiere gestionar la recepción, calidad y producción. | Proyecto integrador y Saber 1, páginas 12 y 13. |
| H-05 | Se requiere gestionar inventarios, pedidos y clientes. | Proyecto integrador y Saber 1, página 14. |
| H-06 | El proyecto contempla bases de datos relacionales, no relacionales y arquitectura en la nube. | Proyecto integrador y Saber 1, páginas 4 y 11. |
| H-07 | Se requiere conservar el vínculo entre lote, tanque y fecha de recepción. | Proyecto integrador y Saber 1, páginas 8 y 18. |

## 12. Supuestos pendientes de validación

| Código | Supuesto preliminar | Pregunta de validación |
|---|---|---|
| S-01 | Una finca está asociada a un único productor. | ¿Una finca puede estar administrada por varios productores? |
| S-02 | Una recepción se registra en un único tanque. | ¿Una recepción puede distribuirse entre varios tanques? |
| S-03 | Una recepción puede utilizarse en varios lotes. | ¿La materia prima puede distribuirse entre diferentes lotes de producción? |
| S-04 | Cada lote corresponde a un único producto. | ¿Un lote puede generar diferentes productos terminados? |
| S-05 | Un lote puede almacenarse en diferentes ubicaciones. | ¿Cómo se distribuyen los productos dentro del inventario? |
| S-06 | Un pedido puede tener entregas parciales. | ¿Se permite entregar un pedido en diferentes fechas? |
| S-07 | La leche rechazada no puede ingresar a producción. | ¿Cuál es el procedimiento de disposición de la leche rechazada? |
| S-08 | Las rutas pueden asociarse a múltiples operaciones. | ¿Cómo se identifican los recorridos individuales? |
| S-09 | El lote, tanque y fecha permiten relacionar los datos operativos con la telemetría. | ¿Se requiere registrar el intervalo exacto de permanencia de la leche en el tanque? |

Estos supuestos no representan hechos confirmados de la organización. Se documentan para orientar la validación de las reglas de negocio y las cardinalidades del modelo.

## 13. Necesidades de trazabilidad

El modelo deberá permitir responder las siguientes preguntas de negocio:

1. ¿De qué productor y finca proviene la leche utilizada en un lote de producción?
2. ¿En qué tanque se almacenó la materia prima?
3. ¿En qué fecha se realizó la recepción de la leche?
4. ¿Cuáles fueron los resultados de las pruebas de calidad?
5. ¿Qué recepciones se utilizaron en un lote determinado?
6. ¿Qué productos se elaboraron a partir de la materia prima?
7. ¿Cuáles son las existencias disponibles de cada lote?
8. ¿Qué clientes recibieron productos de un lote específico?
9. ¿Cuáles fueron las condiciones de temperatura durante el almacenamiento?

La última consulta requerirá la futura integración con el componente no relacional de monitoreo y la validación de los intervalos de almacenamiento. La temperatura de recepción no representa por sí sola todas las condiciones de almacenamiento.

## 14. Criterios preliminares de aceptación

- Los procesos principales deben estar representados mediante entidades.
- Cada entidad debe contar con un identificador preliminar.
- Los requerimientos deben relacionarse con las necesidades empresariales.
- Las relaciones deben justificarse mediante reglas de negocio.
- Los hechos y supuestos deben encontrarse diferenciados.
- El modelo debe conservar los vínculos necesarios para la trazabilidad.
- Las decisiones pendientes de validación deben quedar documentadas.

## 15. Conclusiones

El levantamiento de requerimientos permite establecer una visión estructurada de las necesidades de información de Lácteos del Valle S.A.S.

La identificación de actores, requerimientos, entidades y atributos proporciona los fundamentos necesarios para la elaboración del modelo entidad-relación preliminar.

Asimismo, la documentación de los supuestos y las necesidades de trazabilidad contribuye a orientar las siguientes etapas del proyecto hacia una solución consistente, integrada y alineada con los objetivos empresariales.

## 16. Referencias

Bedoya Toro, P. A. (2026). *Proyecto integrador y Saber 1: Modelado y normalización de datos relacionales* [Diapositivas de clase]. Institución Universitaria Antonio José Camacho.

---

[Volver al inicio del proyecto](../README.md)
