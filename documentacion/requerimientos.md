
# Documento de requerimientos – TID-A1

## Lácteos del Valle S.A.S.

**Asignatura:** Modelado y Construcción de Bases de Datos Relacionales  
**Actividad:** TID-A1 – Correcciones para TID-A2  
**Grupo:** 5  
**Versión:** 1.1  
**Periodo inicial:** 28 de noviembre al 4 de diciembre de 2026  
**Fecha de actualización:** 7 de diciembre de 2026  
**Estado:** Actualizado según retroalimentación docente, pendiente de validación final.

### Integrantes

- Estefanía Garcés Mejía.
- María Catalina Dinas Mina.
- Handryk Ferney Riascos Mosquera.

**Docente:** Paola Andrea Bedoya Toro.

---

## 1. Introducción

El presente documento establece los requerimientos de información necesarios para el diseño de la base de datos relacional de Lácteos del Valle S.A.S.

Su elaboración parte del análisis del contexto empresarial, la identificación de los actores involucrados y las necesidades de información asociadas a los procesos de acopio, recepción, calidad, producción, inventarios, distribución, comercialización y facturación.

Esta versión incorpora las observaciones realizadas por la docente durante la socialización del grupo 5, con el propósito de corregir las entidades, atributos, relaciones y reglas del negocio antes de realizar la transformación al modelo relacional normalizado.

## 2. Contexto empresarial

Lácteos del Valle S.A.S. es una empresa ficticia del sector agroindustrial del Valle del Cauca, dedicada al procesamiento y comercialización de leche y sus derivados, entre ellos yogur, queso y mantequilla.

La organización genera información durante las diferentes etapas de su cadena productiva. Sin embargo, la fragmentación de las fuentes de datos y la falta de interoperabilidad entre los sistemas dificultan el seguimiento de la materia prima, el control de calidad y la identificación de los productos entregados a los clientes.

Por lo anterior, se requiere una solución que permita establecer relaciones verificables entre los productores, las fincas, las recepciones de leche, los tanques de almacenamiento, los lotes de producción y las operaciones comerciales.

## 3. Objetivo del levantamiento de requerimientos

Identificar y documentar las necesidades de información de Lácteos del Valle S.A.S., estableciendo los requerimientos funcionales y no funcionales, las entidades, los atributos y las reglas del negocio necesarios para el diseño de una base de datos relacional orientada a la integridad, calidad y trazabilidad de la cadena láctea.

## 4. Alcance

El levantamiento de requerimientos comprende los siguientes procesos:

- Gestión de productores y fincas.
- Identificación de los responsables de la administración de las fincas.
- Gestión de centros de acopio y tanques.
- Recolección y recepción de leche.
- Distribución de la materia prima entre tanques.
- Control de calidad y resultados de laboratorio.
- Aprobación y rechazo de materia prima.
- Transformación y producción.
- Gestión de productos e insumos.
- Control de inventarios.
- Gestión de clientes y pedidos.
- Distribución y entrega de productos.
- Facturación.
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
| AC-06 | Personal de logística | Rutas de recolección, distribución, pedidos y entregas. | Organizar el transporte. |
| AC-07 | Personal comercial | Clientes, pedidos, cantidades, precios y facturas. | Gestionar las operaciones comerciales. |
| AC-08 | Cliente | Productos solicitados, pedidos y facturas. | Realizar seguimiento a las compras. |
| AC-09 | Gerencia | Indicadores de calidad, producción, inventarios y ventas. | Tomar decisiones estratégicas. |
| AC-10 | Administrador de bases de datos | Integridad, seguridad y disponibilidad de la información. | Administrar los recursos de información. |
| AC-11 | Administrador de finca | Productores asociados, producción y entregas de leche. | Coordinar las actividades de la finca. |
| AC-12 | Personal de facturación | Pedidos, precios, cantidades, impuestos y facturas. | Controlar la facturación de las ventas. |

Los actores y sus responsabilidades corresponden a una propuesta de análisis que deberá validarse durante las siguientes etapas del proyecto.

## 6. Requerimientos funcionales

Los requerimientos funcionales describen las operaciones que deberá permitir la solución tecnológica.

| Código | Requerimiento | Prioridad propuesta |
|---|---|---|
| RF-01 | Registrar, actualizar y consultar la información de los productores de leche. | Alta |
| RF-02 | Gestionar las fincas, sus productores asociados y el responsable de su administración. | Alta |
| RF-03 | Registrar los centros de acopio y sus tanques de almacenamiento, incluyendo su capacidad y estado. | Alta |
| RF-04 | Registrar las recepciones de leche, identificando productor, finca, centro de acopio, acta, cantidad, fecha, temperatura y ruta de recolección cuando corresponda. | Alta |
| RF-05 | Registrar los resultados de las pruebas fisicoquímicas y microbiológicas asociadas a cada recepción. | Alta |
| RF-06 | Gestionar la aprobación o rechazo de la materia prima, registrando el motivo del rechazo. | Alta |
| RF-07 | Registrar los lotes de producción y las cantidades de leche utilizadas, conservando su procedencia. | Alta |
| RF-08 | Gestionar los productos terminados y los insumos empleados en producción. | Alta |
| RF-09 | Consultar las existencias, ubicaciones y fechas de vencimiento de los productos por lote. | Alta |
| RF-10 | Registrar y actualizar la información de los clientes. | Alta |
| RF-11 | Gestionar los pedidos y los lotes de productos asociados. | Alta |
| RF-12 | Registrar las rutas de recolección y distribución, así como las entregas realizadas. | Alta |
| RF-13 | Consultar la trazabilidad desde el origen de la leche hasta los clientes que recibieron los productos. | Alta |
| RF-14 | Generar reportes de calidad, producción, inventarios y comercialización. | Media |
| RF-15 | Facilitar la futura integración con los datos de monitoreo de los tanques. | Alta |
| RF-16 | Registrar y consultar las facturas asociadas a los pedidos y sus respectivos detalles. | Alta |
| RF-17 | Distribuir una recepción de leche entre uno o varios tanques, registrando las cantidades y los intervalos de almacenamiento. | Alta |
| RF-18 | Identificar la finca y el productor de origen de la materia prima utilizada en la elaboración de los productos terminados. | Alta |

## 7. Requerimientos no funcionales

Los requerimientos no funcionales establecen las características de calidad que deberá satisfacer la solución.

| Código | Característica | Descripción |
|---|---|---|
| RNF-01 | Seguridad | Restringir el acceso a la información mediante usuarios y roles autorizados. |
| RNF-02 | Integridad | Garantizar la consistencia de los datos mediante claves primarias, foráneas y restricciones. |
| RNF-03 | Disponibilidad | Facilitar el acceso oportuno a la información empresarial. |
| RNF-04 | Escalabilidad | Permitir el crecimiento del volumen de información y de las operaciones. |
| RNF-05 | Rendimiento | Facilitar la ejecución eficiente de consultas y reportes. |
| RNF-06 | Interoperabilidad | Permitir la integración con bases de datos no relacionales y servicios en la nube. |
| RNF-07 | Recuperabilidad | Contemplar mecanismos de respaldo y recuperación de información. |
| RNF-08 | Calidad de datos | Promover la exactitud, completitud, consistencia, actualidad y unicidad de los datos. |
| RNF-09 | Mantenibilidad | Facilitar la actualización y evolución de las estructuras de información. |
| RNF-10 | Auditabilidad | Permitir el seguimiento de las operaciones relevantes realizadas sobre los datos. |
| RNF-11 | Normalización | Diseñar el esquema relacional aplicando las tres primeras formas normales. |
| RNF-12 | Estandarización | Utilizar una convención uniforme para los nombres de entidades y atributos. |

Los indicadores cuantitativos de disponibilidad, rendimiento y recuperación deberán establecerse posteriormente, debido a que no se encuentran definidos en el caso de estudio.

## 8. Identificación de entidades

A partir del análisis de los procesos empresariales y de las observaciones realizadas por la docente, se identifican las siguientes entidades para el modelo entidad-relación corregido.

| Código | Entidad | Descripción |
|---|---|---|
| EN-01 | productor | Representa a los proveedores de leche. |
| EN-02 | finca | Identifica las unidades productivas de origen. |
| EN-03 | centro_acopio | Representa los establecimientos de recepción y almacenamiento. |
| EN-04 | tanque | Identifica los depósitos utilizados para almacenar leche. |
| EN-05 | recepcion_leche | Registra el ingreso de materia prima y su procedencia. |
| EN-06 | prueba_calidad | Almacena los resultados de las evaluaciones de calidad. |
| EN-07 | lote_produccion | Identifica los lotes generados durante la transformación. |
| EN-08 | detalle_lote | Relaciona los registros de almacenamiento utilizados en cada lote. |
| EN-09 | producto | Representa los productos lácteos elaborados. |
| EN-10 | insumo | Identifica los materiales utilizados en producción. |
| EN-11 | consumo_insumo | Registra los insumos utilizados en cada lote. |
| EN-12 | inventario | Controla las existencias de productos por lote y ubicación. |
| EN-13 | cliente | Representa a los compradores de productos. |
| EN-14 | pedido | Registra las solicitudes comerciales de los clientes. |
| EN-15 | detalle_pedido | Identifica los lotes, cantidades y precios de cada pedido. |
| EN-16 | ruta | Representa los recorridos de recolección o distribución. |
| EN-17 | entrega | Registra los despachos y entregas de pedidos. |
| EN-18 | detalle_entrega | Identifica las cantidades efectivamente entregadas de cada línea del pedido. |
| EN-19 | finca_productor | Relaciona los productores con las fincas e identifica la función de administración. |
| EN-20 | almacenamiento | Registra la distribución de las recepciones entre los tanques. |
| EN-21 | tipo_prueba | Clasifica las pruebas de calidad y sus unidades de medida. |
| EN-22 | factura | Registra la información general de la facturación de los pedidos. |
| EN-23 | detalle_factura | Registra las cantidades, precios e impuestos aplicados a las líneas facturadas. |

## 9. Identificación de atributos

### 9.1. Convenciones

Para garantizar la uniformidad del modelo, se adopta la convención snake_case.

Esta convención establece:

- Utilizar letras minúsculas.
- Separar las palabras mediante guiones bajos.
- No utilizar espacios.
- No utilizar tildes ni caracteres especiales.
- Mantener nombres descriptivos y consistentes.
- Utilizar el prefijo id_ para los identificadores.

Ejemplos:

- centro_acopio
- recepcion_leche
- lote_produccion
- fecha_recepcion
- id_productor

Convenciones de claves:

- PK: llave primaria.
- FK: llave foránea.
- PK/FK: atributo que forma parte de una llave primaria y también referencia otra entidad.
- UQ: restricción de unicidad.

### 9.2. Catálogo de atributos

| Entidad | Atributos |
|---|---|
| productor | id_productor (PK), documento (UQ), nombre, telefono, correo, estado |
| finca | id_finca (PK), nombre, municipio, direccion, capacidad_produccion |
| centro_acopio | id_centro (PK), nombre, municipio, direccion, capacidad_almacenamiento |
| tanque | id_tanque (PK), id_centro (FK), codigo_tanque (UQ), capacidad_litros, estado |
| recepcion_leche | id_recepcion (PK), id_finca (FK compuesta), id_productor (FK compuesta), id_centro (FK), id_ruta (FK), numero_acta, fecha_hora_recepcion, cantidad_litros, temperatura_recepcion, estado, motivo_rechazo |
| prueba_calidad | id_prueba (PK), id_recepcion (FK), id_tipo_prueba (FK), fecha_hora, resultado, estado_aprobacion, observaciones |
| lote_produccion | id_lote (PK), id_producto (FK), codigo_lote (UQ), fecha_produccion, fecha_vencimiento, cantidad_producida, estado |
| detalle_lote | id_lote (PK/FK), id_almacenamiento (PK/FK), cantidad_litros_utilizados |
| producto | id_producto (PK), nombre, descripcion, categoria, unidad_medida, precio_referencia |
| insumo | id_insumo (PK), nombre, descripcion, unidad_medida |
| consumo_insumo | id_consumo (PK), id_lote (FK), id_insumo (FK), cantidad_utilizada |
| inventario | id_inventario (PK), id_lote (FK), ubicacion, cantidad_disponible, fecha_actualizacion |
| cliente | id_cliente (PK), identificacion, nombre, tipo_cliente, direccion, telefono, correo |
| pedido | id_pedido (PK), id_cliente (FK), fecha_pedido, estado |
| detalle_pedido | id_detalle (PK), id_pedido (FK), id_lote (FK), cantidad, precio_unitario |
| ruta | id_ruta (PK), origen, destino, tipo_ruta, descripcion |
| entrega | id_entrega (PK), id_pedido (FK), id_ruta (FK), fecha_entrega, estado |
| detalle_entrega | id_entrega (PK/FK), id_detalle (PK/FK), cantidad_entregada |
| finca_productor | id_finca (PK/FK), id_productor (PK/FK), es_administrador |
| almacenamiento | id_almacenamiento (PK), id_recepcion (FK), id_tanque (FK), cantidad_litros, fecha_hora_ingreso, fecha_hora_salida |
| tipo_prueba | id_tipo_prueba (PK), nombre, categoria, unidad_medida |
| factura | id_factura (PK), id_pedido (FK/UQ), numero_factura (UQ), fecha_emision, estado |
| detalle_factura | id_detalle_factura (PK), id_factura (FK), id_detalle (FK), cantidad_facturada, precio_unitario, tasa_impuesto |

### 9.3. Consideraciones del modelo

La relación entre productores y fincas se representa mediante la entidad finca_productor, permitiendo identificar varios productores asociados a una finca.

El atributo es_administrador permite diferenciar al productor responsable de administrar la finca de los demás productores asociados. Como supuesto de diseño, se establece un único administrador por finca, que deberá ser validado por el grupo.

Los atributos id_finca e id_productor de recepcion_leche constituyen conjuntamente una llave foránea que referencia la entidad finca_productor. Esto permite verificar que el productor registrado pertenece a la finca de origen.

La entidad almacenamiento permite distribuir una recepción entre varios tanques, registrando las cantidades y los intervalos de permanencia.

La entidad detalle_lote conserva la relación entre los lotes de producción y la leche almacenada en los tanques, permitiendo identificar las recepciones de origen.

Se diferencia la leche como materia prima proveniente de las fincas de los productos terminados elaborados por la empresa. La procedencia de estos productos se obtiene mediante los lotes, los registros de almacenamiento y las recepciones.

La entidad tipo_prueba permite clasificar las pruebas de laboratorio como fisicoquímicas o microbiológicas.

Como ejemplos de pruebas fisicoquímicas se consideran el pH, la acidez y el contenido de grasa. Como ejemplo de prueba microbiológica se considera el recuento bacteriano. Los parámetros y límites de aceptación deberán validarse posteriormente.

La entidad ruta permite distinguir entre recorridos de recolección de leche y distribución de productos terminados.

Las entidades factura y detalle_factura permiten representar la información comercial asociada a los pedidos.

Los totales de facturación podrán calcularse a partir de las cantidades, precios e impuestos registrados, evitando almacenar información derivada innecesariamente.

Los tipos de datos, restricciones y dependencias funcionales se definirán durante la actividad TID-A2.

## 10. Trazabilidad de requerimientos

La siguiente matriz permite relacionar los requerimientos funcionales con las entidades responsables de almacenar la información.

| Requerimiento | Entidades relacionadas |
|---|---|
| RF-01 | productor |
| RF-02 | productor, finca, finca_productor |
| RF-03 | centro_acopio, tanque |
| RF-04 | recepcion_leche, finca_productor, centro_acopio, ruta |
| RF-05 | recepcion_leche, prueba_calidad, tipo_prueba |
| RF-06 | recepcion_leche, prueba_calidad |
| RF-07 | lote_produccion, detalle_lote, almacenamiento, recepcion_leche |
| RF-08 | producto, insumo, consumo_insumo, lote_produccion |
| RF-09 | inventario, lote_produccion, producto |
| RF-10 | cliente |
| RF-11 | pedido, detalle_pedido, cliente, lote_produccion |
| RF-12 | ruta, recepcion_leche, entrega, detalle_entrega |
| RF-13 | productor, finca, finca_productor, recepcion_leche, almacenamiento, tanque, detalle_lote, lote_produccion, producto, detalle_pedido, pedido, entrega, detalle_entrega, cliente |
| RF-14 | prueba_calidad, lote_produccion, inventario, pedido, detalle_pedido, factura, detalle_factura |
| RF-15 | tanque, almacenamiento, recepcion_leche, detalle_lote, lote_produccion |
| RF-16 | factura, detalle_factura, pedido, detalle_pedido |
| RF-17 | recepcion_leche, almacenamiento, tanque |
| RF-18 | productor, finca, finca_productor, recepcion_leche, almacenamiento, detalle_lote, lote_produccion, producto |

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
| H-08 | El modelo debe contemplar la facturación. | Retroalimentación docente al grupo 5. |
| H-09 | Una recepción puede distribuirse entre varios tanques dependiendo de su capacidad. | Retroalimentación docente al grupo 5. |
| H-10 | Una recepción puede utilizarse para generar varios lotes de producción. | Retroalimentación docente al grupo 5. |
| H-11 | La empresa contempla productos como leche, yogur, queso y mantequilla. | Retroalimentación docente al grupo 5. |

## 12. Supuestos y decisiones de diseño

A partir de la retroalimentación realizada por la docente, se actualizan los supuestos identificados durante la primera actividad.

| Código | Decisión de diseño | Justificación | Estado |
|---|---|---|---|
| S-01 | Una finca puede tener varios productores y un productor puede asociarse a varias fincas. | Permite representar diferentes formas de organización productiva. | Propuesto, pendiente de validación grupal. |
| S-02 | Una recepción puede distribuirse entre varios tanques. | La distribución depende de la capacidad disponible. | Aclarado por la docente. |
| S-03 | Una recepción puede utilizarse en varios lotes de producción. | La materia prima puede destinarse a diferentes productos. | Aclarado por la docente. |
| S-04 | Cada lote corresponde a un único producto terminado. | Facilita la identificación, calidad y trazabilidad del producto. | Propuesto. |
| S-05 | Un lote puede almacenarse en diferentes ubicaciones. | Permite controlar las existencias por ubicación. | Pendiente de validación. |
| S-06 | Un pedido puede tener entregas parciales. | Permite representar entregas realizadas en diferentes fechas. | Pendiente de validación. |
| S-07 | La leche rechazada no puede ingresar a producción. | Evita utilizar materia prima que no cumple los criterios de calidad. | Propuesto; disposición final pendiente de validación. |
| S-08 | Las rutas se clasifican en recolección y distribución. | Diferencia el transporte de materia prima del transporte de productos terminados. | Propuesto. |
| S-09 | Se registran las fechas de ingreso y salida de la leche de los tanques. | Facilita la integración con los registros de telemetría. | Propuesto. |
| S-10 | Cada finca tiene un administrador que puede ser uno de sus productores asociados. | Diferencia la administración de la actividad productiva. | Pendiente de validación grupal. |
| S-11 | Un pedido puede generar como máximo una factura. | Simplifica el proceso inicial de facturación. | Pendiente de validación. |
| S-12 | Un lote puede utilizar leche de varios registros de almacenamiento. | Permite conservar la procedencia exacta de la materia prima utilizada. | Pendiente de validación grupal. |
| S-13 | Los resultados oficiales de laboratorio se almacenan en la base relacional. | Facilita el control de calidad y la relación con las recepciones. | Propuesto. |

Las decisiones propuestas no representan hechos confirmados de la organización. Su finalidad es establecer reglas coherentes para el diseño y documentar los aspectos que requieren validación.

## 13. Necesidades de trazabilidad

El modelo deberá permitir responder las siguientes preguntas de negocio:

1. ¿De qué productor y finca proviene la leche utilizada en un lote de producción?
2. ¿En qué tanques se almacenó la materia prima?
3. ¿En qué fecha se realizó la recepción de la leche?
4. ¿Cuáles fueron los resultados de las pruebas fisicoquímicas y microbiológicas?
5. ¿Qué recepciones se utilizaron en un lote determinado?
6. ¿Qué productos se elaboraron a partir de la materia prima?
7. ¿Cuáles son las existencias disponibles de cada lote y en qué ubicaciones se encuentran?
8. ¿Qué clientes recibieron productos de un lote específico?
9. ¿Cuáles fueron las condiciones de temperatura durante el almacenamiento?
10. ¿Qué cantidad de leche fue rechazada y por qué motivo?
11. ¿Qué ruta de recolección se encuentra asociada a una recepción?
12. ¿Qué ruta de distribución se encuentra asociada a una entrega?
13. ¿Qué facturas se encuentran asociadas a los pedidos?
14. ¿Qué cantidad de leche se utilizó de cada registro de almacenamiento?
15. ¿Quién es el administrador responsable de una finca y cuáles son sus productores asociados?

La consulta de las condiciones ambientales durante el almacenamiento requerirá la integración con el componente no relacional de monitoreo.

La temperatura registrada durante la recepción no representa por sí sola todas las condiciones de almacenamiento.

## 14. Criterios de aceptación

- Los procesos principales deben estar representados mediante entidades.
- Cada entidad debe contar con un identificador.
- Los nombres de las entidades y atributos deben utilizar la convención snake_case.
- Los requerimientos deben relacionarse con las necesidades empresariales.
- Las relaciones deben justificarse mediante reglas de negocio.
- Los hechos y supuestos deben encontrarse diferenciados.
- El modelo debe incluir las entidades de facturación.
- El modelo debe permitir distribuir una recepción entre varios tanques.
- El modelo debe identificar el origen de la materia prima.
- Las pruebas de calidad deben encontrarse asociadas a las recepciones.
- La leche rechazada debe contar con un motivo registrado.
- Las cantidades y capacidades deben respetar los límites establecidos.
- Las rutas deben diferenciar la recolección de la distribución.
- El modelo debe conservar los vínculos necesarios para la trazabilidad.
- Las decisiones pendientes de validación deben quedar documentadas.
- El esquema relacional deberá cumplir las tres primeras formas normales durante la actividad TID-A2.

## 15. Conclusiones

El levantamiento de requerimientos permite establecer una visión estructurada de las necesidades de información de Lácteos del Valle S.A.S.

Las correcciones realizadas a partir de la retroalimentación docente permiten mejorar la representación de los productores, fincas, recepciones, tanques, pruebas de calidad, lotes de producción, rutas y operaciones comerciales.

La incorporación de nuevas entidades y la estandarización de la nomenclatura contribuyen a fortalecer la consistencia y trazabilidad de la información.

Asimismo, la documentación de las reglas y supuestos del negocio proporciona los fundamentos necesarios para transformar el modelo entidad-relación en un esquema relacional normalizado, correspondiente a la actividad TID-A2.

## 16. Referencias

Bedoya Toro, P. A. (2026). *Proyecto integrador y Saber 1: Modelado y normalización de datos relacionales* [Diapositivas de clase]. Institución Universitaria Antonio José Camacho.

Bedoya Toro, P. A. (2026). *Retroalimentación del modelo entidad-relación del grupo 5* [Sesión de clase, intervalo 00:41:26–01:03:58]. Institución Universitaria Antonio José Camacho.

---

[Volver al inicio del proyecto](../README.md)
