
# Análisis de anomalías y normalización – TID-A2

## Lácteos del Valle S.A.S.

**Institución:** Institución Universitaria Antonio José Camacho  
**Programa:** Especialización en Gestión de Bases de Datos  
**Asignatura:** Modelado y Construcción de Bases de Datos Relacionales  
**Docente:** Paola Andrea Bedoya Toro  
**Grupo:** 5  
**Versión:** 1.0  
**Fecha:** 7 de diciembre de 2026  
**Estado:** Análisis de anomalías desarrollado. Normalización en proceso.

### Integrantes

- Estefanía Garcés Mejía.
- María Catalina Dinas Mina.
- Handryk Ferney Riascos Mosquera.

---

## 1. Introducción

La normalización constituye un proceso fundamental en el diseño de bases de datos relacionales, debido a que permite organizar la información, reducir redundancias innecesarias y prevenir inconsistencias durante las operaciones de inserción, actualización y eliminación.

En el proyecto integrador de Lácteos del Valle S.A.S., se realiza un análisis de las posibles anomalías que podrían presentarse durante la gestión de los procesos de recepción, almacenamiento, calidad, producción, inventarios, distribución, comercialización y facturación.

El análisis toma como referencia el modelo entidad-relación corregido, el esquema relacional propuesto y las dependencias funcionales identificadas previamente.

Los ejemplos presentados corresponden a estructuras hipotéticas y datos ficticios utilizados con fines académicos. No representan errores observados en una base de datos implementada.

## 2. Objetivo general

Analizar las posibles anomalías de los datos y aplicar las tres primeras formas normales al esquema relacional de Lácteos del Valle S.A.S., con el propósito de reducir redundancias y garantizar una organización consistente de la información.

## 3. Objetivos específicos

- Identificar posibles anomalías de inserción.
- Identificar posibles anomalías de actualización.
- Identificar posibles anomalías de eliminación.
- Analizar las consecuencias de la redundancia de información.
- Relacionar las anomalías con las dependencias funcionales.
- Justificar la separación de entidades y atributos.
- Aplicar la primera, segunda y tercera forma normal.
- Documentar las decisiones adoptadas durante la normalización.
- Consolidar un esquema relacional normalizado.

## 4. Fundamentos conceptuales

### 4.1. Redundancia de datos

La redundancia se presenta cuando una misma información se almacena repetidamente sin una justificación técnica o funcional suficiente.

Esta situación puede incrementar el almacenamiento requerido y generar inconsistencias cuando los datos deben modificarse.

No toda repetición constituye una redundancia problemática. Por ejemplo, la repetición de claves foráneas es necesaria para representar relaciones entre tablas.

### 4.2. Anomalía de inserción

Se presenta cuando no es posible registrar determinada información sin incorporar simultáneamente otros datos que no necesariamente se encuentran disponibles.

Ejemplo:

No poder registrar un productor hasta que realice su primera entrega de leche.

### 4.3. Anomalía de actualización

Se presenta cuando una misma información se encuentra almacenada en varios registros y debe modificarse en todos ellos para mantener la consistencia.

Ejemplo:

Actualizar el teléfono de un productor en varias recepciones de leche.

### 4.4. Anomalía de eliminación

Se presenta cuando la eliminación de un registro ocasiona la pérdida involuntaria de otra información que debería conservarse de manera independiente.

Ejemplo:

Eliminar la última recepción de un productor y perder simultáneamente sus datos personales.

## 5. Metodología de análisis

Para identificar las posibles anomalías se desarrollan las siguientes actividades:

1. Identificar los procesos empresariales representados en el modelo.
2. Construir ejemplos hipotéticos de estructuras con información redundante.
3. Identificar las dependencias funcionales presentes.
4. Analizar las operaciones de inserción, actualización y eliminación.
5. Determinar las consecuencias sobre la integridad de la información.
6. Relacionar cada problema con la solución propuesta en el esquema relacional.
7. Identificar las condiciones que requieren revisión durante la normalización.

## 6. Análisis de anomalías por proceso empresarial

### 6.1. Gestión de productores y recepciones

Supóngase una estructura que almacena conjuntamente los datos del productor y las recepciones de leche.

| id_recepcion | id_productor | nombre_productor | telefono | cantidad_litros |
|---|---|---|---|---:|
| 1001 | 101 | Productor A | 3000000001 | 500 |
| 1002 | 101 | Productor A | 3000000001 | 700 |
| 1003 | 102 | Productor B | 3000000002 | 400 |

**Dependencias funcionales:**

```text
id_recepcion → id_productor, cantidad_litros

id_productor → nombre_productor, telefono
```

**Anomalía de inserción:**

No sería posible registrar un nuevo productor sin crear una recepción de leche, si la estructura exige un identificador de recepción.

**Anomalía de actualización:**

Si el Productor A cambia su teléfono, sería necesario modificar las recepciones 1001 y 1002.

Si solamente se actualiza uno de los registros, existirían dos números de contacto diferentes para el mismo productor.

**Anomalía de eliminación:**

Si se elimina la recepción 1003, se perdería la información del Productor B.

**Solución propuesta:**

Separar la información en las relaciones:

- productor.
- finca.
- finca_productor.
- recepcion_leche.

Esta separación permite administrar los productores independientemente de las recepciones y conservar la relación con sus fincas de origen.

### 6.2. Gestión de centros de acopio y tanques

Supóngase una estructura que almacena los datos del centro de acopio en cada tanque.

| id_tanque | id_centro | nombre_centro | municipio | capacidad_litros |
|---|---|---|---|---:|
| 201 | 10 | Centro Norte | Cali | 2000 |
| 202 | 10 | Centro Norte | Cali | 3000 |
| 203 | 20 | Centro Sur | Palmira | 2500 |

**Dependencias funcionales:**

```text
id_tanque → id_centro, capacidad_litros

id_centro → nombre_centro, municipio
```

**Anomalía de inserción:**

No sería posible registrar un centro de acopio que todavía no disponga de tanques.

**Anomalía de actualización:**

Un cambio en el nombre del Centro Norte tendría que aplicarse en todos sus tanques.

**Anomalía de eliminación:**

La eliminación del último tanque del Centro Sur ocasionaría la pérdida de la información del centro.

**Solución propuesta:**

Separar las relaciones:

- centro_acopio.
- tanque.

El atributo id_centro se conserva como clave foránea en tanque.

### 6.3. Recepción y almacenamiento de leche

Supóngase una estructura que almacena conjuntamente la cantidad recibida y la cantidad distribuida entre los tanques.

| id_recepcion | id_tanque | cantidad_recibida | cantidad_almacenada |
|---|---|---:|---:|
| 1001 | 201 | 1000 | 600 |
| 1001 | 202 | 1000 | 400 |

**Dependencias funcionales del ejemplo:**

```text
id_recepcion → cantidad_recibida

(id_recepcion, id_tanque) → cantidad_almacenada
```

Para este ejemplo simplificado se supone una única distribución por recepción y tanque.

**Anomalía de inserción:**

No sería posible registrar una recepción que todavía no haya sido distribuida entre los tanques.

**Anomalía de actualización:**

Si se corrige la cantidad recibida, sería necesario modificar todos los registros asociados con la recepción.

**Anomalía de eliminación:**

Si se eliminan todos los registros de almacenamiento, se perdería la información original de la recepción.

**Problema adicional:**

Una suma directa de cantidad_recibida produciría un resultado incorrecto de 2000 litros, aunque solamente se recibieron 1000 litros.

**Solución propuesta:**

Separar las relaciones:

- recepcion_leche.
- almacenamiento.
- tanque.

La relación almacenamiento registra individualmente cada operación de distribución.

### 6.4. Control de calidad

Supóngase una estructura que almacena la información del tipo de prueba junto con cada resultado.

| id_prueba | id_tipo_prueba | nombre_prueba | categoria | resultado |
|---|---|---|---|---|
| 301 | 1 | Acidez | Fisicoquímica | 0,16 |
| 302 | 1 | Acidez | Fisicoquímica | 0,18 |
| 303 | 2 | Recuento bacteriano | Microbiológica | 10000 |

Los resultados son ilustrativos y no establecen límites de aceptación.

**Dependencias funcionales:**

```text
id_prueba → id_tipo_prueba, resultado

id_tipo_prueba → nombre_prueba, categoria
```

**Anomalía de inserción:**

No sería posible registrar un nuevo tipo de prueba sin realizar previamente una evaluación.

**Anomalía de actualización:**

Una modificación en el nombre o categoría de una prueba tendría que aplicarse en todos los resultados relacionados.

**Anomalía de eliminación:**

Eliminar el último resultado de un tipo de prueba ocasionaría la pérdida de su información descriptiva.

**Solución propuesta:**

Separar las relaciones:

- tipo_prueba.
- prueba_calidad.

La información descriptiva permanece en el catálogo y los resultados se registran de manera independiente.

### 6.5. Producción y productos terminados

Supóngase una estructura que almacena la descripción del producto en cada lote de producción.

| id_lote | id_producto | nombre_producto | categoria | cantidad_producida |
|---|---|---|---|---:|
| 701 | 50 | Yogur natural | Derivados lácteos | 500 |
| 702 | 50 | Yogur natural | Derivados lácteos | 700 |
| 703 | 51 | Queso fresco | Derivados lácteos | 300 |

**Dependencias funcionales:**

```text
id_lote → id_producto, cantidad_producida

id_producto → nombre_producto, categoria
```

**Anomalía de inserción:**

No sería posible registrar un nuevo producto sin generar un lote de producción.

**Anomalía de actualización:**

Un cambio en el nombre del producto tendría que realizarse en todos sus lotes.

**Anomalía de eliminación:**

La eliminación del último lote de un producto ocasionaría la pérdida de su información descriptiva.

**Solución propuesta:**

Separar las relaciones:

- producto.
- lote_produccion.
- detalle_lote.

Esta organización permite administrar el catálogo de productos y conservar la trazabilidad de la materia prima utilizada.

### 6.6. Consumo de insumos

Supóngase una estructura que almacena la información descriptiva de los insumos en cada registro de consumo.

| id_consumo | id_lote | id_insumo | nombre_insumo | unidad_medida | cantidad_utilizada |
|---|---|---|---|---|---:|
| 801 | 701 | 90 | Azúcar | Kilogramo | 20 |
| 802 | 702 | 90 | Azúcar | Kilogramo | 30 |
| 803 | 703 | 91 | Sal | Kilogramo | 5 |

**Dependencias funcionales:**

```text
id_consumo → id_lote, id_insumo, cantidad_utilizada

id_insumo → nombre_insumo, unidad_medida
```

**Anomalía de inserción:**

No sería posible registrar un insumo que todavía no haya sido utilizado.

**Anomalía de actualización:**

Un cambio en la descripción del insumo tendría que aplicarse en todos los registros de consumo.

**Anomalía de eliminación:**

Eliminar el último consumo de un insumo ocasionaría la pérdida de su información descriptiva.

**Solución propuesta:**

Separar las relaciones:

- insumo.
- consumo_insumo.

### 6.7. Gestión de inventarios

Supóngase una estructura que almacena la información general del lote en cada ubicación de inventario.

| id_lote | ubicacion | fecha_vencimiento | cantidad_disponible |
|---|---|---|---:|
| 701 | Bodega A | 2027-01-15 | 200 |
| 701 | Bodega B | 2027-01-15 | 100 |

**Dependencias funcionales:**

```text
id_lote → fecha_vencimiento

(id_lote, ubicacion) → cantidad_disponible
```

**Anomalía de inserción:**

No sería posible registrar un lote que todavía no haya sido ubicado en una bodega.

**Anomalía de actualización:**

Una corrección autorizada de la fecha de vencimiento tendría que realizarse en todas las ubicaciones.

**Anomalía de eliminación:**

La eliminación de las últimas existencias podría ocasionar la pérdida de la información histórica del lote.

**Solución propuesta:**

Separar las relaciones:

- lote_produccion.
- inventario.

La combinación (id_lote, ubicacion) se establece como clave candidata alternativa de inventario, bajo la propuesta de una existencia por lote y ubicación.

### 6.8. Gestión de clientes y pedidos

Supóngase una estructura que almacena los datos del cliente en cada pedido.

| id_pedido | id_cliente | nombre_cliente | direccion | fecha_pedido |
|---|---|---|---|---|
| 901 | 401 | Cliente A | Dirección A | 2026-12-01 |
| 902 | 401 | Cliente A | Dirección A | 2026-12-02 |
| 903 | 402 | Cliente B | Dirección B | 2026-12-03 |

**Dependencias funcionales:**

```text
id_pedido → id_cliente, fecha_pedido

id_cliente → nombre_cliente, direccion
```

**Anomalía de inserción:**

No sería posible registrar un cliente potencial sin crear un pedido.

**Anomalía de actualización:**

Una modificación de los datos actuales del cliente tendría que aplicarse en todos los pedidos.

**Anomalía de eliminación:**

Eliminar el último pedido de un cliente ocasionaría la pérdida de sus datos.

**Solución propuesta:**

Separar las relaciones:

- cliente.
- pedido.
- detalle_pedido.

Si se requiere conservar una dirección histórica de entrega o facturación, deberá registrarse como un dato propio de la transacción y no como una copia sin justificación.

### 6.9. Gestión de rutas y entregas

Supóngase una estructura que almacena los datos descriptivos de una ruta en cada entrega.

| id_entrega | id_ruta | origen | destino | estado |
|---|---|---|---|---|
| 601 | 15 | Planta | Cali | Entregada |
| 602 | 15 | Planta | Cali | Pendiente |
| 603 | 16 | Planta | Palmira | Entregada |

**Dependencias funcionales:**

```text
id_entrega → id_ruta, estado

id_ruta → origen, destino
```

**Anomalía de inserción:**

No sería posible registrar una ruta sin asociarla previamente a una entrega.

**Anomalía de actualización:**

Una modificación en la descripción de la ruta tendría que aplicarse en todos los registros relacionados.

**Anomalía de eliminación:**

Eliminar la última entrega asociada a una ruta ocasionaría la pérdida de la información de dicha ruta.

**Solución propuesta:**

Separar las relaciones:

- ruta.
- entrega.
- detalle_entrega.

### 6.10. Gestión de facturación

Supóngase una estructura que almacena la información general de una factura en cada línea facturada.

| id_detalle_factura | id_factura | numero_factura | fecha_emision | cantidad_facturada | precio_unitario |
|---|---|---|---|---:|---:|
| 1101 | 100 | FV-001 | 2026-12-05 | 10 | 5000 |
| 1102 | 100 | FV-001 | 2026-12-05 | 20 | 3000 |

**Dependencias funcionales:**

```text
id_detalle_factura → id_factura, cantidad_facturada, precio_unitario

id_factura → numero_factura, fecha_emision
```

**Anomalía de inserción:**

No sería posible registrar la información general de una factura en borrador sin incorporar inmediatamente una línea de facturación.

**Anomalía de actualización:**

Una corrección autorizada de los datos de una factura en borrador tendría que aplicarse en todos sus detalles.

**Anomalía de eliminación:**

La eliminación de todos los detalles de una factura en borrador ocasionaría la pérdida de su información general.

**Solución propuesta:**

Separar las relaciones:

- factura.
- detalle_factura.
- detalle_pedido.

Las facturas emitidas deberán conservarse de acuerdo con las políticas de integridad y los requisitos legales aplicables.

Adicionalmente, se identifica una dependencia funcional que requiere revisión dentro de detalle_factura:

```text
id_detalle → id_factura
```

Esta dependencia se deriva de la propuesta de una factura por pedido y de la obligación de que las líneas facturadas pertenezcan al pedido correspondiente.

Si se permiten varias líneas de facturación para un mismo detalle de pedido, podría repetirse innecesariamente la asociación con la factura.

La solución definitiva se establecerá durante el análisis de tercera forma normal.

## 7. Matriz general de anomalías

| Código | Proceso | Inserción | Actualización | Eliminación | Solución propuesta |
|---|---|---|---|---|---|
| AN-01 | Productores y recepciones | Dependencia de una recepción para registrar productores. | Repetición de datos de contacto. | Pérdida de información del productor. | productor y recepcion_leche |
| AN-02 | Centros de acopio | Dependencia de un tanque para registrar centros. | Repetición de datos del centro. | Pérdida de información del centro. | centro_acopio y tanque |
| AN-03 | Almacenamiento | Dependencia de un tanque para registrar recepciones. | Repetición de cantidades recibidas. | Pérdida de información de recepción. | recepcion_leche y almacenamiento |
| AN-04 | Calidad | Dependencia de resultados para registrar tipos de prueba. | Repetición de categorías y nombres. | Pérdida del catálogo de pruebas. | tipo_prueba y prueba_calidad |
| AN-05 | Producción | Dependencia de lotes para registrar productos. | Repetición de información del producto. | Pérdida del catálogo de productos. | producto y lote_produccion |
| AN-06 | Insumos | Dependencia de consumos para registrar insumos. | Repetición de nombres y unidades. | Pérdida del catálogo de insumos. | insumo y consumo_insumo |
| AN-07 | Inventarios | Dependencia de ubicaciones para registrar lotes. | Repetición de atributos del lote. | Pérdida de información histórica. | lote_produccion e inventario |
| AN-08 | Comercialización | Dependencia de pedidos para registrar clientes. | Repetición de datos del cliente. | Pérdida de información del cliente. | cliente y pedido |
| AN-09 | Distribución | Dependencia de entregas para registrar rutas. | Repetición de datos de rutas. | Pérdida de información de rutas. | ruta y entrega |
| AN-10 | Facturación | Dependencia de detalles para registrar borradores. | Repetición de datos generales de factura. | Pérdida de información de factura. | factura y detalle_factura |

## 8. Relación entre anomalías y dependencias funcionales

| Dependencia problemática en una estructura hipotética | Tipo de dependencia | Solución |
|---|---|---|
| id_recepcion → id_productor → nombre_productor | Transitiva | Separar productor de recepcion_leche. |
| id_tanque → id_centro → nombre_centro | Transitiva | Separar centro_acopio de tanque. |
| id_recepcion → cantidad_recibida, dentro de una relación con clave compuesta de recepción y tanque | Parcial | Separar recepcion_leche de almacenamiento. |
| id_prueba → id_tipo_prueba → categoria | Transitiva | Separar tipo_prueba de prueba_calidad. |
| id_lote → id_producto → nombre_producto | Transitiva | Separar producto de lote_produccion. |
| id_consumo → id_insumo → unidad_medida | Transitiva | Separar insumo de consumo_insumo. |
| id_lote → fecha_vencimiento, dentro de una relación con clave candidata compuesta por lote y ubicación | Parcial | Separar lote_produccion de inventario. |
| id_pedido → id_cliente → nombre_cliente | Transitiva | Separar cliente de pedido. |
| id_entrega → id_ruta → origen | Transitiva | Separar ruta de entrega. |
| id_detalle_factura → id_factura → numero_factura | Transitiva | Separar factura de detalle_factura. |

La separación de estas estructuras contribuye a prevenir anomalías mediante la organización de los atributos según sus dependencias funcionales.

## 9. Redundancias y riesgos adicionales

### 9.1. Capacidad del centro de acopio

Si capacidad_almacenamiento corresponde exactamente a la suma de las capacidades de los tanques, almacenar ambos valores puede generar inconsistencias.

Ejemplo:

| Tanque | Capacidad |
|---|---:|
| Tanque 201 | 2000 litros |
| Tanque 202 | 3000 litros |
| Total calculado | 5000 litros |

Si el centro registra una capacidad de 4500 litros, existiría una diferencia que deberá justificarse.

La solución dependerá de si la capacidad del centro representa un límite operativo independiente o un valor derivado.

### 9.2. Totales de pedidos y facturas

Almacenar simultáneamente los valores de las líneas y los totales calculados puede generar inconsistencias cuando se modifican las cantidades o precios.

Se propone calcular los totales mediante consultas o vistas, considerando las reglas de redondeo y conservación de documentos fiscales.

### 9.3. Cantidades disponibles en inventario

La cantidad disponible puede presentar inconsistencias cuando las operaciones de producción, despacho o devolución no se registran correctamente.

Se requiere establecer operaciones transaccionales y controles de concurrencia.

La normalización por sí sola no garantiza que los saldos de inventario sean correctos.

### 9.4. Resultados y aprobación de pruebas

Si el estado de aprobación depende exclusivamente del tipo de prueba y su resultado, podría existir una dependencia funcional adicional.

Sin embargo, si la aprobación constituye una decisión histórica que considera condiciones adicionales, su almacenamiento puede estar justificado.

Esta condición requiere validación.

### 9.5. Precio unitario de facturación

El precio unitario registrado en detalle_factura puede representar un valor histórico propio de la facturación.

Si se establece que siempre debe coincidir con el precio de detalle_pedido, deberá analizarse la necesidad de conservarlo de manera independiente.

### 9.6. Asociación entre factura y detalle de pedido

La propuesta de una factura por pedido implica que un detalle de pedido solamente puede estar asociado a la factura correspondiente a ese pedido.

Si se permite repetir el mismo detalle de pedido en varias líneas de facturación, la asociación con id_factura podría constituir una dependencia problemática.

Esta situación deberá resolverse mediante la revisión de las claves candidatas y la estructura de detalle_factura.

## 10. Medidas propuestas para prevenir anomalías

| Medida | Propósito |
|---|---|
| Separación de entidades | Evitar almacenar información descriptiva en múltiples relaciones transaccionales. |
| Claves primarias | Identificar de manera única cada registro. |
| Claves candidatas | Reconocer otras combinaciones que garantizan la unicidad. |
| Claves foráneas | Mantener la integridad referencial. |
| Restricciones UNIQUE | Evitar duplicidades no permitidas. |
| Restricciones NOT NULL | Garantizar el registro de información obligatoria. |
| Restricciones CHECK | Validar dominios, cantidades y condiciones de los atributos. |
| Transacciones | Garantizar la consistencia de operaciones relacionadas. |
| Consultas y vistas | Calcular información derivada cuando corresponda. |
| Políticas de eliminación | Evitar pérdidas involuntarias de información histórica. |
| Normalización | Reducir redundancias asociadas con dependencias funcionales problemáticas. |

## 11. Aplicación de la primera forma normal (1FN)

Pendiente de desarrollo.

Se verificará que los atributos contengan valores individuales dentro de sus dominios y que no existan grupos repetitivos ni listas de valores almacenadas en un mismo atributo.

## 12. Aplicación de la segunda forma normal (2FN)

Pendiente de desarrollo.

Se analizará que la totalidad de los atributos no primos dependan completamente de todas las claves candidatas, prestando especial atención a las claves compuestas.

## 13. Aplicación de la tercera forma normal (3FN)

Pendiente de desarrollo.

Se verificará que, para cada dependencia funcional no trivial X → A, X constituya una superclave o A sea un atributo primo.

Se revisarán especialmente las dependencias adicionales identificadas en detalle_factura y las condiciones relacionadas con los resultados de calidad y las fechas de vencimiento.

## 14. Esquema relacional normalizado

Pendiente de consolidación después de aplicar las tres primeras formas normales.

## 15. Resultados del análisis de anomalías

| Elemento evaluado | Resultado |
|---|---|
| Procesos empresariales analizados | 10 |
| Tipos de anomalías estudiados | 3 |
| Ejemplos hipotéticos de anomalías de inserción | 10 |
| Ejemplos hipotéticos de anomalías de actualización | 10 |
| Ejemplos hipotéticos de anomalías de eliminación | 10 |
| Total de ejemplos de anomalías | 30 |
| Riesgos adicionales identificados | 6 |
| Análisis de anomalías | Desarrollado |
| Primera forma normal | Pendiente |
| Segunda forma normal | Pendiente |
| Tercera forma normal | Pendiente |
| Esquema relacional normalizado definitivo | Pendiente |
| Pruebas sobre una base de datos implementada | No realizadas |

## 16. Conclusiones preliminares

El análisis permitió identificar las posibles consecuencias de almacenar información redundante dentro de estructuras que combinan datos descriptivos y transaccionales.

Los ejemplos desarrollados evidencian que las anomalías de inserción, actualización y eliminación pueden afectar la consistencia, disponibilidad y conservación de la información empresarial.

La separación de entidades propuesta en el esquema relacional contribuye a prevenir estas situaciones y facilita la administración independiente de los datos.

Sin embargo, la ausencia de determinadas anomalías no constituye por sí sola una demostración del cumplimiento de las formas normales.

Por esta razón, se requiere continuar con el análisis formal de las dependencias funcionales y las claves candidatas, con el propósito de consolidar un esquema relacional normalizado hasta tercera forma normal.

## 17. Referencias

Bedoya Toro, P. A. (2026). *Proyecto integrador y Saber 1: Modelado y normalización de datos relacionales*. Institución Universitaria Antonio José Camacho.

Grupo 5. (2026). *Documento de requerimientos – TID-A1, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Reglas de negocio – TID-A1 y TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Modelo entidad-relación corregido – TID-A1 y TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Esquema relacional – TID-A2, versión 1.0*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Análisis de dependencias funcionales – TID-A2, versión 1.0*. Proyecto integrador Lácteos del Valle S.A.S.

---

[Volver al inicio](../README.md) |
[Requerimientos](../documentacion/requerimientos.md) |
[Reglas de negocio](../documentacion/reglas-de-negocio.md) |
[Modelo entidad-relación](modelo-entidad-relacion.md) |
[Esquema relacional](esquema-relacional.md) |
[Dependencias funcionales](dependencias-funcionales.md) |
[Bitácora](../bitacora.md)
