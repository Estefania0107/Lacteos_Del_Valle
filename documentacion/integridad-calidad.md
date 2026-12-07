
# Criterios de integridad y calidad de los datos – TID-A2

## Lácteos del Valle S.A.S.

**Institución:** Institución Universitaria Antonio José Camacho  
**Programa:** Especialización en Gestión de Bases de Datos  
**Asignatura:** Modelado y Construcción de Bases de Datos Relacionales  
**Docente:** Paola Andrea Bedoya Toro  
**Grupo:** 5  
**Versión:** 1.1  
**Fecha:** 7 de diciembre de 2026  
**Estado:** Criterios de integridad y calidad de los datos desarrollados. Pendiente de implementación y validación mediante pruebas.


### Integrantes

- Estefanía Garcés Mejía.
- María Catalina Dinas Mina.
- Handryk Ferney Riascos Mosquera.

---

## 1. Introducción

La integridad y la calidad de los datos constituyen elementos fundamentales para el funcionamiento de los sistemas de información empresariales.

En Lácteos del Valle S.A.S., la información generada durante los procesos de recepción, almacenamiento, control de calidad, producción, inventarios, distribución, comercialización y facturación debe conservar características de consistencia, exactitud, disponibilidad y trazabilidad.

El establecimiento de restricciones de integridad permite prevenir el registro de información inválida, evitar asociaciones incorrectas entre entidades y garantizar el cumplimiento de las reglas del negocio.

El presente documento establece los criterios de integridad y calidad aplicables a las 23 relaciones que conforman el esquema relacional normalizado propuesto para el proyecto integrador.

## 2. Objetivo general

Establecer los criterios de integridad y calidad de los datos del esquema relacional de Lácteos del Valle S.A.S., mediante la definición de restricciones, reglas de validación y mecanismos de control que contribuyan a garantizar la confiabilidad de la información empresarial.

## 3. Objetivos específicos

- Definir restricciones de integridad de entidad.
- Establecer criterios de integridad referencial.
- Definir restricciones de dominio.
- Establecer criterios de unicidad y obligatoriedad.
- Identificar restricciones derivadas de las reglas del negocio.
- Proponer mecanismos de validación y control transaccional.
- Prevenir inconsistencias durante las operaciones sobre los datos.
- Establecer criterios e indicadores de calidad de la información.
- Garantizar la trazabilidad de los procesos empresariales.

## 4. Fundamentos conceptuales

### 4.1. Integridad de los datos

La integridad de los datos corresponde a la conservación de la validez, consistencia y coherencia de la información durante su ciclo de vida.

Su aplicación permite garantizar que los registros cumplan las restricciones definidas en el modelo de datos y las reglas establecidas por la organización.

### 4.2. Integridad de entidad

Garantiza que cada registro pueda identificarse de manera única mediante una clave primaria.

Los atributos que conforman una clave primaria no pueden contener valores nulos ni combinaciones duplicadas.

### 4.3. Integridad referencial

Garantiza que los valores de las claves foráneas correspondan a registros existentes en las relaciones referenciadas, salvo cuando la asociación sea opcional y se permita un valor nulo.

### 4.4. Integridad de dominio

Establece los valores permitidos para cada atributo mediante tipos de datos, restricciones, rangos, formatos y condiciones de validación.

### 4.5. Integridad semántica

Garantiza que los datos cumplan las condiciones específicas de los procesos y las reglas del negocio.

Por ejemplo, impedir que una recepción de leche rechazada sea utilizada para elaborar un lote de producción.

### 4.6. Integridad transaccional

Garantiza que las operaciones relacionadas se ejecuten de manera consistente, evitando modificaciones parciales que puedan afectar la información.

### 4.7. Calidad de los datos

Corresponde al grado en que los datos satisfacen las necesidades de información de la organización y resultan adecuados para su utilización.

La calidad comprende dimensiones como exactitud, completitud, consistencia, unicidad, validez y oportunidad.

## 5. Integridad de entidad

Las 23 relaciones deberán contar con una clave primaria que permita identificar de manera única cada registro.

### 5.1. Matriz de claves primarias

| Código | Relación | Clave primaria | Tipo |
|---|---|---|---|
| IE-01 | productor | id_productor | Simple |
| IE-02 | finca | id_finca | Simple |
| IE-03 | finca_productor | id_finca, id_productor | Compuesta |
| IE-04 | centro_acopio | id_centro | Simple |
| IE-05 | tanque | id_tanque | Simple |
| IE-06 | ruta | id_ruta | Simple |
| IE-07 | recepcion_leche | id_recepcion | Simple |
| IE-08 | almacenamiento | id_almacenamiento | Simple |
| IE-09 | tipo_prueba | id_tipo_prueba | Simple |
| IE-10 | prueba_calidad | id_prueba | Simple |
| IE-11 | producto | id_producto | Simple |
| IE-12 | lote_produccion | id_lote | Simple |
| IE-13 | detalle_lote | id_lote, id_almacenamiento | Compuesta |
| IE-14 | insumo | id_insumo | Simple |
| IE-15 | consumo_insumo | id_consumo | Simple |
| IE-16 | inventario | id_inventario | Simple |
| IE-17 | cliente | id_cliente | Simple |
| IE-18 | pedido | id_pedido | Simple |
| IE-19 | detalle_pedido | id_detalle | Simple |
| IE-20 | entrega | id_entrega | Simple |
| IE-21 | detalle_entrega | id_entrega, id_detalle | Compuesta |
| IE-22 | factura | id_factura | Simple |
| IE-23 | detalle_factura | id_detalle_factura | Simple |

### 5.2. Criterios de aplicación

- Cada relación deberá poseer una única clave primaria.
- Los atributos que conforman una clave primaria serán obligatorios.
- No se permitirán claves primarias duplicadas.
- Los identificadores deberán mantenerse estables durante el ciclo de vida de los registros.
- Las claves primarias compuestas deberán garantizar la unicidad de la combinación completa.
- Los identificadores eliminados no deberán reutilizarse intencionalmente para representar registros diferentes.

### 5.3. Ejemplo de implementación propuesta

```sql
CREATE TABLE finca_productor (
    id_finca INTEGER NOT NULL,
    id_productor INTEGER NOT NULL,
    es_administrador BOOLEAN NOT NULL DEFAULT FALSE,
    PRIMARY KEY (id_finca, id_productor),
    FOREIGN KEY (id_finca)
        REFERENCES finca(id_finca),
    FOREIGN KEY (id_productor)
        REFERENCES productor(id_productor)
);
```

La clave primaria compuesta evita registrar más de una vez la misma asociación entre una finca y un productor.

El ejemplo supone que las tablas finca y productor han sido creadas previamente.

## 6. Integridad referencial

Las claves foráneas deberán garantizar la existencia de los registros relacionados y prevenir asociaciones inválidas.

### 6.1. Matriz de claves foráneas

| Código | Relación dependiente | Clave foránea | Relación referenciada | Obligatoriedad |
|---|---|---|---|---|
| IR-01 | finca_productor | id_finca | finca | Obligatoria |
| IR-02 | finca_productor | id_productor | productor | Obligatoria |
| IR-03 | tanque | id_centro | centro_acopio | Obligatoria |
| IR-04 | recepcion_leche | id_finca, id_productor | finca_productor | Obligatoria |
| IR-05 | recepcion_leche | id_centro | centro_acopio | Obligatoria |
| IR-06 | recepcion_leche | id_ruta | ruta | Opcional |
| IR-07 | almacenamiento | id_recepcion | recepcion_leche | Obligatoria |
| IR-08 | almacenamiento | id_tanque | tanque | Obligatoria |
| IR-09 | prueba_calidad | id_recepcion | recepcion_leche | Obligatoria |
| IR-10 | prueba_calidad | id_tipo_prueba | tipo_prueba | Obligatoria |
| IR-11 | lote_produccion | id_producto | producto | Obligatoria |
| IR-12 | detalle_lote | id_lote | lote_produccion | Obligatoria |
| IR-13 | detalle_lote | id_almacenamiento | almacenamiento | Obligatoria |
| IR-14 | consumo_insumo | id_lote | lote_produccion | Obligatoria |
| IR-15 | consumo_insumo | id_insumo | insumo | Obligatoria |
| IR-16 | inventario | id_lote | lote_produccion | Obligatoria |
| IR-17 | pedido | id_cliente | cliente | Obligatoria |
| IR-18 | detalle_pedido | id_pedido | pedido | Obligatoria |
| IR-19 | detalle_pedido | id_lote | lote_produccion | Obligatoria |
| IR-20 | entrega | id_pedido | pedido | Obligatoria |
| IR-21 | entrega | id_ruta | ruta | Opcional |
| IR-22 | detalle_entrega | id_entrega | entrega | Obligatoria |
| IR-23 | detalle_entrega | id_detalle | detalle_pedido | Obligatoria |
| IR-24 | factura | id_pedido | pedido | Obligatoria |
| IR-25 | detalle_factura | id_factura | factura | Obligatoria |
| IR-26 | detalle_factura | id_detalle | detalle_pedido | Obligatoria |

### 6.2. Resumen de integridad referencial

| Elemento | Cantidad |
|---|---:|
| Restricciones de clave foránea | 26 |
| Claves foráneas simples | 25 |
| Claves foráneas compuestas | 1 |
| Asociaciones obligatorias | 24 |
| Asociaciones opcionales | 2 |

### 6.3. Políticas de actualización

Se propone mantener los identificadores de las entidades como valores estables.

Las modificaciones de claves primarias referenciadas deberán restringirse para evitar inconsistencias en los registros dependientes.

Como política general se propone:

```sql
ON UPDATE RESTRICT
```

### 6.4. Políticas de eliminación

Se propone evitar la eliminación física de registros que formen parte de la trazabilidad histórica de los procesos empresariales.

Como política general para las relaciones referenciadas se establece:

```sql
ON DELETE RESTRICT
```

La eliminación en cascada solamente deberá considerarse para registros dependientes cuya eliminación se encuentre autorizada y no comprometa información histórica.

Los registros emitidos, procesados o asociados con operaciones definitivas deberán conservarse según las políticas empresariales y los requisitos legales aplicables.

### 6.5. Ejemplo de clave foránea compuesta

```sql
ALTER TABLE recepcion_leche
ADD CONSTRAINT fk_recepcion_finca_productor
FOREIGN KEY (id_finca, id_productor)
REFERENCES finca_productor(id_finca, id_productor)
ON UPDATE RESTRICT
ON DELETE RESTRICT;
```

Esta restricción garantiza que el productor registrado en una recepción se encuentre asociado con la finca de origen.

Los dos atributos deberán ser obligatorios para impedir asociaciones incompletas.

## 7. Integridad de unicidad

Las restricciones de unicidad permiten evitar registros duplicados en atributos o combinaciones de atributos que constituyen claves candidatas alternativas.

### 7.1. Matriz de restricciones UNIQUE

| Código | Relación | Atributo o combinación | Justificación |
|---|---|---|---|
| IU-01 | productor | documento | Identificar de manera única al productor. |
| IU-02 | tanque | codigo_tanque | Evitar códigos de tanque duplicados. |
| IU-03 | lote_produccion | codigo_lote | Garantizar la identificación del lote. |
| IU-04 | inventario | id_lote, ubicacion | Mantener una existencia por lote y ubicación. |
| IU-05 | factura | numero_factura | Evitar números de factura duplicados. |
| IU-06 | factura | id_pedido | Garantizar una factura por pedido, según la propuesta. |
| IU-07 | detalle_factura | id_detalle | Garantizar una línea de facturación por detalle de pedido, según la propuesta de normalización. |

Los atributos que conforman estas claves candidatas alternativas deberán ser obligatorios.

Las restricciones IU-06 e IU-07 corresponden a decisiones de diseño pendientes de validación definitiva.

### 7.2. Ejemplos de implementación

```sql
ALTER TABLE inventario
ADD CONSTRAINT uq_inventario_lote_ubicacion
UNIQUE (id_lote, ubicacion);
```

```sql
ALTER TABLE detalle_factura
ALTER COLUMN id_detalle SET NOT NULL;

ALTER TABLE detalle_factura
ADD CONSTRAINT uq_detalle_factura_detalle
UNIQUE (id_detalle);
```

La última restricción corresponde a la solución propuesta durante el análisis de tercera forma normal.

### 7.3. Restricciones pendientes de validación

| Relación | Posible restricción | Condición pendiente |
|---|---|---|
| recepcion_leche | UNIQUE(numero_acta) | Confirmar si el número de acta es globalmente único. |
| cliente | UNIQUE(identificacion) | Confirmar el sistema de identificación de clientes. |
| tipo_prueba | UNIQUE(nombre) | Confirmar la unicidad de los nombres de las pruebas. |
| consumo_insumo | UNIQUE(id_lote, id_insumo) | Determinar si se permiten consumos repetidos. |
| detalle_pedido | UNIQUE(id_pedido, id_lote) | Determinar si un lote puede repetirse en un pedido. |

Estas restricciones no se incorporan como definitivas hasta contar con la validación correspondiente.

## 8. Integridad de dominio

La integridad de dominio permite establecer los tipos de datos y las condiciones que deben cumplir los atributos.

### 8.1. Tipos de datos propuestos

| Tipo de información | Tipo de dato propuesto | Justificación |
|---|---|---|
| Identificadores | INTEGER | Representar identificadores internos. |
| Documentos de identificación | VARCHAR | Conservar caracteres y ceros iniciales. |
| Nombres | VARCHAR | Almacenar información descriptiva. |
| Teléfonos | VARCHAR | Conservar prefijos y formatos de contacto. |
| Correos electrónicos | VARCHAR | Almacenar direcciones electrónicas. |
| Descripciones | TEXT | Permitir información descriptiva de longitud variable. |
| Cantidades y capacidades | NUMERIC(14,3) | Conservar precisión decimal. |
| Valores monetarios | NUMERIC(14,2) | Evitar errores de representación de punto flotante. |
| Temperaturas | NUMERIC(5,2) | Representar valores decimales de temperatura. |
| Fechas | DATE | Registrar fechas de los procesos. |
| Fechas y horas | TIMESTAMP | Registrar eventos temporales. |
| Indicadores lógicos | BOOLEAN | Representar condiciones verdaderas o falsas. |
| Tasas de impuesto | NUMERIC(7,6) | Representar tasas mediante valores decimales. |
| Estados y categorías | VARCHAR con restricciones o catálogos | Controlar los valores permitidos. |

Los tipos de datos corresponden a una propuesta de diseño orientada a PostgreSQL.

Las longitudes, precisiones y convenciones temporales deberán revisarse durante la implementación física.

### 8.2. Matriz de restricciones de dominio

| Código | Relación | Atributo | Restricción propuesta |
|---|---|---|---|
| ID-01 | finca | capacidad_produccion | Mayor que cero. |
| ID-02 | centro_acopio | capacidad_almacenamiento | Mayor que cero. |
| ID-03 | tanque | capacidad_litros | Mayor que cero. |
| ID-04 | recepcion_leche | cantidad_litros | Mayor que cero. |
| ID-05 | recepcion_leche | temperatura_recepcion | Valor numérico dentro del dominio técnico aprobado. |
| ID-06 | almacenamiento | cantidad_litros | Mayor que cero. |
| ID-07 | almacenamiento | fecha_hora_salida | Nula o posterior a fecha_hora_ingreso. |
| ID-08 | tipo_prueba | categoria | Fisicoquímica o microbiológica. |
| ID-09 | prueba_calidad | resultado | Compatible con el tipo de prueba. |
| ID-10 | producto | precio_referencia | Mayor o igual a cero. |
| ID-11 | lote_produccion | cantidad_producida | Mayor que cero. |
| ID-12 | lote_produccion | fecha_vencimiento | Posterior a fecha_produccion. |
| ID-13 | detalle_lote | cantidad_litros_utilizados | Mayor que cero. |
| ID-14 | consumo_insumo | cantidad_utilizada | Mayor que cero. |
| ID-15 | inventario | cantidad_disponible | Mayor o igual a cero. |
| ID-16 | detalle_pedido | cantidad | Mayor que cero. |
| ID-17 | detalle_pedido | precio_unitario | Mayor o igual a cero. |
| ID-18 | ruta | tipo_ruta | Recolección o distribución. |
| ID-19 | detalle_entrega | cantidad_entregada | Mayor que cero. |
| ID-20 | detalle_factura | cantidad_facturada | Mayor que cero. |
| ID-21 | detalle_factura | precio_unitario | Mayor o igual a cero. |
| ID-22 | detalle_factura | tasa_impuesto | Entre cero y uno, inclusive. |
| ID-23 | finca_productor | es_administrador | Valor booleano obligatorio. |

Los límites técnicos de temperatura y aceptación de las pruebas de calidad deberán establecerse con base en criterios técnicos y normativos aplicables.

No se asignan valores de aceptación sin contar con información suficiente.

### 8.3. Ejemplos de restricciones CHECK

#### Cantidad de leche recibida

```sql
ALTER TABLE recepcion_leche
ADD CONSTRAINT chk_recepcion_cantidad
CHECK (cantidad_litros > 0);
```

#### Capacidad del tanque

```sql
ALTER TABLE tanque
ADD CONSTRAINT chk_tanque_capacidad
CHECK (capacidad_litros > 0);
```

#### Fechas de almacenamiento

```sql
ALTER TABLE almacenamiento
ADD CONSTRAINT chk_almacenamiento_fechas
CHECK (
    fecha_hora_salida IS NULL
    OR fecha_hora_salida > fecha_hora_ingreso
);
```

#### Fecha de vencimiento

```sql
ALTER TABLE lote_produccion
ADD CONSTRAINT chk_lote_vencimiento
CHECK (fecha_vencimiento > fecha_produccion);
```

#### Existencias disponibles

```sql
ALTER TABLE inventario
ADD CONSTRAINT chk_inventario_cantidad
CHECK (cantidad_disponible >= 0);
```

#### Tasa de impuesto

```sql
ALTER TABLE detalle_factura
ADD CONSTRAINT chk_factura_impuesto
CHECK (tasa_impuesto BETWEEN 0 AND 1);
```

Una tasa del 19 %, por ejemplo, se representaría mediante el valor decimal 0.19.

Este ejemplo explica la representación numérica y no establece una tasa tributaria obligatoria para todos los productos.

Las restricciones CHECK deberán complementarse con NOT NULL cuando el atributo sea obligatorio.

## 9. Criterios de obligatoriedad

Los atributos indispensables para identificar registros, establecer relaciones y ejecutar los procesos deberán definirse mediante restricciones NOT NULL.

### 9.1. Atributos obligatorios por relación

| Relación | Principales atributos obligatorios |
|---|---|
| productor | id_productor, documento, nombre, estado |
| finca | id_finca, nombre, municipio, direccion, capacidad_produccion |
| finca_productor | id_finca, id_productor, es_administrador |
| centro_acopio | id_centro, nombre, municipio, direccion, capacidad_almacenamiento |
| tanque | id_tanque, id_centro, codigo_tanque, capacidad_litros, estado |
| ruta | id_ruta, origen, destino, tipo_ruta |
| recepcion_leche | id_recepcion, id_finca, id_productor, id_centro, numero_acta, fecha_hora_recepcion, cantidad_litros, temperatura_recepcion, estado |
| almacenamiento | id_almacenamiento, id_recepcion, id_tanque, cantidad_litros, fecha_hora_ingreso |
| tipo_prueba | id_tipo_prueba, nombre, categoria |
| prueba_calidad | id_prueba, id_recepcion, id_tipo_prueba, fecha_hora, resultado, estado_aprobacion |
| producto | id_producto, nombre, categoria, unidad_medida, precio_referencia |
| lote_produccion | id_lote, id_producto, codigo_lote, fecha_produccion, fecha_vencimiento, cantidad_producida, estado |
| detalle_lote | id_lote, id_almacenamiento, cantidad_litros_utilizados |
| insumo | id_insumo, nombre, unidad_medida |
| consumo_insumo | id_consumo, id_lote, id_insumo, cantidad_utilizada |
| inventario | id_inventario, id_lote, ubicacion, cantidad_disponible, fecha_actualizacion |
| cliente | id_cliente, identificacion, nombre, tipo_cliente |
| pedido | id_pedido, id_cliente, fecha_pedido, estado |
| detalle_pedido | id_detalle, id_pedido, id_lote, cantidad, precio_unitario |
| entrega | id_entrega, id_pedido, estado |
| detalle_entrega | id_entrega, id_detalle, cantidad_entregada |
| factura | id_factura, id_pedido, numero_factura, fecha_emision, estado |
| detalle_factura | id_detalle_factura, id_factura, id_detalle, cantidad_facturada, precio_unitario, tasa_impuesto |

La obligatoriedad propuesta deberá revisarse según el ciclo de vida de los registros, especialmente en operaciones que admitan estados preliminares o borradores.

### 9.2. Atributos opcionales o condicionales

| Relación | Atributo | Condición |
|---|---|---|
| productor | telefono | Según disponibilidad de información de contacto. |
| productor | correo | Según disponibilidad de información de contacto. |
| ruta | descripcion | Información complementaria. |
| recepcion_leche | id_ruta | Opcional cuando no se utiliza una ruta registrada. |
| recepcion_leche | motivo_rechazo | Obligatorio cuando la recepción es rechazada. |
| almacenamiento | fecha_hora_salida | Puede ser nula mientras no se registre la salida. |
| tipo_prueba | unidad_medida | Opcional para pruebas cualitativas. |
| prueba_calidad | observaciones | Información complementaria. |
| producto | descripcion | Información complementaria. |
| insumo | descripcion | Información complementaria. |
| cliente | direccion | Condicionada por las necesidades comerciales y de entrega. |
| cliente | telefono | Según disponibilidad de información de contacto. |
| cliente | correo | Según disponibilidad de información de contacto. |
| entrega | id_ruta | Opcional cuando no se utiliza una ruta registrada. |
| entrega | fecha_entrega | Obligatoria cuando la entrega se completa. |

Los atributos opcionales deberán utilizar valores nulos cuando la información no se encuentre disponible, evitando datos ficticios utilizados únicamente para completar campos.

## 10. Integridad semántica y reglas del negocio

Las restricciones semánticas permiten controlar situaciones que no pueden resolverse exclusivamente mediante claves primarias y foráneas.

### 10.1. Matriz de controles semánticos

| Código | Regla de integridad | Relaciones involucradas | Mecanismo propuesto |
|---|---|---|---|
| IS-01 | El productor debe pertenecer a la finca registrada en la recepción. | finca_productor, recepcion_leche | FK compuesta |
| IS-02 | Cada finca debe contar con un administrador, según la propuesta. | finca, finca_productor | Índice único parcial y validación transaccional |
| IS-03 | El tanque debe pertenecer al centro de acopio de la recepción. | tanque, recepcion_leche, almacenamiento | Trigger o procedimiento |
| IS-04 | La suma de cantidades almacenadas no debe superar la cantidad recibida. | recepcion_leche, almacenamiento | Validación transaccional |
| IS-05 | La cantidad de leche presente en un tanque no debe superar su capacidad. | tanque, almacenamiento, detalle_lote | Validación de saldos y transacciones |
| IS-06 | Una recepción rechazada debe tener un motivo de rechazo. | recepcion_leche | CHECK |
| IS-07 | La leche rechazada o pendiente de aprobación no puede utilizarse en producción. | recepcion_leche, almacenamiento, detalle_lote | Trigger o procedimiento |
| IS-08 | Una recepción solamente podrá aprobarse cuando cumpla las pruebas obligatorias. | recepcion_leche, prueba_calidad, tipo_prueba | Validación de reglas de calidad |
| IS-09 | Las pruebas de calidad deben corresponder a una recepción existente. | prueba_calidad, recepcion_leche | FK |
| IS-10 | Los resultados deben ser compatibles con el tipo de prueba. | prueba_calidad, tipo_prueba | Validación de dominio |
| IS-11 | La cantidad utilizada en producción no debe superar la cantidad disponible del almacenamiento. | almacenamiento, detalle_lote | Validación transaccional |
| IS-12 | Un lote definitivo debe contar con registros de trazabilidad de la leche utilizada. | lote_produccion, detalle_lote | Validación de cambio de estado |
| IS-13 | La fecha de vencimiento debe ser posterior a la fecha de producción. | lote_produccion | CHECK |
| IS-14 | Las existencias de inventario no pueden ser negativas. | inventario | CHECK y transacción |
| IS-15 | Un pedido definitivo debe contener al menos un detalle. | pedido, detalle_pedido | Validación de cambio de estado |
| IS-16 | La cantidad entregada acumulada no puede superar la cantidad solicitada. | detalle_pedido, detalle_entrega | Validación transaccional |
| IS-17 | Los detalles de una entrega deben pertenecer al pedido correspondiente. | entrega, detalle_entrega, detalle_pedido | Trigger o procedimiento |
| IS-18 | No deben despacharse lotes vencidos. | lote_produccion, detalle_pedido, detalle_entrega | Validación previa al despacho |
| IS-19 | Las rutas asociadas a recepciones deben ser de recolección. | ruta, recepcion_leche | Trigger o procedimiento |
| IS-20 | Las rutas asociadas a entregas deben ser de distribución. | ruta, entrega | Trigger o procedimiento |
| IS-21 | Cada pedido podrá tener como máximo una factura, según la propuesta. | pedido, factura | UNIQUE |
| IS-22 | Cada detalle de pedido podrá tener como máximo una línea facturada, según la propuesta. | detalle_pedido, detalle_factura | UNIQUE |
| IS-23 | Los detalles de una factura deben pertenecer al pedido facturado. | factura, detalle_factura, detalle_pedido | Trigger o procedimiento |
| IS-24 | La cantidad facturada no puede superar la cantidad solicitada. | detalle_factura, detalle_pedido | Validación transaccional |
| IS-25 | Una factura emitida debe contener al menos una línea de facturación. | factura, detalle_factura | Validación de cambio de estado |
| IS-26 | Una entrega completada debe registrar su fecha y al menos un detalle. | entrega, detalle_entrega | Validación de cambio de estado |
| IS-27 | Los totales comerciales deben corresponder a las cantidades, precios e impuestos registrados. | detalle_pedido, detalle_factura | Consultas, vistas y reglas de cálculo |

### 10.2. Control de productores administradores

Se propone permitir como máximo un productor administrador por finca.

En PostgreSQL, esta condición puede representarse mediante un índice único parcial.

```sql
CREATE UNIQUE INDEX uq_finca_administrador
ON finca_productor (id_finca)
WHERE es_administrador = TRUE;
```

Esta restricción garantiza que una finca no tenga más de un administrador.

Sin embargo, no garantiza por sí sola que exista al menos uno.

La existencia obligatoria de un administrador deberá controlarse mediante una validación transaccional o un mecanismo diferido apropiado.

### 10.3. Control del motivo de rechazo

```sql
ALTER TABLE recepcion_leche
ADD CONSTRAINT chk_recepcion_motivo_rechazo
CHECK (
    estado <> 'rechazada'
    OR (
        motivo_rechazo IS NOT NULL
        AND TRIM(motivo_rechazo) <> ''
    )
);
```

La restricción supone que el valor utilizado para identificar una recepción rechazada es rechazada.

El catálogo definitivo de estados deberá establecerse de manera uniforme durante la implementación.

### 10.4. Control de cantidades almacenadas

La suma de las cantidades correspondientes a los registros de almacenamiento de una recepción no deberá superar la cantidad recibida.

Ejemplo ilustrativo:

| Concepto | Cantidad |
|---|---:|
| Cantidad recibida | 1000 litros |
| Almacenamiento en tanque 1 | 600 litros |
| Almacenamiento en tanque 2 | 400 litros |
| Total almacenado | 1000 litros |
| Cantidad pendiente de distribuir | 0 litros |

Si se intenta registrar un almacenamiento adicional de 100 litros, la operación deberá rechazarse.

Esta regla requiere consultar registros de otras relaciones y controlar operaciones concurrentes.

No puede garantizarse mediante una restricción CHECK convencional de PostgreSQL.

La gestión de transferencias, pérdidas y retiros parciales deberá revisarse antes de implementar el cálculo definitivo de saldos.

### 10.5. Control de cantidades utilizadas en producción

Para cada almacenamiento deberá verificarse que la cantidad acumulada utilizada en los lotes no supere la cantidad disponible.

Ejemplo ilustrativo:

| Concepto | Cantidad |
|---|---:|
| Cantidad almacenada | 600 litros |
| Cantidad utilizada en lote 1 | 300 litros |
| Cantidad utilizada en lote 2 | 200 litros |
| Cantidad restante | 100 litros |

Una solicitud adicional de 150 litros deberá rechazarse.

El ejemplo supone que no existen pérdidas, transferencias ni otros movimientos de leche.

### 10.6. Control de entregas parciales

Un pedido puede distribuirse mediante varias entregas, siempre que la cantidad total entregada no supere la cantidad solicitada.

Ejemplo:

| Concepto | Cantidad |
|---|---:|
| Cantidad solicitada | 100 unidades |
| Primera entrega | 60 unidades |
| Segunda entrega | 40 unidades |
| Total entregado | 100 unidades |
| Cantidad pendiente | 0 unidades |

Una entrega adicional de 10 unidades deberá rechazarse.

### 10.7. Control de correspondencia de facturación

La existencia de claves foráneas hacia factura y detalle_pedido no garantiza por sí sola que ambos registros correspondan al mismo pedido.

Por lo tanto, deberá verificarse que:

```text
factura.id_pedido = detalle_pedido.id_pedido
```

La condición se evalúa a partir de las referencias registradas en detalle_factura.

Este control deberá implementarse mediante un procedimiento, trigger u otro mecanismo que garantice la consistencia de la operación.

### 10.8. Control de trazabilidad

La información deberá permitir reconstruir el origen de un producto terminado mediante las siguientes relaciones:

```text
productor
    ↓
finca_productor
    ↓
recepcion_leche
    ↓
almacenamiento
    ↓
detalle_lote
    ↓
lote_produccion
    ↓
detalle_pedido
    ↓
detalle_entrega / detalle_factura
```

El proceso de trazabilidad deberá complementarse con los resultados de prueba_calidad, los registros de tanque y la información del centro de acopio.

## 11. Integridad transaccional

### 11.1. Propiedades ACID

Se propone utilizar mecanismos transaccionales que permitan conservar las siguientes propiedades:

- Atomicidad: las operaciones relacionadas se completan en su totalidad o se revierten.
- Consistencia: las operaciones mantienen las restricciones y reglas establecidas.
- Aislamiento: las transacciones concurrentes no deben generar interferencias incorrectas.
- Durabilidad: los cambios confirmados deben conservarse ante fallos, según la configuración del sistema gestor.

### 11.2. Operaciones que requieren control transaccional

| Código | Operación | Control requerido |
|---|---|---|
| IT-01 | Registro de recepción y almacenamiento | Validar cantidades y asociaciones. |
| IT-02 | Aprobación de una recepción | Verificar los resultados de calidad obligatorios. |
| IT-03 | Registro de producción | Validar y descontar la materia prima disponible. |
| IT-04 | Actualización de inventario | Evitar saldos negativos e inconsistencias. |
| IT-05 | Registro de pedidos | Verificar los detalles y condiciones comerciales. |
| IT-06 | Confirmación de entregas | Validar cantidades, vencimiento y existencias. |
| IT-07 | Emisión de facturas | Validar cantidades, referencias y unicidad. |
| IT-08 | Cambio de administrador de finca | Mantener la asociación administrativa válida. |

### 11.3. Control de concurrencia

Las operaciones que modifican cantidades disponibles deberán considerar el acceso simultáneo de diferentes usuarios.

Se propone utilizar transacciones y mecanismos de bloqueo de registros cuando corresponda.

Por ejemplo, si dos usuarios intentan despachar simultáneamente productos del mismo lote, el sistema deberá impedir que ambos utilicen una cantidad superior a la existencia disponible.

Las validaciones deberán ejecutarse dentro de la misma transacción que modifica los datos.

### 11.4. Ejemplo ilustrativo de actualización de inventario

```sql
BEGIN;

UPDATE inventario
SET cantidad_disponible = cantidad_disponible - 20,
    fecha_actualizacion = CURRENT_TIMESTAMP
WHERE id_inventario = 1
  AND cantidad_disponible >= 20;

-- Verificar que se haya actualizado exactamente una fila.
-- Registrar la operación de despacho correspondiente.
-- Confirmar únicamente si todas las validaciones son correctas.
-- En caso contrario, ejecutar ROLLBACK.

COMMIT;
```

El ejemplo representa una operación parcial de actualización de inventario.

No constituye un procedimiento completo de despacho.

La aplicación o procedimiento deberá comprobar el número de filas actualizadas y ejecutar ROLLBACK cuando no se cumplan las condiciones.

También deberá registrar el movimiento relacionado dentro de la misma transacción.

## 12. Estrategia de implementación de restricciones

| Mecanismo | Aplicación |
|---|---|
| PRIMARY KEY | Identificación única de registros. |
| FOREIGN KEY | Integridad entre relaciones. |
| UNIQUE | Prevención de duplicidades. |
| NOT NULL | Obligatoriedad de atributos. |
| CHECK | Validación de condiciones dentro de un registro. |
| DEFAULT | Asignación de valores iniciales autorizados. |
| Índices únicos parciales | Unicidad condicionada por determinados valores. |
| Triggers | Validaciones adicionales entre registros y relaciones. |
| Procedimientos y funciones | Ejecución controlada de operaciones empresariales. |
| Transacciones | Consistencia de operaciones relacionadas. |
| Consultas y vistas | Cálculo y presentación de información derivada. |
| Validaciones de aplicación | Retroalimentación al usuario y control de entradas. |

Las restricciones fundamentales deberán establecerse en el sistema gestor de bases de datos siempre que sea técnicamente posible.

Las validaciones de aplicación complementarán los controles de la base de datos, pero no deberán constituir el único mecanismo de protección de las reglas críticas.

## 13. Casos de prueba de integridad propuestos

Los siguientes casos corresponden a un plan de pruebas para una futura implementación.

| Código | Caso de prueba | Resultado esperado | Estado |
|---|---|---|---|
| PI-01 | Registrar una clave primaria duplicada. | Operación rechazada. | Pendiente |
| PI-02 | Registrar una clave primaria nula. | Operación rechazada. | Pendiente |
| PI-03 | Registrar un documento de productor duplicado. | Operación rechazada. | Pendiente |
| PI-04 | Registrar un tanque asociado a un centro inexistente. | Operación rechazada. | Pendiente |
| PI-05 | Registrar una recepción con un productor no asociado a la finca. | Operación rechazada. | Pendiente |
| PI-06 | Registrar una recepción con cantidad negativa. | Operación rechazada. | Pendiente |
| PI-07 | Registrar una recepción rechazada sin motivo. | Operación rechazada. | Pendiente |
| PI-08 | Almacenar una cantidad superior a la recibida. | Operación rechazada. | Pendiente |
| PI-09 | Superar la capacidad disponible de un tanque. | Operación rechazada. | Pendiente |
| PI-10 | Utilizar leche rechazada en producción. | Operación rechazada. | Pendiente |
| PI-11 | Registrar una fecha de vencimiento anterior a la producción. | Operación rechazada. | Pendiente |
| PI-12 | Registrar inventario con cantidad negativa. | Operación rechazada. | Pendiente |
| PI-13 | Duplicar una existencia del mismo lote y ubicación. | Operación rechazada. | Pendiente |
| PI-14 | Registrar una entrega superior a la cantidad solicitada. | Operación rechazada. | Pendiente |
| PI-15 | Despachar un lote vencido. | Operación rechazada. | Pendiente |
| PI-16 | Registrar una segunda factura para el mismo pedido. | Operación rechazada bajo la regla propuesta. | Pendiente |
| PI-17 | Duplicar una línea facturada del mismo detalle de pedido. | Operación rechazada bajo la regla propuesta. | Pendiente |
| PI-18 | Facturar un detalle perteneciente a otro pedido. | Operación rechazada. | Pendiente |
| PI-19 | Eliminar un productor con registros históricos asociados. | Operación rechazada. | Pendiente |
| PI-20 | Registrar dos administradores para una misma finca. | Operación rechazada bajo la regla propuesta. | Pendiente |
| PI-21 | Registrar una recepción válida con sus referencias correctas. | Operación aceptada. | Pendiente |
| PI-22 | Registrar una entrega parcial dentro de la cantidad solicitada. | Operación aceptada. | Pendiente |
| PI-23 | Registrar simultáneamente dos despachos que superen la existencia disponible. | No se permite superar la existencia. | Pendiente |
| PI-24 | Simular un fallo durante una operación transaccional. | Reversión de los cambios no confirmados. | Pendiente |
| PI-25 | Registrar una factura con detalles válidos. | Operación aceptada. | Pendiente |

La ejecución de estos casos deberá realizarse después de implementar las tablas, restricciones y mecanismos de validación correspondientes.

No se presentan como pruebas ejecutadas ni como resultados comprobados.


## 14. Criterios de calidad de los datos

### 14.1. Definición

La calidad de los datos corresponde al grado en que la información cumple las características necesarias para satisfacer las necesidades operativas, administrativas y estratégicas de una organización.

En Lácteos del Valle S.A.S., la calidad de los datos resulta fundamental para garantizar la trazabilidad de la leche, el seguimiento de los procesos productivos, el control de inventarios, la distribución de productos y la toma de decisiones empresariales.

La normalización y las restricciones de integridad contribuyen a mejorar la calidad de la información. Sin embargo, deben complementarse con procedimientos de validación, seguimiento y mejoramiento continuo.

### 14.2. Dimensiones de calidad

Para el proyecto integrador se establecen siete dimensiones de calidad de los datos.

| Código | Dimensión | Definición |
|---|---|---|
| CD-01 | Exactitud | Grado en que los datos representan correctamente la realidad. |
| CD-02 | Completitud | Disponibilidad de la información requerida para cada proceso. |
| CD-03 | Consistencia | Coherencia entre los datos relacionados. |
| CD-04 | Unicidad | Ausencia de registros duplicados no autorizados. |
| CD-05 | Validez | Cumplimiento de los formatos, dominios y reglas establecidos. |
| CD-06 | Oportunidad | Disponibilidad y actualización de la información dentro del tiempo requerido. |
| CD-07 | Trazabilidad | Capacidad de identificar el origen, recorrido y destino de la información. |

### 14.3. Exactitud

La exactitud permite garantizar que la información registrada corresponda con los hechos y operaciones reales de la empresa.

Criterios establecidos:

- Verificar la identificación de los productores.
- Registrar correctamente las cantidades de leche recibidas.
- Registrar las temperaturas obtenidas mediante instrumentos de medición.
- Conservar los resultados reales de las pruebas de calidad.
- Registrar las cantidades utilizadas durante la producción.
- Verificar las existencias físicas frente a las existencias registradas.
- Registrar correctamente las cantidades entregadas y facturadas.

Ejemplo:

Si una recepción corresponde a 1000 litros de leche, el sistema deberá registrar dicha cantidad y evitar diferencias injustificadas frente al documento de recepción.

La exactitud deberá comprobarse mediante fuentes independientes, documentos de soporte, instrumentos de medición y verificaciones físicas.

Una restricción de dominio no garantiza por sí sola que un dato represente correctamente la realidad.

### 14.4. Completitud

La completitud garantiza que los registros contengan la información indispensable para ejecutar los procesos empresariales.

Criterios establecidos:

- Registrar los atributos obligatorios de cada entidad.
- Identificar el productor y la finca de origen de cada recepción.
- Registrar la fecha, cantidad y estado de las recepciones.
- Incorporar el motivo cuando una recepción sea rechazada.
- Registrar los resultados obligatorios de las pruebas de calidad.
- Garantizar que los lotes definitivos tengan información sobre la materia prima utilizada.
- Garantizar que los pedidos, entregas y facturas definitivos cuenten con sus detalles correspondientes.

Los atributos opcionales no deberán considerarse incompletos cuando su ausencia se encuentre permitida por las reglas del negocio.

### 14.5. Consistencia

La consistencia garantiza que los datos relacionados no presenten contradicciones.

Criterios establecidos:

- Mantener asociaciones válidas entre productores y fincas.
- Garantizar que los tanques correspondan al centro de acopio de la recepción.
- Evitar cantidades almacenadas superiores a las cantidades recibidas.
- Evitar consumos de leche superiores a las cantidades disponibles.
- Mantener coherencia entre las fechas de producción y vencimiento.
- Garantizar que las cantidades entregadas no superen las cantidades solicitadas.
- Garantizar que las líneas facturadas correspondan al pedido asociado.
- Evitar diferencias injustificadas entre los registros comerciales y de inventario.

### 14.6. Unicidad

La unicidad permite identificar y prevenir registros duplicados que puedan afectar la confiabilidad de la información.

Criterios establecidos:

- Garantizar identificadores primarios únicos.
- Evitar documentos de productor duplicados.
- Evitar códigos de tanque duplicados.
- Evitar códigos de lote duplicados.
- Mantener una existencia por lote y ubicación.
- Evitar números de factura duplicados.
- Mantener una factura por pedido, bajo la regla propuesta.
- Mantener una línea facturada por detalle de pedido, bajo la decisión de normalización propuesta.

Las últimas dos condiciones deberán validarse antes de su implementación definitiva.

### 14.7. Validez

La validez garantiza que los datos cumplan los tipos, formatos, dominios y restricciones establecidos.

Criterios establecidos:

- Utilizar tipos de datos adecuados.
- Registrar cantidades positivas cuando corresponda.
- Impedir existencias negativas.
- Registrar fechas coherentes.
- Utilizar categorías de pruebas autorizadas.
- Diferenciar las rutas de recolección y distribución.
- Registrar estados permitidos.
- Validar los formatos de identificación y contacto cuando corresponda.
- Verificar que los resultados de calidad sean compatibles con el tipo de prueba.

Los rangos técnicos de temperatura y aceptación de las pruebas deberán definirse con base en criterios técnicos y normativos aplicables.

### 14.8. Oportunidad

La oportunidad garantiza que los datos estén disponibles y actualizados cuando sean requeridos.

Criterios establecidos:

- Registrar las recepciones durante el proceso de ingreso de la leche.
- Registrar los resultados de calidad antes de autorizar el uso de la materia prima.
- Actualizar los inventarios al confirmar las operaciones correspondientes.
- Registrar las entregas al finalizar el proceso de distribución.
- Registrar la información de facturación durante el proceso autorizado de emisión.
- Mantener actualizados los estados de los procesos empresariales.

Los tiempos máximos de actualización deberán establecerse según las necesidades operativas de la organización.

### 14.9. Trazabilidad

La trazabilidad permite reconstruir el recorrido de la materia prima desde su origen hasta la comercialización de los productos terminados.

Criterios establecidos:

- Identificar el productor y la finca de origen.
- Identificar el centro de acopio donde se recibe la leche.
- Identificar los tanques utilizados durante el almacenamiento.
- Consultar las pruebas de calidad realizadas.
- Identificar los registros de almacenamiento utilizados en cada lote.
- Identificar los productos terminados.
- Consultar los pedidos asociados con cada lote.
- Identificar las entregas realizadas.
- Consultar la información de facturación correspondiente.

La trazabilidad deberá permitir consultas en ambos sentidos:

- Desde el origen de la leche hasta los productos comercializados.
- Desde un producto comercializado hasta el origen de la materia prima utilizada.

## 15. Matriz de calidad por relación

| Relación | Criterio principal de calidad | Control propuesto |
|---|---|---|
| productor | Exactitud y unicidad | Verificación de documentos e identificación. |
| finca | Exactitud y completitud | Validación de ubicación y datos descriptivos. |
| finca_productor | Consistencia | Verificación de asociaciones y administrador. |
| centro_acopio | Exactitud y validez | Validación de capacidades y ubicación. |
| tanque | Unicidad y validez | Código único y capacidad positiva. |
| ruta | Validez | Clasificación correcta de las rutas. |
| recepcion_leche | Exactitud, completitud y trazabilidad | Validación de origen, cantidades y estados. |
| almacenamiento | Consistencia y trazabilidad | Control de cantidades, tanques y fechas. |
| tipo_prueba | Validez | Clasificación y unidades de medida autorizadas. |
| prueba_calidad | Exactitud y oportunidad | Verificación de resultados y registro oportuno. |
| producto | Completitud y validez | Validación del catálogo de productos. |
| lote_produccion | Trazabilidad y consistencia | Código único y fechas coherentes. |
| detalle_lote | Consistencia y trazabilidad | Identificación de la materia prima utilizada. |
| insumo | Exactitud y completitud | Validación de descripción y unidad de medida. |
| consumo_insumo | Exactitud y validez | Control de cantidades utilizadas. |
| inventario | Exactitud, consistencia y oportunidad | Conciliación de existencias y actualización. |
| cliente | Exactitud y completitud | Verificación de identificación y contacto. |
| pedido | Completitud y oportunidad | Registro de cliente, fecha, estado y detalles. |
| detalle_pedido | Exactitud y validez | Validación de cantidades y precios. |
| entrega | Oportunidad y trazabilidad | Registro de pedido, estado y fecha. |
| detalle_entrega | Consistencia | Control de cantidades entregadas. |
| factura | Unicidad y completitud | Número único y correspondencia con el pedido. |
| detalle_factura | Exactitud y consistencia | Validación de cantidades, precios e impuestos. |

## 16. Indicadores de calidad de los datos

### 16.1. Definición

Los indicadores de calidad permiten evaluar cuantitativamente el cumplimiento de los criterios establecidos.

Su aplicación facilita la identificación de inconsistencias, el seguimiento de problemas y la implementación de acciones de mejoramiento.

Las metas definidas en este documento corresponden a propuestas académicas y no representan resultados reales de la empresa.

### 16.2. Indicador de exactitud

**Código:** IC-01.

**Objetivo:** Determinar el porcentaje de datos verificados que coinciden con una fuente confiable.

**Fórmula:**

```text
Exactitud (%) =
(Datos correctos verificados / Total de datos verificados) × 100
```

**Meta propuesta:** Mayor o igual al 99 %.

**Frecuencia propuesta:** Semanal.

**Fuentes de verificación:** Documentos de recepción, instrumentos de medición, registros comerciales y verificaciones físicas.

### 16.3. Indicador de completitud

**Código:** IC-02.

**Objetivo:** Determinar el porcentaje de registros que contienen todos los atributos obligatorios aplicables.

**Fórmula:**

```text
Completitud (%) =
(Registros completos / Total de registros evaluados) × 100
```

**Meta propuesta:** 100 %.

**Frecuencia propuesta:** Diaria.

**Fuentes de verificación:** Registros de las 23 relaciones del esquema relacional.

### 16.4. Indicador de consistencia

**Código:** IC-03.

**Objetivo:** Determinar el porcentaje de registros evaluados que cumplen todas las reglas de consistencia aplicables.

**Fórmula:**

```text
Consistencia (%) =
(Registros consistentes / Total de registros evaluados) × 100
```

**Meta propuesta:** 100 %.

**Frecuencia propuesta:** Diaria.

**Fuentes de verificación:** Recepciones, almacenamiento, producción, inventarios, pedidos, entregas y facturación.

### 16.5. Indicador de unicidad

**Código:** IC-04.

**Objetivo:** Determinar el porcentaje de registros que no presentan duplicidades en las claves evaluadas.

**Fórmula:**

```text
Unicidad (%) =
(Registros sin duplicidades / Total de registros evaluados) × 100
```

**Meta propuesta:** 100 %.

**Frecuencia propuesta:** Diaria.

**Fuentes de verificación:** Claves primarias y claves candidatas alternativas.

Para efectos de medición, se consideran registros sin duplicidades aquellos cuya clave evaluada aparece una sola vez.

### 16.6. Indicador de validez

**Código:** IC-05.

**Objetivo:** Determinar el porcentaje de registros que cumplen los dominios, formatos y restricciones aplicables.

**Fórmula:**

```text
Validez (%) =
(Registros válidos / Total de registros evaluados) × 100
```

**Meta propuesta:** 100 %.

**Frecuencia propuesta:** Diaria.

**Fuentes de verificación:** Restricciones de dominio y reglas del negocio.

### 16.7. Indicador de oportunidad

**Código:** IC-06.

**Objetivo:** Determinar el porcentaje de operaciones registradas o actualizadas dentro del tiempo establecido.

**Fórmula:**

```text
Oportunidad (%) =
(Operaciones registradas a tiempo / Total de operaciones evaluadas) × 100
```

**Meta propuesta:** Mayor o igual al 95 %.

**Frecuencia propuesta:** Semanal.

**Fuentes de verificación:** Fechas de los eventos y registros de auditoría del sistema.

La medición requiere establecer tiempos máximos por proceso y disponer de marcas temporales que permitan comparar el momento del evento con el momento de su registro.

El esquema relacional actual deberá complementarse con mecanismos de auditoría para realizar esta medición de manera confiable.

### 16.8. Indicador de trazabilidad

**Código:** IC-07.

**Objetivo:** Determinar el porcentaje de lotes definitivos que cuentan con información suficiente para reconstruir el origen de la materia prima utilizada.

**Fórmula:**

```text
Trazabilidad (%) =
(Lotes con trazabilidad completa / Total de lotes definitivos evaluados) × 100
```

**Meta propuesta:** 100 %.

**Frecuencia propuesta:** Diaria.

**Fuentes de verificación:** Productores, fincas, recepciones, almacenamiento, pruebas de calidad y detalles de producción.

### 16.9. Indicador de concordancia de inventarios

**Código:** IC-08.

**Objetivo:** Determinar el porcentaje de existencias verificadas que coinciden con los registros del sistema.

**Fórmula:**

```text
Concordancia de inventarios (%) =
(Existencias coincidentes / Total de existencias verificadas) × 100
```

**Meta propuesta:** Mayor o igual al 99 %.

**Frecuencia propuesta:** Semanal.

**Fuentes de verificación:** Inventario registrado y conteos físicos.

La organización deberá definir si la coincidencia exige igualdad exacta o admite tolerancias justificadas según el tipo de producto.

### 16.10. Matriz consolidada de indicadores

| Código | Indicador | Meta propuesta | Frecuencia |
|---|---|---:|---|
| IC-01 | Exactitud | ≥ 99 % | Semanal |
| IC-02 | Completitud | 100 % | Diaria |
| IC-03 | Consistencia | 100 % | Diaria |
| IC-04 | Unicidad | 100 % | Diaria |
| IC-05 | Validez | 100 % | Diaria |
| IC-06 | Oportunidad | ≥ 95 % | Semanal |
| IC-07 | Trazabilidad | 100 % | Diaria |
| IC-08 | Concordancia de inventarios | ≥ 99 % | Semanal |

### 16.11. Consideraciones para la medición

- Definir el conjunto de registros evaluados.
- Establecer las reglas aplicables a cada indicador.
- Identificar las fuentes de verificación.
- Registrar la fecha y el periodo de evaluación.
- Documentar las inconsistencias encontradas.
- Evitar contabilizar atributos opcionales como errores de completitud.
- No considerar como conformes los registros que no hayan sido verificados.
- Cuando el denominador sea cero, registrar el indicador como no aplicable.
- No presentar metas propuestas como resultados obtenidos.

Los incumplimientos de reglas críticas de seguridad alimentaria, integridad referencial o trazabilidad deberán atenderse individualmente, independientemente del porcentaje general alcanzado.

## 17. Ejemplos de medición de calidad

Los siguientes ejemplos utilizan datos ficticios con fines académicos.

### 17.1. Ejemplo de exactitud

Se verifican 200 registros frente a documentos de soporte y se identifican 198 registros correctos.

```text
Exactitud = (198 / 200) × 100

Exactitud = 99 %
```

Interpretación:

El resultado cumple la meta propuesta del 99 %. Sin embargo, los dos registros incorrectos deberán investigarse y corregirse.

### 17.2. Ejemplo de completitud

Se evalúan 100 registros de recepción y se identifican 98 registros completos.

```text
Completitud = (98 / 100) × 100

Completitud = 98 %
```

Interpretación:

El resultado no cumple la meta propuesta del 100 %.

Se deberán identificar los atributos obligatorios faltantes y aplicar las acciones correctivas correspondientes.

### 17.3. Ejemplo de consistencia

Se evalúan 150 registros y se identifican 147 registros que cumplen las reglas de consistencia aplicables.

```text
Consistencia = (147 / 150) × 100

Consistencia = 98 %
```

Interpretación:

El resultado no cumple la meta propuesta del 100 %.

Los tres registros inconsistentes deberán analizarse antes de autorizar las operaciones afectadas.

### 17.4. Ejemplo de oportunidad

Se evalúan 100 operaciones y se determina que 96 fueron registradas dentro del tiempo establecido.

```text
Oportunidad = (96 / 100) × 100

Oportunidad = 96 %
```

Interpretación:

El resultado cumple la meta propuesta del 95 %.

Se deberán analizar las causas de las cuatro operaciones registradas fuera del tiempo establecido.

### 17.5. Ejemplo de trazabilidad

Se evalúan 50 lotes definitivos y se identifican 49 lotes con trazabilidad completa.

```text
Trazabilidad = (49 / 50) × 100

Trazabilidad = 98 %
```

Interpretación:

El resultado no cumple la meta propuesta del 100 %.

El lote sin trazabilidad completa deberá investigarse y mantenerse bajo control hasta resolver la inconsistencia.

### 17.6. Resumen de ejemplos

| Indicador | Resultado simulado | Meta propuesta | Evaluación |
|---|---:|---:|---|
| Exactitud | 99 % | ≥ 99 % | Cumple |
| Completitud | 98 % | 100 % | No cumple |
| Consistencia | 98 % | 100 % | No cumple |
| Oportunidad | 96 % | ≥ 95 % | Cumple |
| Trazabilidad | 98 % | 100 % | No cumple |

Los resultados anteriores son simulaciones y no corresponden a mediciones realizadas sobre una base de datos implementada.

## 18. Consultas SQL propuestas para el control de calidad

Las siguientes consultas se presentan como ejemplos de validación orientados a PostgreSQL.

Su ejecución requiere la implementación previa del esquema relacional.

### 18.1. Identificación de productores duplicados

```sql
SELECT
    documento,
    COUNT(*) AS cantidad_registros
FROM productor
GROUP BY documento
HAVING COUNT(*) > 1;
```

Resultado esperado:

Ningún registro cuando se cumple la restricción de unicidad.

### 18.2. Identificación de recepciones incompletas

```sql
SELECT id_recepcion
FROM recepcion_leche
WHERE id_finca IS NULL
   OR id_productor IS NULL
   OR id_centro IS NULL
   OR numero_acta IS NULL
   OR TRIM(numero_acta) = ''
   OR fecha_hora_recepcion IS NULL
   OR cantidad_litros IS NULL
   OR temperatura_recepcion IS NULL
   OR estado IS NULL
   OR TRIM(estado) = '';
```

Resultado esperado:

Ninguna recepción con atributos obligatorios faltantes.

### 18.3. Identificación de recepciones rechazadas sin motivo

```sql
SELECT
    id_recepcion,
    estado,
    motivo_rechazo
FROM recepcion_leche
WHERE estado = 'rechazada'
  AND (
      motivo_rechazo IS NULL
      OR TRIM(motivo_rechazo) = ''
  );
```

Resultado esperado:

Ninguna recepción rechazada sin justificación.

### 18.4. Identificación de cantidades almacenadas inconsistentes

```sql
SELECT
    r.id_recepcion,
    r.cantidad_litros AS cantidad_recibida,
    SUM(a.cantidad_litros) AS cantidad_almacenada
FROM recepcion_leche r
JOIN almacenamiento a
    ON r.id_recepcion = a.id_recepcion
GROUP BY
    r.id_recepcion,
    r.cantidad_litros
HAVING SUM(a.cantidad_litros) > r.cantidad_litros;
```

Resultado esperado:

Ninguna recepción con cantidades almacenadas superiores a las recibidas.

La consulta supone que los registros de almacenamiento representan distribuciones iniciales y no transferencias posteriores entre tanques.

### 18.5. Identificación de tanques asociados a centros incorrectos

```sql
SELECT
    a.id_almacenamiento,
    r.id_centro AS centro_recepcion,
    t.id_centro AS centro_tanque
FROM almacenamiento a
JOIN recepcion_leche r
    ON a.id_recepcion = r.id_recepcion
JOIN tanque t
    ON a.id_tanque = t.id_tanque
WHERE r.id_centro <> t.id_centro;
```

Resultado esperado:

Ninguna asociación entre una recepción y un tanque perteneciente a otro centro de acopio.

### 18.6. Identificación de inventarios negativos

```sql
SELECT
    id_inventario,
    id_lote,
    cantidad_disponible
FROM inventario
WHERE cantidad_disponible < 0;
```

Resultado esperado:

Ningún registro con existencias negativas.

### 18.7. Identificación de fechas de vencimiento inconsistentes

```sql
SELECT
    id_lote,
    fecha_produccion,
    fecha_vencimiento
FROM lote_produccion
WHERE fecha_vencimiento <= fecha_produccion;
```

Resultado esperado:

Ningún lote con fechas inconsistentes.

### 18.8. Identificación de lotes sin registros de materia prima

```sql
SELECT
    l.id_lote,
    l.codigo_lote,
    l.estado
FROM lote_produccion l
WHERE NOT EXISTS (
    SELECT 1
    FROM detalle_lote dl
    WHERE dl.id_lote = l.id_lote
);
```

Resultado esperado:

Ningún lote definitivo sin registros de materia prima.

La consulta identifica todos los lotes sin detalles. Los resultados deberán interpretarse según su estado, debido a que los lotes preliminares podrían no contar todavía con registros completos.

Esta consulta constituye una verificación parcial de trazabilidad y no reemplaza la evaluación integral del indicador IC-07.

### 18.9. Identificación de entregas superiores a las cantidades solicitadas

```sql
SELECT
    dp.id_detalle,
    dp.cantidad AS cantidad_solicitada,
    SUM(de.cantidad_entregada) AS cantidad_entregada
FROM detalle_pedido dp
JOIN detalle_entrega de
    ON dp.id_detalle = de.id_detalle
JOIN entrega e
    ON de.id_entrega = e.id_entrega
WHERE e.estado = 'entregada'
GROUP BY
    dp.id_detalle,
    dp.cantidad
HAVING SUM(de.cantidad_entregada) > dp.cantidad;
```

Resultado esperado:

Ninguna línea de pedido con cantidades efectivamente entregadas superiores a las solicitadas.

El valor entregada corresponde a una convención propuesta que deberá ajustarse al catálogo definitivo de estados.

### 18.10. Identificación de detalles de facturación inconsistentes

```sql
SELECT
    df.id_detalle_factura,
    f.id_pedido AS pedido_facturado,
    dp.id_pedido AS pedido_detalle
FROM detalle_factura df
JOIN factura f
    ON df.id_factura = f.id_factura
JOIN detalle_pedido dp
    ON df.id_detalle = dp.id_detalle
WHERE f.id_pedido <> dp.id_pedido;
```

Resultado esperado:

Ningún detalle facturado perteneciente a un pedido diferente.

### 18.11. Identificación de líneas facturadas duplicadas

```sql
SELECT
    id_detalle,
    COUNT(*) AS cantidad_registros
FROM detalle_factura
GROUP BY id_detalle
HAVING COUNT(*) > 1;
```

Resultado esperado:

Ninguna línea duplicada, bajo la propuesta de una línea facturada por detalle de pedido.

### 18.12. Medición de completitud de recepciones

```sql
SELECT
    COUNT(*) AS total_registros,

    COUNT(*) FILTER (
        WHERE id_finca IS NOT NULL
          AND id_productor IS NOT NULL
          AND id_centro IS NOT NULL
          AND numero_acta IS NOT NULL
          AND TRIM(numero_acta) <> ''
          AND fecha_hora_recepcion IS NOT NULL
          AND cantidad_litros IS NOT NULL
          AND temperatura_recepcion IS NOT NULL
          AND estado IS NOT NULL
          AND TRIM(estado) <> ''
          AND (
              estado <> 'rechazada'
              OR (
                  motivo_rechazo IS NOT NULL
                  AND TRIM(motivo_rechazo) <> ''
              )
          )
    ) AS registros_completos,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE id_finca IS NOT NULL
              AND id_productor IS NOT NULL
              AND id_centro IS NOT NULL
              AND numero_acta IS NOT NULL
              AND TRIM(numero_acta) <> ''
              AND fecha_hora_recepcion IS NOT NULL
              AND cantidad_litros IS NOT NULL
              AND temperatura_recepcion IS NOT NULL
              AND estado IS NOT NULL
              AND TRIM(estado) <> ''
              AND (
                  estado <> 'rechazada'
                  OR (
                      motivo_rechazo IS NOT NULL
                      AND TRIM(motivo_rechazo) <> ''
                  )
              )
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS porcentaje_completitud

FROM recepcion_leche;
```

La consulta permite calcular un indicador de completitud específico para las recepciones de leche.

Si no existen registros, el porcentaje será nulo y deberá interpretarse como no aplicable.

### 18.13. Alcance de las consultas

Las 12 consultas documentadas corresponden a propuestas de control y seguimiento.

No sustituyen las restricciones de integridad ni los mecanismos transaccionales.

Su propósito consiste en facilitar la detección de inconsistencias, apoyar procesos de auditoría y contribuir al mejoramiento continuo.

Las consultas no han sido ejecutadas sobre una base de datos implementada.

## 19. Plan de control y mejoramiento de la calidad

### 19.1. Actividades de control

| Código | Actividad | Propósito | Frecuencia propuesta |
|---|---|---|---|
| PC-01 | Validar los datos durante su registro. | Prevenir información inválida. | Permanente |
| PC-02 | Verificar atributos obligatorios. | Garantizar completitud. | Diaria |
| PC-03 | Identificar registros duplicados. | Garantizar unicidad. | Diaria |
| PC-04 | Revisar asociaciones entre entidades. | Garantizar consistencia. | Diaria |
| PC-05 | Verificar cantidades recibidas y almacenadas. | Prevenir inconsistencias operativas. | Diaria |
| PC-06 | Revisar la trazabilidad de los lotes. | Garantizar identificación del origen. | Diaria |
| PC-07 | Conciliar inventarios físicos y registrados. | Verificar exactitud. | Semanal |
| PC-08 | Revisar entregas y facturación. | Garantizar coherencia comercial. | Diaria |
| PC-09 | Evaluar los indicadores de calidad. | Identificar oportunidades de mejora. | Semanal |
| PC-10 | Revisar las reglas y restricciones. | Mantener actualizado el modelo. | Mensual |

### 19.2. Responsabilidades propuestas

| Rol | Responsabilidad |
|---|---|
| Responsable de recepción | Verificar los datos de ingreso de la leche. |
| Responsable de calidad | Registrar y validar los resultados de las pruebas. |
| Responsable de producción | Garantizar el registro de la materia prima y los lotes. |
| Responsable de inventarios | Verificar las existencias y movimientos. |
| Responsable de distribución | Registrar correctamente las entregas. |
| Responsable de facturación | Verificar la información comercial y fiscal. |
| Administrador de base de datos | Gestionar restricciones, auditorías y controles técnicos. |
| Responsable de gestión de datos | Supervisar indicadores y acciones de mejoramiento. |

Los roles corresponden a una propuesta funcional y no representan una estructura organizacional confirmada de la empresa.

### 19.3. Clasificación de incidencias

| Nivel | Descripción | Ejemplo |
|---|---|---|
| Crítico | Compromete la seguridad, integridad o trazabilidad de los procesos. | Utilización de leche rechazada en producción. |
| Alto | Genera inconsistencias importantes en operaciones empresariales. | Existencias negativas o cantidades facturadas incorrectas. |
| Medio | Afecta la completitud o confiabilidad de información no crítica. | Datos descriptivos incompletos. |
| Bajo | Corresponde a inconsistencias menores de presentación o estandarización. | Diferencias de formato en información complementaria. |

### 19.4. Procedimiento de gestión de incidencias

1. Identificar la inconsistencia.
2. Registrar la fecha y el proceso afectado.
3. Identificar los registros involucrados.
4. Clasificar el nivel de criticidad.
5. Contener la operación cuando exista un riesgo crítico.
6. Analizar la causa del problema.
7. Establecer una acción correctiva.
8. Ejecutar la corrección autorizada.
9. Verificar el resultado.
10. Documentar el cierre y establecer medidas preventivas.

### 19.5. Ciclo de mejoramiento continuo

Se propone utilizar el ciclo PHVA:

- Planear: establecer criterios, indicadores y metas de calidad.
- Hacer: aplicar restricciones y procedimientos de validación.
- Verificar: evaluar los resultados e identificar inconsistencias.
- Actuar: implementar acciones correctivas y preventivas.

```mermaid
flowchart TD
    A[Planear] --> B[Hacer]
    B --> C[Verificar]
    C --> D[Actuar]
    D --> A
```

Este enfoque permite mantener un proceso continuo de evaluación y fortalecimiento de la calidad de los datos.

## 20. Casos de prueba de calidad propuestos

| Código | Caso de prueba | Resultado esperado | Estado |
|---|---|---|---|
| PCQ-01 | Comparar cantidades recibidas con documentos de soporte. | Correspondencia de los valores registrados. | Pendiente |
| PCQ-02 | Identificar recepciones con atributos obligatorios faltantes. | Detección de registros incompletos. | Pendiente |
| PCQ-03 | Verificar documentos de productores duplicados. | Identificación o prevención de duplicidades. | Pendiente |
| PCQ-04 | Evaluar cantidades almacenadas frente a las recibidas. | Identificación de inconsistencias. | Pendiente |
| PCQ-05 | Verificar fechas de producción y vencimiento. | Identificación de fechas inválidas. | Pendiente |
| PCQ-06 | Comparar inventario físico con inventario registrado. | Identificación de diferencias. | Pendiente |
| PCQ-07 | Reconstruir el origen de un lote definitivo. | Trazabilidad completa de la materia prima. | Pendiente |
| PCQ-08 | Verificar los tiempos de registro de las operaciones. | Identificación de registros tardíos. | Pendiente |
| PCQ-09 | Verificar la correspondencia entre pedidos y facturas. | Ausencia de asociaciones incorrectas. | Pendiente |
| PCQ-10 | Evaluar los indicadores de calidad. | Obtención de resultados verificables. | Pendiente |

## 21. Resultados generales

| Elemento | Resultado |
|---|---|
| Relaciones evaluadas | 23 |
| Claves primarias | 23 |
| Claves primarias simples | 20 |
| Claves primarias compuestas | 3 |
| Restricciones de clave foránea | 26 |
| Restricciones de unicidad alternativas propuestas | 7 |
| Criterios de dominio documentados | 23 |
| Controles semánticos propuestos | 27 |
| Operaciones con control transaccional | 8 |
| Casos de prueba de integridad propuestos | 25 |
| Dimensiones de calidad | 7 |
| Relaciones evaluadas mediante criterios de calidad | 23 |
| Indicadores de calidad propuestos | 8 |
| Ejemplos simulados de medición | 5 |
| Consultas SQL propuestas para calidad | 12 |
| Actividades de control y mejoramiento | 10 |
| Casos de prueba de calidad propuestos | 10 |
| Total de casos de prueba propuestos | 35 |
| Criterios de integridad | Desarrollados |
| Criterios de calidad | Desarrollados |
| Implementación física | Pendiente |
| Pruebas ejecutadas | Ninguna |
| Medición real de indicadores | Pendiente |

## 22. Conclusiones

El establecimiento de criterios de integridad y calidad fortalece el diseño del sistema de información propuesto para Lácteos del Valle S.A.S.

Las restricciones de entidad, referenciales, de dominio, unicidad y obligatoriedad permiten establecer mecanismos para prevenir inconsistencias y garantizar la validez estructural de los registros.

Los controles semánticos y transaccionales complementan estas restricciones mediante la representación de las reglas específicas de los procesos empresariales.

La definición de siete dimensiones de calidad permite evaluar la exactitud, completitud, consistencia, unicidad, validez, oportunidad y trazabilidad de la información.

Los ocho indicadores propuestos constituyen una herramienta para medir el cumplimiento de los criterios establecidos y orientar las acciones de mejoramiento continuo.

Asimismo, las consultas SQL y los casos de prueba documentados proporcionan una base para la futura implementación y validación del sistema.

La integración de estos elementos contribuye a consolidar un esquema relacional organizado, consistente y orientado a satisfacer las necesidades de información de la empresa.

Los resultados corresponden a una propuesta académica de diseño lógico. Su efectividad deberá comprobarse mediante la implementación física, la ejecución de pruebas y la medición de indicadores sobre datos reales o conjuntos de prueba representativos.

## 23. Referencias

Bedoya Toro, P. A. (2026). *Proyecto integrador y Saber 1: Modelado y normalización de datos relacionales*. Institución Universitaria Antonio José Camacho.

International Organization for Standardization. (2008). *ISO/IEC 25012:2008. Software engineering — Software product Quality Requirements and Evaluation (SQuaRE) — Data quality model*.

DAMA International. (2017). *DAMA-DMBOK: Data management body of knowledge* (2.ª ed.). Technics Publications.

Grupo 5. (2026). *Documento de requerimientos – TID-A1, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Reglas de negocio – TID-A1 y TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Modelo entidad-relación corregido – TID-A1 y TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Esquema relacional – TID-A2*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Análisis de dependencias funcionales – TID-A2*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Análisis de anomalías y normalización – TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

---

[Volver al inicio](../README.md) |
[Requerimientos](requerimientos.md) |
[Reglas de negocio](reglas-de-negocio.md) |
[Modelo entidad-relación](../modelado/modelo-entidad-relacion.md) |
[Esquema relacional](../modelado/esquema-relacional.md) |
[Dependencias funcionales](../modelado/dependencias-funcionales.md) |
[Normalización](../modelado/normalizacion.md) |
[Bitácora](../bitacora.md)

[Esquema relacional](../modelado/esquema-relacional.md) |
[Dependencias funcionales](../modelado/dependencias-funcionales.md) |
[Normalización](../modelado/normalizacion.md) |
[Bitácora](../bitacora.md)
