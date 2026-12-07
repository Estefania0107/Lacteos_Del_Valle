
# Análisis de anomalías y normalización – TID-A2

## Lácteos del Valle S.A.S.

**Institución:** Institución Universitaria Antonio José Camacho  
**Programa:** Especialización en Gestión de Bases de Datos  
**Asignatura:** Modelado y Construcción de Bases de Datos Relacionales  
**Docente:** Paola Andrea Bedoya Toro  
**Grupo:** 5 
**Versión:** 1.1  
**Fecha:** 7 de diciembre de 2026  
**Estado:** Análisis de anomalías y normalización hasta tercera forma normal desarrollados bajo las reglas y supuestos documentados. Pendiente de validación definitiva.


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

### 11.1. Definición

Una relación se encuentra en primera forma normal cuando sus atributos contienen valores individuales dentro de sus respectivos dominios y no existen grupos repetitivos ni conjuntos de valores almacenados dentro de un mismo atributo.

Para el esquema relacional de Lácteos del Valle S.A.S. se establecen los siguientes criterios:

- Cada atributo representa una característica específica.
- Cada registro puede identificarse de manera única.
- No se almacenan listas de identificadores en una misma columna.
- No se utilizan columnas repetitivas para representar múltiples asociaciones.
- Las relaciones de muchos a muchos se representan mediante tablas independientes.

### 11.2. Ejemplo de estructura no normalizada

Una recepción de leche podría representarse incorrectamente de la siguiente manera:

| id_recepcion | cantidad_recibida | tanques | cantidades_almacenadas |
|---|---:|---|---|
| 1001 | 1000 | 201, 202 | 600, 400 |

Esta estructura contiene varios valores en los atributos tanques y cantidades_almacenadas.

Además, dificulta la identificación de las cantidades correspondientes a cada tanque.

### 11.3. Transformación a primera forma normal

Se separa la información general de la recepción de los registros individuales de almacenamiento.

**Relación recepcion_leche — extracto ilustrativo:**

| id_recepcion | cantidad_litros |
|---|---:|
| 1001 | 1000 |

**Relación almacenamiento — extracto ilustrativo:**

| id_almacenamiento | id_recepcion | id_tanque | cantidad_litros |
|---|---|---|---:|
| 501 | 1001 | 201 | 600 |
| 502 | 1001 | 202 | 400 |

Cada registro de almacenamiento contiene un único identificador de tanque y una cantidad individual.

La separación también contribuye a evitar dependencias parciales y redundancias.

### 11.4. Aplicación en otros procesos

| Proceso | Estructura incorrecta | Solución aplicada |
|---|---|---|
| Productores y fincas | Almacenar varios productores en una columna de finca. | Crear finca_productor. |
| Almacenamiento | Almacenar varios tanques en una recepción. | Crear almacenamiento. |
| Control de calidad | Almacenar varias pruebas en una columna. | Crear prueba_calidad. |
| Producción | Almacenar varios orígenes de leche en un lote. | Crear detalle_lote. |
| Consumo de insumos | Almacenar listas de insumos en un lote. | Crear consumo_insumo. |
| Inventarios | Almacenar varias ubicaciones en un atributo. | Crear registros individuales de inventario. |
| Pedidos | Almacenar varios lotes en una columna. | Crear detalle_pedido. |
| Entregas | Almacenar varias líneas entregadas en una columna. | Crear detalle_entrega. |
| Facturación | Almacenar varias líneas facturadas en una columna. | Crear detalle_factura. |

### 11.5. Verificación de primera forma normal

Las 23 relaciones del esquema propuesto presentan atributos individuales y estructuras independientes para representar asociaciones múltiples.

Los atributos de contacto, como telefono y correo, se consideran de valor único por registro. Si posteriormente se requiere almacenar varios números o correos, deberán incorporarse relaciones adicionales.

El atributo resultado de prueba_calidad representa un resultado individual, no una lista de resultados.

Por lo tanto, las 23 relaciones cumplen estructuralmente con la primera forma normal bajo los dominios definidos.

## 12. Aplicación de la segunda forma normal (2FN)

### 12.1. Definición

Una relación se encuentra en segunda forma normal cuando:

- Cumple con la primera forma normal.
- Ningún atributo no primo depende funcionalmente de una parte propia de alguna clave candidata.

Un atributo no primo es aquel que no pertenece a ninguna clave candidata.

La evaluación debe considerar todas las claves candidatas, incluyendo las alternativas, y no solamente la clave primaria.

### 12.2. Ejemplo de dependencia parcial

Supóngase la siguiente relación:

```text
finca_productor_no_normalizada(
    id_finca,
    id_productor,
    nombre_finca,
    nombre_productor,
    es_administrador
)
```

Clave candidata compuesta:

```text
(id_finca, id_productor)
```

Dependencias funcionales:

```text
id_finca → nombre_finca

id_productor → nombre_productor

(id_finca, id_productor) → es_administrador
```

Los atributos nombre_finca y nombre_productor dependen solamente de una parte de la clave candidata compuesta.

Por esta razón, la estructura no cumple segunda forma normal.

### 12.3. Transformación a segunda forma normal

Se realiza la separación en tres relaciones.

```text
finca(
    id_finca,
    nombre,
    municipio,
    direccion,
    capacidad_produccion
)

productor(
    id_productor,
    documento,
    nombre,
    telefono,
    correo,
    estado
)

finca_productor(
    id_finca,
    id_productor,
    es_administrador
)
```

En finca_productor se conserva únicamente el atributo que describe la asociación.

La dependencia funcional resultante es:

```text
(id_finca, id_productor) → es_administrador
```

El atributo es_administrador depende de la combinación completa.

### 12.4. Evaluación de relaciones con claves candidatas compuestas

#### A. finca_productor

Clave candidata:

```text
(id_finca, id_productor)
```

Dependencia funcional:

```text
(id_finca, id_productor) → es_administrador
```

La condición administrativa depende de la asociación específica entre el productor y la finca.

Resultado: cumple 2FN bajo las reglas propuestas.

#### B. detalle_lote

Clave candidata:

```text
(id_lote, id_almacenamiento)
```

Dependencia funcional:

```text
(id_lote, id_almacenamiento) → cantidad_litros_utilizados
```

La cantidad utilizada depende del lote y del almacenamiento correspondiente.

Resultado: cumple 2FN bajo las reglas propuestas.

#### C. inventario

Claves candidatas:

```text
id_inventario

(id_lote, ubicacion)
```

Dependencias funcionales:

```text
id_inventario → id_lote, ubicacion,
                cantidad_disponible, fecha_actualizacion

(id_lote, ubicacion) → id_inventario,
                       cantidad_disponible,
                       fecha_actualizacion
```

La cantidad disponible y la fecha de actualización dependen de la combinación completa entre el lote y la ubicación.

Resultado: cumple 2FN bajo la restricción de una existencia por lote y ubicación.

#### D. detalle_entrega

Clave candidata:

```text
(id_entrega, id_detalle)
```

Dependencia funcional:

```text
(id_entrega, id_detalle) → cantidad_entregada
```

La cantidad entregada depende de la entrega y de la línea del pedido correspondiente.

Resultado: cumple 2FN bajo la propuesta de entregas parciales.

### 12.5. Evaluación general de segunda forma normal

| Relación | Tipo de clave candidata | Dependencia parcial identificada | Resultado |
|---|---|---|---|
| productor | Simple | No | Cumple |
| finca | Simple | No | Cumple |
| finca_productor | Compuesta | No | Cumple |
| centro_acopio | Simple | No | Cumple |
| tanque | Simple | No | Cumple |
| ruta | Simple | No | Cumple |
| recepcion_leche | Simple | No | Cumple |
| almacenamiento | Simple | No | Cumple |
| tipo_prueba | Simple | No | Cumple |
| prueba_calidad | Simple | No | Cumple |
| producto | Simple | No | Cumple |
| lote_produccion | Simple | No | Cumple |
| detalle_lote | Compuesta | No | Cumple |
| insumo | Simple | No | Cumple |
| consumo_insumo | Simple | No | Cumple |
| inventario | Simple y compuesta | No | Cumple |
| cliente | Simple | No | Cumple |
| pedido | Simple | No | Cumple |
| detalle_pedido | Simple | No | Cumple |
| entrega | Simple | No | Cumple |
| detalle_entrega | Compuesta | No | Cumple |
| factura | Simple | No | Cumple |
| detalle_factura | Simple | No | Cumple |

### 12.6. Resultado de segunda forma normal

Bajo las dependencias funcionales y las claves candidatas actualmente identificadas, las 23 relaciones cumplen segunda forma normal.

No se identifican dependencias parciales de atributos no primos.

Este resultado deberá revisarse si posteriormente se establecen nuevas claves candidatas compuestas o dependencias funcionales adicionales.

## 13. Aplicación de la tercera forma normal (3FN)

### 13.1. Definición

Una relación se encuentra en tercera forma normal cuando, para cada dependencia funcional no trivial:

```text
X → A
```

Se cumple al menos una de las siguientes condiciones:

- X constituye una superclave de la relación.
- A es un atributo primo, es decir, pertenece a alguna clave candidata.

La tercera forma normal permite reducir las dependencias transitivas problemáticas y las redundancias asociadas con ellas.

### 13.2. Ejemplo de dependencia transitiva

Supóngase la siguiente estructura:

```text
tanque_no_normalizado(
    id_tanque,
    id_centro,
    nombre_centro,
    municipio,
    codigo_tanque,
    capacidad_litros,
    estado
)
```

Dependencias funcionales:

```text
id_tanque → id_centro

id_centro → nombre_centro, municipio
```

Por transitividad:

```text
id_tanque → nombre_centro, municipio
```

El atributo id_centro no constituye una superclave de tanque_no_normalizado.

Los atributos nombre_centro y municipio no forman parte de las claves candidatas identificadas.

Por lo tanto, la estructura presenta una dependencia que incumple tercera forma normal.

### 13.3. Transformación a tercera forma normal

Se separa la información en las siguientes relaciones:

```text
centro_acopio(
    id_centro,
    nombre,
    municipio,
    direccion,
    capacidad_almacenamiento
)

tanque(
    id_tanque,
    id_centro,
    codigo_tanque,
    capacidad_litros,
    estado
)
```

Las dependencias funcionales quedan organizadas de la siguiente manera:

```text
id_centro → nombre, municipio,
            direccion, capacidad_almacenamiento

id_tanque → id_centro, codigo_tanque,
            capacidad_litros, estado

codigo_tanque → id_tanque, id_centro,
                capacidad_litros, estado
```

Los determinantes identificados corresponden a claves candidatas de sus respectivas relaciones.

### 13.4. Separaciones aplicadas en el modelo

| Información redundante potencial | Relación independiente | Relación que conserva la referencia |
|---|---|---|
| Datos del productor | productor | finca_productor |
| Datos de la finca | finca | finca_productor |
| Datos del centro de acopio | centro_acopio | tanque |
| Datos de recepción | recepcion_leche | almacenamiento |
| Categoría y unidad de prueba | tipo_prueba | prueba_calidad |
| Datos del producto | producto | lote_produccion |
| Datos del insumo | insumo | consumo_insumo |
| Información del lote | lote_produccion | inventario |
| Datos del cliente | cliente | pedido |
| Información de la ruta | ruta | entrega |
| Información general de factura | factura | detalle_factura |

Estas separaciones permiten conservar los atributos descriptivos en las relaciones donde se encuentran sus determinantes naturales.

### 13.5. Resolución de la dependencia funcional en detalle_factura

Durante el análisis de dependencias funcionales se identificó una situación que requiere una decisión adicional.

La estructura propuesta inicialmente es:

```text
detalle_factura(
    id_detalle_factura,
    id_factura,
    id_detalle,
    cantidad_facturada,
    precio_unitario,
    tasa_impuesto
)
```

Dependencia funcional principal:

```text
id_detalle_factura → id_factura, id_detalle,
                     cantidad_facturada,
                     precio_unitario, tasa_impuesto
```

Bajo la propuesta de una factura por pedido y la obligación de que los detalles facturados pertenezcan al pedido correspondiente, también se establece:

```text
id_detalle → id_factura
```

Si se permite repetir un detalle de pedido en varias líneas de facturación, id_detalle no constituye una superclave.

En ese escenario, id_factura es un atributo no primo determinado por un atributo que no constituye una superclave.

Por lo tanto, la relación incumpliría tercera forma normal.

#### Alternativa 1. Establecer una única línea de facturación por detalle de pedido

Se propone incorporar la siguiente restricción:

```text
UNIQUE(id_detalle)
```

El atributo id_detalle deberá ser obligatorio.

Con esta restricción, cada detalle del pedido podrá aparecer como máximo una vez en detalle_factura.

Las claves candidatas serían:

```text
id_detalle_factura

id_detalle
```

Las dependencias funcionales resultantes serían:

```text
id_detalle_factura → id_factura, id_detalle,
                     cantidad_facturada,
                     precio_unitario, tasa_impuesto

id_detalle → id_detalle_factura, id_factura,
             cantidad_facturada,
             precio_unitario, tasa_impuesto
```

En ambos casos, los determinantes corresponden a claves candidatas.

Esta alternativa permite conservar las 23 relaciones y los atributos existentes.

#### Alternativa 2. Permitir varias líneas de facturación por detalle de pedido

Si la empresa requiere dividir un detalle de pedido en varias líneas de facturación, no deberá establecerse UNIQUE(id_detalle).

Bajo la regla de una factura por pedido, podría eliminarse id_factura de detalle_factura y obtener la factura correspondiente mediante la relación entre detalle_pedido, pedido y factura.

Esta alternativa requiere establecer controles adicionales para garantizar que exista la factura correspondiente y que no se registren líneas facturadas sin una factura válida.

Si además se permite emitir varias facturas por pedido, será necesario revisar nuevamente las dependencias funcionales y la estructura de facturación.

#### Decisión de diseño propuesta

Para el alcance académico actual se selecciona provisionalmente la alternativa 1.

Se propone establecer una única línea de facturación por cada detalle del pedido.

La decisión se fundamenta en:

- Mantener la propuesta de una factura por pedido.
- Conservar las 23 relaciones existentes.
- Evitar duplicidades en las líneas facturadas.
- Garantizar que id_detalle constituya una clave candidata.
- Resolver la dependencia funcional problemática identificada.

La decisión deberá ser validada por los integrantes del grupo y contrastada con las necesidades operativas de la empresa.

No se presenta como una regla empresarial confirmada.

### 13.6. Estructura normalizada propuesta de detalle_factura

| Atributo | Tipo de dato | Restricción |
|---|---|---|
| id_detalle_factura | INTEGER | PK, NN |
| id_factura | INTEGER | FK, NN |
| id_detalle | INTEGER | FK, UQ, NN |
| cantidad_facturada | NUMERIC(14,3) | NN, CHECK |
| precio_unitario | NUMERIC(14,2) | NN, CHECK |
| tasa_impuesto | NUMERIC(7,6) | NN, CHECK |

Clave primaria:

```text
id_detalle_factura
```

Clave candidata alternativa:

```text
id_detalle
```

Claves foráneas:

```text
id_factura → factura(id_factura)

id_detalle → detalle_pedido(id_detalle)
```

Restricción adicional propuesta:

```sql
UNIQUE (id_detalle)
```

La restricción se presenta como parte del diseño lógico y todavía no ha sido ejecutada en un sistema gestor de bases de datos.

### 13.7. Verificación mediante cierre de atributos

Cierre de la clave primaria:

```text
{id_detalle_factura}+ = {
    id_detalle_factura,
    id_factura,
    id_detalle,
    cantidad_facturada,
    precio_unitario,
    tasa_impuesto
}
```

Cierre de la clave candidata alternativa:

```text
{id_detalle}+ = {
    id_detalle_factura,
    id_factura,
    id_detalle,
    cantidad_facturada,
    precio_unitario,
    tasa_impuesto
}
```

Ambos atributos determinan la totalidad de la relación bajo la restricción propuesta.

Por lo tanto, ambos constituyen claves candidatas.

La dependencia id_detalle → id_factura deja de representar un incumplimiento de tercera forma normal porque su determinante constituye una superclave.

### 13.8. Revisión de otras dependencias potenciales

#### A. Capacidad de almacenamiento del centro de acopio

Se conserva provisionalmente capacidad_almacenamiento como un límite operativo declarado e independiente.

Si se confirma que corresponde exactamente a la suma de las capacidades de los tanques, se recomienda calcularla mediante una consulta o vista.

Esta situación representa una posible redundancia entre relaciones, aunque no necesariamente una violación interna de tercera forma normal.

#### B. Estado de aprobación de las pruebas de calidad

Se conserva estado_aprobacion como resultado de una evaluación histórica.

Se considera provisionalmente que la aprobación puede depender de condiciones adicionales al tipo de prueba y al resultado registrado.

Si se confirma la dependencia:

```text
(id_tipo_prueba, resultado) → estado_aprobacion
```

Deberá revisarse el diseño, debido a que el determinante podría no constituir una superclave.

#### C. Fecha de vencimiento del lote

Se conserva fecha_vencimiento como característica específica de cada lote.

No se presupone que todos los lotes de un producto elaborados en una misma fecha tengan necesariamente la misma fecha de vencimiento.

Si se confirma la dependencia:

```text
(id_producto, fecha_produccion) → fecha_vencimiento
```

Deberá evaluarse una separación adicional o el cálculo del atributo.

#### D. Precio unitario facturado

Se conserva precio_unitario como valor histórico propio de la facturación.

Si debe coincidir obligatoriamente con el precio del pedido, será necesario evaluar si su almacenamiento independiente está justificado.

Con la nueva clave candidata id_detalle, esta dependencia no incumpliría por sí misma tercera forma normal dentro de detalle_factura.

Sin embargo, podría generar redundancia entre detalle_pedido y detalle_factura.

#### E. Motivo de rechazo de una recepción

El atributo estado condiciona la obligatoriedad de motivo_rechazo.

Sin embargo, una recepción rechazada puede presentar diferentes motivos.

Por lo tanto, no se establece una dependencia funcional general de estado hacia motivo_rechazo.

La condición se controla mediante una restricción de integridad.

### 13.9. Matriz de verificación de las formas normales

| Relación | 1FN | 2FN | 3FN propuesta | Observación |
|---|---|---|---|---|
| productor | Sí | Sí | Sí | Documento como clave alternativa. |
| finca | Sí | Sí | Sí | Atributos dependientes de id_finca. |
| finca_productor | Sí | Sí | Sí | Dependencia completa de la clave compuesta. |
| centro_acopio | Sí | Sí | Sí | Capacidad operativa independiente, pendiente de validación. |
| tanque | Sí | Sí | Sí | Código único y datos del centro separados. |
| ruta | Sí | Sí | Sí | Información dependiente de id_ruta. |
| recepcion_leche | Sí | Sí | Sí | Datos descriptivos separados. |
| almacenamiento | Sí | Sí | Sí | Operaciones de almacenamiento independientes. |
| tipo_prueba | Sí | Sí | Sí | Catálogo de pruebas independiente. |
| prueba_calidad | Sí | Sí | Condicional | Validar las reglas de aprobación. |
| producto | Sí | Sí | Sí | Información descriptiva independiente. |
| lote_produccion | Sí | Sí | Condicional | Validar las reglas de vencimiento. |
| detalle_lote | Sí | Sí | Sí | Dependencia completa de la clave compuesta. |
| insumo | Sí | Sí | Sí | Catálogo independiente. |
| consumo_insumo | Sí | Sí | Sí | Consumos identificados individualmente. |
| inventario | Sí | Sí | Sí | Unicidad por lote y ubicación. |
| cliente | Sí | Sí | Sí | Información descriptiva independiente. |
| pedido | Sí | Sí | Sí | Datos del cliente separados. |
| detalle_pedido | Sí | Sí | Sí | Precio correspondiente a la transacción. |
| entrega | Sí | Sí | Sí | Datos de ruta y pedido separados. |
| detalle_entrega | Sí | Sí | Sí | Dependencia completa de la clave compuesta. |
| factura | Sí | Sí | Sí | Claves candidatas según las reglas propuestas. |
| detalle_factura | Sí | Sí | Condicional | Requiere incorporar UNIQUE(id_detalle). |

### 13.10. Resultado de tercera forma normal

El análisis establece que las 23 relaciones pueden cumplir tercera forma normal bajo las dependencias funcionales y las decisiones de diseño propuestas.

Para consolidar este resultado se requiere:

- Incorporar la restricción UNIQUE(id_detalle) en detalle_factura.
- Validar las reglas de aprobación de las pruebas de calidad.
- Validar las reglas de determinación de las fechas de vencimiento.
- Confirmar las demás condiciones operativas y restricciones de unicidad documentadas.

El cumplimiento se presenta como una demostración lógica condicionada a las dependencias funcionales establecidas.

No constituye una certificación de una base de datos implementada.

## 14. Esquema relacional normalizado propuesto

### 14.1. Convenciones

- PK: clave primaria.
- FK: clave foránea.
- UQ: restricción de unicidad.
- PK compuesta: clave primaria conformada por varios atributos.
- FK compuesta: clave foránea conformada por varios atributos.

### 14.2. Relaciones normalizadas

```text
productor(
    id_productor PK,
    documento UQ,
    nombre,
    telefono,
    correo,
    estado
)

finca(
    id_finca PK,
    nombre,
    municipio,
    direccion,
    capacidad_produccion
)

finca_productor(
    id_finca PK FK,
    id_productor PK FK,
    es_administrador
)

centro_acopio(
    id_centro PK,
    nombre,
    municipio,
    direccion,
    capacidad_almacenamiento
)

tanque(
    id_tanque PK,
    id_centro FK,
    codigo_tanque UQ,
    capacidad_litros,
    estado
)

ruta(
    id_ruta PK,
    origen,
    destino,
    tipo_ruta,
    descripcion
)

recepcion_leche(
    id_recepcion PK,
    id_finca,
    id_productor,
    id_centro FK,
    id_ruta FK,
    numero_acta,
    fecha_hora_recepcion,
    cantidad_litros,
    temperatura_recepcion,
    estado,
    motivo_rechazo,
    FK (id_finca, id_productor)
)

almacenamiento(
    id_almacenamiento PK,
    id_recepcion FK,
    id_tanque FK,
    cantidad_litros,
    fecha_hora_ingreso,
    fecha_hora_salida
)

tipo_prueba(
    id_tipo_prueba PK,
    nombre,
    categoria,
    unidad_medida
)

prueba_calidad(
    id_prueba PK,
    id_recepcion FK,
    id_tipo_prueba FK,
    fecha_hora,
    resultado,
    estado_aprobacion,
    observaciones
)

producto(
    id_producto PK,
    nombre,
    descripcion,
    categoria,
    unidad_medida,
    precio_referencia
)

lote_produccion(
    id_lote PK,
    id_producto FK,
    codigo_lote UQ,
    fecha_produccion,
    fecha_vencimiento,
    cantidad_producida,
    estado
)

detalle_lote(
    id_lote PK FK,
    id_almacenamiento PK FK,
    cantidad_litros_utilizados
)

insumo(
    id_insumo PK,
    nombre,
    descripcion,
    unidad_medida
)

consumo_insumo(
    id_consumo PK,
    id_lote FK,
    id_insumo FK,
    cantidad_utilizada
)

inventario(
    id_inventario PK,
    id_lote FK,
    ubicacion,
    cantidad_disponible,
    fecha_actualizacion,
    UQ (id_lote, ubicacion)
)

cliente(
    id_cliente PK,
    identificacion,
    nombre,
    tipo_cliente,
    direccion,
    telefono,
    correo
)

pedido(
    id_pedido PK,
    id_cliente FK,
    fecha_pedido,
    estado
)

detalle_pedido(
    id_detalle PK,
    id_pedido FK,
    id_lote FK,
    cantidad,
    precio_unitario
)

entrega(
    id_entrega PK,
    id_pedido FK,
    id_ruta FK,
    fecha_entrega,
    estado
)

detalle_entrega(
    id_entrega PK FK,
    id_detalle PK FK,
    cantidad_entregada
)

factura(
    id_factura PK,
    id_pedido FK UQ,
    numero_factura UQ,
    fecha_emision,
    estado
)

detalle_factura(
    id_detalle_factura PK,
    id_factura FK,
    id_detalle FK UQ,
    cantidad_facturada,
    precio_unitario,
    tasa_impuesto
)
```

En las relaciones finca_productor, detalle_lote y detalle_entrega, los atributos marcados como PK forman conjuntamente una única clave primaria compuesta.

La clave foránea compuesta de recepcion_leche referencia finca_productor(id_finca, id_productor).

La restricción UQ de id_detalle en detalle_factura corresponde a la nueva decisión de normalización propuesta.

### 14.3. Resumen de claves candidatas alternativas

| Relación | Clave candidata alternativa |
|---|---|
| productor | documento |
| tanque | codigo_tanque |
| lote_produccion | codigo_lote |
| inventario | (id_lote, ubicacion) |
| factura | numero_factura |
| factura | id_pedido |
| detalle_factura | id_detalle |

Total de claves candidatas alternativas propuestas: 7.

Total de claves primarias: 23.

Total de claves candidatas propuestas: 30.

### 14.4. Conservación de las relaciones

El proceso de normalización conserva las 23 relaciones del esquema relacional anterior.

No se requiere incorporar nuevas entidades para resolver la dependencia identificada en detalle_factura, siempre que se acepte la nueva restricción de unicidad.

La cantidad de claves primarias y foráneas permanece sin modificaciones.

## 15. Descomposición sin pérdida de información

### 15.1. Concepto

Una descomposición es sin pérdida cuando las relaciones resultantes pueden combinarse mediante sus atributos comunes para reconstruir los registros de la estructura original, sin generar registros espurios.

### 15.2. Ejemplo de centros de acopio y tanques

Estructura hipotética original:

```text
R(
    id_tanque,
    id_centro,
    nombre_centro,
    municipio,
    capacidad_litros
)
```

Descomposición:

```text
R1(
    id_centro,
    nombre_centro,
    municipio
)

R2(
    id_tanque,
    id_centro,
    capacidad_litros
)
```

Atributo común:

```text
id_centro
```

Dependencia funcional:

```text
id_centro → nombre_centro, municipio
```

El atributo común determina todos los atributos de R1.

Por lo tanto, esta descomposición binaria cumple la condición de unión sin pérdida.

### 15.3. Preservación de dependencias funcionales

Las dependencias originales del ejemplo pueden verificarse en las relaciones resultantes:

```text
R1:

id_centro → nombre_centro, municipio
```

```text
R2:

id_tanque → id_centro, capacidad_litros
```

La separación permite conservar las dependencias funcionales principales sin repetir la información descriptiva del centro de acopio.

### 15.4. Aplicación al proyecto

El mismo criterio permite justificar las separaciones binarias de las siguientes estructuras hipotéticas:

| Relaciones resultantes | Atributo común determinante |
|---|---|
| productor y recepcion_leche | id_productor |
| centro_acopio y tanque | id_centro |
| tipo_prueba y prueba_calidad | id_tipo_prueba |
| producto y lote_produccion | id_producto |
| insumo y consumo_insumo | id_insumo |
| lote_produccion e inventario | id_lote |
| cliente y pedido | id_cliente |
| ruta y entrega | id_ruta |
| factura y detalle_factura | id_factura |

La justificación se aplica a las proyecciones de los ejemplos hipotéticos correspondientes.

En las asociaciones opcionales, como una entrega sin ruta, una consulta que deba conservar los registros sin referencia deberá utilizar una combinación externa cuando corresponda.

No se afirma que todo el esquema provenga de una única relación universal cuya descomposición haya sido demostrada formalmente.

## 16. Control de cambios derivados de la normalización

| Código | Cambio | Justificación | Estado |
|---|---|---|---|
| CN-01 | Conservar las 23 relaciones existentes. | Mantener la coherencia con el modelo corregido. | Propuesto |
| CN-02 | Incorporar UNIQUE(id_detalle) en detalle_factura. | Resolver la dependencia funcional problemática. | Pendiente de validación |
| CN-03 | Actualizar las claves candidatas alternativas de 6 a 7. | Incorporar la nueva clave candidata. | Propuesto |
| CN-04 | Actualizar el total de claves candidatas de 29 a 30. | Reflejar la nueva restricción de unicidad. | Propuesto |
| CN-05 | Conservar los precios históricos de las transacciones. | Representar los valores comerciales registrados. | Pendiente de validación |
| CN-06 | Calcular los totales de pedidos y facturas. | Evitar redundancias innecesarias. | Propuesto |
| CN-07 | Revisar la capacidad del centro de acopio. | Determinar si es independiente o derivada. | Pendiente de validación |
| CN-08 | Revisar las condiciones de aprobación de calidad. | Identificar posibles dependencias adicionales. | Pendiente de validación |
| CN-09 | Revisar las reglas de vencimiento. | Identificar posibles dependencias adicionales. | Pendiente de validación |

La restricción incorporada en detalle_factura deberá reflejarse posteriormente en el modelo entidad-relación, el esquema relacional, las reglas del negocio y el análisis de dependencias funcionales.

## 17. Resultados generales

| Elemento evaluado | Resultado |
|---|---|
| Procesos empresariales analizados | 10 |
| Tipos de anomalías estudiados | 3 |
| Ejemplos hipotéticos de anomalías | 30 |
| Riesgos adicionales identificados | 6 |
| Relaciones analizadas | 23 |
| Relaciones que cumplen estructuralmente 1FN | 23 |
| Relaciones que cumplen 2FN bajo las dependencias identificadas | 23 |
| Relaciones evaluadas para 3FN | 23 |
| Relaciones con condiciones específicas pendientes para 3FN | 3 |
| Claves primarias | 23 |
| Claves primarias simples | 20 |
| Claves primarias compuestas | 3 |
| Restricciones de clave foránea | 26 |
| Claves foráneas simples | 25 |
| Claves foráneas compuestas | 1 |
| Claves candidatas alternativas propuestas | 7 |
| Total de claves candidatas propuestas | 30 |
| Nuevas entidades requeridas | 0 |
| Nuevas restricciones de unicidad propuestas | 1 |
| Normalización lógica | Desarrollada bajo supuestos documentados |
| Validación definitiva de reglas operativas | Pendiente |
| Implementación física | Pendiente |
| Pruebas sobre una base de datos implementada | No realizadas |

## 18. Conclusiones

El análisis de anomalías permitió identificar las consecuencias que puede generar el almacenamiento redundante de información durante las operaciones de inserción, actualización y eliminación.

La aplicación de primera forma normal permitió establecer atributos individuales y eliminar estructuras con grupos repetitivos.

La evaluación de segunda forma normal permitió verificar que los atributos no primos dependen completamente de las claves candidatas identificadas.

El análisis de tercera forma normal permitió revisar las dependencias transitivas y detectar una dependencia funcional problemática en detalle_factura.

Como solución, se propone incorporar una restricción de unicidad sobre id_detalle, conservando las 23 relaciones existentes y estableciendo una nueva clave candidata alternativa.

El esquema resultante constituye una propuesta de diseño relacional normalizado hasta tercera forma normal, condicionada a las reglas del negocio y dependencias funcionales documentadas.

La siguiente etapa consiste en establecer los criterios de integridad y calidad de los datos, con el propósito de fortalecer la consistencia, trazabilidad y confiabilidad de la información empresarial.

## 19. Referencias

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

[Dependencias funcionales](dependencias-funcionales.md) |
[Bitácora](../bitacora.md)
