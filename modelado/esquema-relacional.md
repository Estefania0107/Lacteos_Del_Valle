
# Esquema relacional – TID-A2

## Lácteos del Valle S.A.S.

**Institución:** Institución Universitaria Antonio José Camacho  
**Programa:** Especialización en Gestión de Bases de Datos  
**Asignatura:** Modelado y Construcción de Bases de Datos Relacionales  
**Docente:** Paola Andrea Bedoya Toro  
**Grupo:** 5  
**Periodo académico:** 2026-2027  
**Versión:** 1.1  
**Fecha:** 7 de diciembre de 2026  
**Estado:** Diseño lógico actualizado conforme al análisis de normalización hasta tercera forma normal, sujeto a las condiciones documentadas.

### Integrantes

- Estefanía Garcés Mejía.
- María Catalina Dinas Mina.
- Handryk Ferney Riascos Mosquera.

---

## 1. Introducción

El presente documento desarrolla la transformación del modelo entidad-relación corregido de Lácteos del Valle S.A.S. en un esquema relacional.

Esta transformación permite representar las entidades mediante relaciones o tablas, establecer sus atributos, identificar las claves primarias y foráneas, y definir las restricciones necesarias para garantizar la consistencia de la información.

El esquema incorpora los resultados del análisis de dependencias funcionales, la identificación de anomalías de inserción, actualización y eliminación, y la aplicación de las tres primeras formas normales.

Asimismo, establece los fundamentos para la definición de criterios de integridad y calidad de los datos, fortaleciendo la trazabilidad de los procesos empresariales.

## 2. Objetivo general

Transformar el modelo entidad-relación de Lácteos del Valle S.A.S. en un esquema relacional estructurado y normalizado que permita representar los procesos empresariales y establecer los fundamentos de integridad, normalización y calidad de los datos.

## 3. Objetivos específicos

- Transformar las 23 entidades identificadas en relaciones.
- Definir los atributos de cada relación.
- Identificar las claves primarias simples y compuestas.
- Identificar las claves candidatas.
- Establecer las claves foráneas simples y compuestas.
- Representar las relaciones de uno a uno, uno a muchos y muchos a muchos.
- Proponer los dominios y tipos de datos.
- Identificar las restricciones de integridad.
- Incorporar los resultados del análisis de dependencias funcionales.
- Incorporar las decisiones derivadas de la normalización hasta tercera forma normal.
- Establecer una estructura que facilite la trazabilidad de la información.

## 4. Metodología de transformación

Para transformar el modelo entidad-relación se aplican los siguientes criterios:

### 4.1. Transformación de entidades

Cada entidad del modelo se representa mediante una relación o tabla.

Los atributos de las entidades se convierten en columnas y sus identificadores principales se establecen como claves primarias.

### 4.2. Relaciones de uno a muchos

La clave primaria de la entidad ubicada en el lado uno se incorpora como clave foránea en la entidad ubicada en el lado muchos.

Ejemplo:

- centro_acopio posee varios tanques.
- tanque incorpora id_centro como clave foránea.

### 4.3. Relaciones de muchos a muchos

Las relaciones de muchos a muchos se representan mediante tablas asociativas que contienen las claves foráneas de las entidades relacionadas y los atributos propios de la asociación.

Ejemplos:

- finca_productor.
- almacenamiento.
- detalle_lote.
- consumo_insumo.
- detalle_pedido.
- detalle_entrega.

### 4.4. Relaciones de uno a uno

Se incorpora una clave foránea con restricción de unicidad para impedir que un registro se encuentre asociado a más de un registro de la otra relación.

Ejemplos:

- La relación factura contiene id_pedido como clave foránea única, debido a que se propone permitir como máximo una factura por pedido.
- La relación detalle_factura contiene id_detalle como clave foránea única, bajo la propuesta de permitir como máximo una línea de facturación por detalle de pedido.

Ambas condiciones requieren validación antes de la implementación definitiva.

### 4.5. Relaciones opcionales

Las claves foráneas correspondientes a relaciones opcionales podrán admitir valores nulos.

Ejemplo:

El atributo id_ruta de recepcion_leche podrá ser nulo cuando la recepción no requiera una ruta de recolección registrada.

## 5. Convenciones utilizadas

| Convención | Significado |
|---|---|
| PK | Clave primaria. |
| FK | Clave foránea. |
| UQ | Restricción de unicidad. |
| NN | Campo obligatorio, no admite valores nulos. |
| NULL | Campo opcional, admite valores nulos. |
| CHECK | Restricción de dominio o validación. |
| PK compuesta | Clave primaria formada por dos o más atributos. |
| FK compuesta | Clave foránea formada por dos o más atributos. |

La notación UQ utilizada en este documento equivale a UK en el diagrama Mermaid.

## 6. Tipos de datos propuestos

Se propone utilizar tipos de datos compatibles con PostgreSQL como referencia para el diseño lógico.

La selección definitiva del sistema gestor se realizará durante la etapa de implementación.

| Tipo de dato | Aplicación |
|---|---|
| INTEGER | Identificadores numéricos. |
| VARCHAR(n) | Textos de longitud variable. |
| TEXT | Descripciones y observaciones extensas. |
| NUMERIC(p,s) | Cantidades y valores decimales exactos. |
| DATE | Fechas. |
| TIMESTAMP | Fechas y horas. |
| BOOLEAN | Valores verdadero o falso. |

Los tamaños y precisiones definidos constituyen propuestas técnicas que deberán validarse antes de la implementación física.

## 7. Esquema relacional general

```text
productor(
    id_productor,
    documento,
    nombre,
    telefono,
    correo,
    estado
)

finca(
    id_finca,
    nombre,
    municipio,
    direccion,
    capacidad_produccion
)

finca_productor(
    id_finca,
    id_productor,
    es_administrador
)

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

ruta(
    id_ruta,
    origen,
    destino,
    tipo_ruta,
    descripcion
)

recepcion_leche(
    id_recepcion,
    id_finca,
    id_productor,
    id_centro,
    id_ruta,
    numero_acta,
    fecha_hora_recepcion,
    cantidad_litros,
    temperatura_recepcion,
    estado,
    motivo_rechazo
)

almacenamiento(
    id_almacenamiento,
    id_recepcion,
    id_tanque,
    cantidad_litros,
    fecha_hora_ingreso,
    fecha_hora_salida
)

tipo_prueba(
    id_tipo_prueba,
    nombre,
    categoria,
    unidad_medida
)

prueba_calidad(
    id_prueba,
    id_recepcion,
    id_tipo_prueba,
    fecha_hora,
    resultado,
    estado_aprobacion,
    observaciones
)

producto(
    id_producto,
    nombre,
    descripcion,
    categoria,
    unidad_medida,
    precio_referencia
)

lote_produccion(
    id_lote,
    id_producto,
    codigo_lote,
    fecha_produccion,
    fecha_vencimiento,
    cantidad_producida,
    estado
)

detalle_lote(
    id_lote,
    id_almacenamiento,
    cantidad_litros_utilizados
)

insumo(
    id_insumo,
    nombre,
    descripcion,
    unidad_medida
)

consumo_insumo(
    id_consumo,
    id_lote,
    id_insumo,
    cantidad_utilizada
)

inventario(
    id_inventario,
    id_lote,
    ubicacion,
    cantidad_disponible,
    fecha_actualizacion
)

cliente(
    id_cliente,
    identificacion,
    nombre,
    tipo_cliente,
    direccion,
    telefono,
    correo
)

pedido(
    id_pedido,
    id_cliente,
    fecha_pedido,
    estado
)

detalle_pedido(
    id_detalle,
    id_pedido,
    id_lote,
    cantidad,
    precio_unitario
)

entrega(
    id_entrega,
    id_pedido,
    id_ruta,
    fecha_entrega,
    estado
)

detalle_entrega(
    id_entrega,
    id_detalle,
    cantidad_entregada
)

factura(
    id_factura,
    id_pedido,
    numero_factura,
    fecha_emision,
    estado
)

detalle_factura(
    id_detalle_factura,
    id_factura,
    id_detalle,
    cantidad_facturada,
    precio_unitario,
    tasa_impuesto
)
```

La relación detalle_factura incorpora la unicidad propuesta de id_detalle. Las restricciones correspondientes a cada atributo se especifican en el diccionario de datos.

## 8. Diccionario de datos del esquema relacional

### 8.1. Relación productor

Almacena la información de los productores asociados al suministro de leche.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_productor | INTEGER | PK, NN | Identificador del productor. |
| documento | VARCHAR(30) | UQ, NN | Documento de identificación. |
| nombre | VARCHAR(150) | NN | Nombre del productor. |
| telefono | VARCHAR(25) | NULL | Número de contacto. |
| correo | VARCHAR(150) | NULL | Correo electrónico. |
| estado | VARCHAR(20) | NN | Estado del productor. |

**Clave primaria:** id_productor.

**Clave candidata alternativa:** documento.

### 8.2. Relación finca

Almacena la información de las fincas vinculadas con la producción de leche.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_finca | INTEGER | PK, NN | Identificador de la finca. |
| nombre | VARCHAR(150) | NN | Nombre de la finca. |
| municipio | VARCHAR(100) | NN | Municipio de ubicación. |
| direccion | VARCHAR(250) | NN | Dirección o referencia de ubicación. |
| capacidad_produccion | NUMERIC(14,3) | NULL, CHECK | Capacidad de producción estimada. |

**Clave primaria:** id_finca.

La unidad y el periodo de medición de la capacidad de producción deberán validarse con el grupo.

### 8.3. Relación finca_productor

Representa la asociación entre productores y fincas.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_finca | INTEGER | PK, FK, NN | Finca asociada. |
| id_productor | INTEGER | PK, FK, NN | Productor asociado. |
| es_administrador | BOOLEAN | NN | Indica si el productor administra la finca. |

**Clave primaria compuesta:** (id_finca, id_productor).

**Claves foráneas:**

- id_finca referencia finca(id_finca).
- id_productor referencia productor(id_productor).

Se propone garantizar un único administrador por finca mediante restricciones adicionales y controles transaccionales.

### 8.4. Relación centro_acopio

Registra los centros destinados a la recepción y almacenamiento de leche.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_centro | INTEGER | PK, NN | Identificador del centro. |
| nombre | VARCHAR(150) | NN | Nombre del centro de acopio. |
| municipio | VARCHAR(100) | NN | Municipio de ubicación. |
| direccion | VARCHAR(250) | NN | Dirección del centro. |
| capacidad_almacenamiento | NUMERIC(14,3) | NN, CHECK | Capacidad declarada de almacenamiento en litros. |

**Clave primaria:** id_centro.

Deberá validarse si la capacidad de almacenamiento corresponde a un límite independiente o a la suma de las capacidades de los tanques asociados.

### 8.5. Relación tanque

Almacena la información de los tanques utilizados para conservar la leche.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_tanque | INTEGER | PK, NN | Identificador del tanque. |
| id_centro | INTEGER | FK, NN | Centro de acopio asociado. |
| codigo_tanque | VARCHAR(30) | UQ, NN | Código único del tanque. |
| capacidad_litros | NUMERIC(14,3) | NN, CHECK | Capacidad máxima en litros. |
| estado | VARCHAR(20) | NN | Estado operativo del tanque. |

**Clave primaria:** id_tanque.

**Clave candidata alternativa:** codigo_tanque.

**Clave foránea:**

- id_centro referencia centro_acopio(id_centro).

### 8.6. Relación ruta

Registra las rutas utilizadas en los procesos de recolección y distribución.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_ruta | INTEGER | PK, NN | Identificador de la ruta. |
| origen | VARCHAR(250) | NN | Punto de origen. |
| destino | VARCHAR(250) | NN | Punto de destino. |
| tipo_ruta | VARCHAR(20) | NN, CHECK | Clasificación de la ruta. |
| descripcion | TEXT | NULL | Información complementaria. |

**Clave primaria:** id_ruta.

Se propone clasificar las rutas en:

- Recolección.
- Distribución.

### 8.7. Relación recepcion_leche

Registra las operaciones de ingreso de leche a los centros de acopio.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_recepcion | INTEGER | PK, NN | Identificador de la recepción. |
| id_finca | INTEGER | FK, NN | Finca de origen. |
| id_productor | INTEGER | FK, NN | Productor asociado. |
| id_centro | INTEGER | FK, NN | Centro de acopio receptor. |
| id_ruta | INTEGER | FK, NULL | Ruta de recolección. |
| numero_acta | VARCHAR(50) | NN | Número del documento de recepción. |
| fecha_hora_recepcion | TIMESTAMP | NN | Fecha y hora de ingreso. |
| cantidad_litros | NUMERIC(14,3) | NN, CHECK | Cantidad recibida. |
| temperatura_recepcion | NUMERIC(5,2) | NN | Temperatura registrada. |
| estado | VARCHAR(20) | NN | Estado de la recepción. |
| motivo_rechazo | TEXT | NULL | Justificación del rechazo. |

**Clave primaria:** id_recepcion.

**Clave foránea compuesta:**

- (id_finca, id_productor) referencia finca_productor(id_finca, id_productor).

**Claves foráneas simples:**

- id_centro referencia centro_acopio(id_centro).
- id_ruta referencia ruta(id_ruta).

La clave foránea compuesta garantiza que el productor registrado se encuentre asociado con la finca correspondiente.

El motivo de rechazo deberá ser obligatorio cuando la recepción sea rechazada.

La unicidad del número de acta deberá validarse antes de establecer una restricción adicional.

### 8.8. Relación almacenamiento

Registra la distribución de la leche recibida entre los tanques de almacenamiento.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_almacenamiento | INTEGER | PK, NN | Identificador del almacenamiento. |
| id_recepcion | INTEGER | FK, NN | Recepción asociada. |
| id_tanque | INTEGER | FK, NN | Tanque utilizado. |
| cantidad_litros | NUMERIC(14,3) | NN, CHECK | Cantidad almacenada. |
| fecha_hora_ingreso | TIMESTAMP | NN | Fecha y hora de ingreso. |
| fecha_hora_salida | TIMESTAMP | NULL, CHECK | Fecha y hora de salida. |

**Clave primaria:** id_almacenamiento.

**Claves foráneas:**

- id_recepcion referencia recepcion_leche(id_recepcion).
- id_tanque referencia tanque(id_tanque).

La cantidad almacenada deberá ser positiva.

La suma de las cantidades inicialmente distribuidas no podrá superar la cantidad recibida.

El tanque deberá pertenecer al mismo centro de acopio de la recepción.

### 8.9. Relación tipo_prueba

Almacena el catálogo de pruebas de calidad.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_tipo_prueba | INTEGER | PK, NN | Identificador del tipo de prueba. |
| nombre | VARCHAR(150) | NN | Nombre de la prueba. |
| categoria | VARCHAR(30) | NN, CHECK | Categoría de la prueba. |
| unidad_medida | VARCHAR(30) | NULL | Unidad de medición. |

**Clave primaria:** id_tipo_prueba.

Las categorías propuestas corresponden a:

- Fisicoquímica.
- Microbiológica.

La unidad de medida podrá ser opcional cuando la prueba produzca resultados cualitativos.

### 8.10. Relación prueba_calidad

Registra los resultados de las pruebas realizadas a la leche recibida.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_prueba | INTEGER | PK, NN | Identificador de la prueba. |
| id_recepcion | INTEGER | FK, NN | Recepción evaluada. |
| id_tipo_prueba | INTEGER | FK, NN | Tipo de prueba realizada. |
| fecha_hora | TIMESTAMP | NN | Fecha y hora de realización. |
| resultado | VARCHAR(100) | NN | Resultado obtenido. |
| estado_aprobacion | VARCHAR(20) | NN | Estado de aprobación. |
| observaciones | TEXT | NULL | Información complementaria. |

**Clave primaria:** id_prueba.

**Claves foráneas:**

- id_recepcion referencia recepcion_leche(id_recepcion).
- id_tipo_prueba referencia tipo_prueba(id_tipo_prueba).

El atributo resultado permite representar resultados cuantitativos y cualitativos.

Los formatos, unidades y criterios de aceptación deberán validarse según el tipo de prueba.

El estado de aprobación se conserva como resultado histórico de la evaluación, sujeto a la validación de sus dependencias funcionales.

### 8.11. Relación producto

Almacena el catálogo de productos elaborados por la empresa.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_producto | INTEGER | PK, NN | Identificador del producto. |
| nombre | VARCHAR(150) | NN | Nombre del producto. |
| descripcion | TEXT | NULL | Descripción del producto. |
| categoria | VARCHAR(50) | NN | Categoría comercial. |
| unidad_medida | VARCHAR(30) | NN | Unidad de medida. |
| precio_referencia | NUMERIC(14,2) | NN, CHECK | Precio de referencia. |

**Clave primaria:** id_producto.

El precio de referencia corresponde al valor general del producto y no necesariamente al precio aplicado en cada operación comercial.

### 8.12. Relación lote_produccion

Registra los lotes de productos elaborados.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_lote | INTEGER | PK, NN | Identificador del lote. |
| id_producto | INTEGER | FK, NN | Producto elaborado. |
| codigo_lote | VARCHAR(50) | UQ, NN | Código único del lote. |
| fecha_produccion | DATE | NN | Fecha de elaboración. |
| fecha_vencimiento | DATE | NN, CHECK | Fecha de vencimiento. |
| cantidad_producida | NUMERIC(14,3) | NN, CHECK | Cantidad elaborada. |
| estado | VARCHAR(20) | NN | Estado del lote. |

**Clave primaria:** id_lote.

**Clave candidata alternativa:** codigo_lote.

**Clave foránea:**

- id_producto referencia producto(id_producto).

La fecha de vencimiento deberá ser posterior a la fecha de producción.

La determinación de la fecha de vencimiento deberá validarse para establecer si existen dependencias funcionales adicionales.

### 8.13. Relación detalle_lote

Representa la asociación entre los lotes de producción y los registros de almacenamiento utilizados.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_lote | INTEGER | PK, FK, NN | Lote elaborado. |
| id_almacenamiento | INTEGER | PK, FK, NN | Almacenamiento utilizado. |
| cantidad_litros_utilizados | NUMERIC(14,3) | NN, CHECK | Cantidad de leche utilizada. |

**Clave primaria compuesta:** (id_lote, id_almacenamiento).

**Claves foráneas:**

- id_lote referencia lote_produccion(id_lote).
- id_almacenamiento referencia almacenamiento(id_almacenamiento).

La cantidad utilizada deberá ser positiva y no podrá superar la disponibilidad correspondiente.

Esta relación permite que una recepción contribuya a diferentes lotes y que un lote utilice leche de diferentes almacenamientos.

### 8.14. Relación insumo

Almacena el catálogo de insumos utilizados durante la producción.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_insumo | INTEGER | PK, NN | Identificador del insumo. |
| nombre | VARCHAR(150) | NN | Nombre del insumo. |
| descripcion | TEXT | NULL | Descripción del insumo. |
| unidad_medida | VARCHAR(30) | NN | Unidad de medida. |

**Clave primaria:** id_insumo.

### 8.15. Relación consumo_insumo

Registra las cantidades de insumos utilizadas durante la elaboración de los lotes.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_consumo | INTEGER | PK, NN | Identificador del consumo. |
| id_lote | INTEGER | FK, NN | Lote asociado. |
| id_insumo | INTEGER | FK, NN | Insumo utilizado. |
| cantidad_utilizada | NUMERIC(14,3) | NN, CHECK | Cantidad consumida. |

**Clave primaria:** id_consumo.

**Claves foráneas:**

- id_lote referencia lote_produccion(id_lote).
- id_insumo referencia insumo(id_insumo).

La cantidad utilizada deberá ser positiva.

La posible unicidad de la combinación id_lote e id_insumo deberá validarse según el manejo de consumos parciales.

### 8.16. Relación inventario

Registra las existencias de productos terminados por lote y ubicación.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_inventario | INTEGER | PK, NN | Identificador del inventario. |
| id_lote | INTEGER | FK, NN | Lote asociado. |
| ubicacion | VARCHAR(150) | NN | Ubicación de las existencias. |
| cantidad_disponible | NUMERIC(14,3) | NN, CHECK | Cantidad disponible. |
| fecha_actualizacion | TIMESTAMP | NN | Fecha y hora de actualización. |

**Clave primaria:** id_inventario.

**Clave candidata alternativa:** (id_lote, ubicacion).

**Clave foránea:**

- id_lote referencia lote_produccion(id_lote).

**Restricción de unicidad:**

```sql
UNIQUE (id_lote, ubicacion)
```

La cantidad disponible no podrá ser negativa.

### 8.17. Relación cliente

Almacena la información de los clientes de la empresa.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_cliente | INTEGER | PK, NN | Identificador del cliente. |
| identificacion | VARCHAR(30) | NN | Documento de identificación. |
| nombre | VARCHAR(150) | NN | Nombre o razón social. |
| tipo_cliente | VARCHAR(30) | NN | Clasificación del cliente. |
| direccion | VARCHAR(250) | NN | Dirección registrada. |
| telefono | VARCHAR(25) | NULL | Número de contacto. |
| correo | VARCHAR(150) | NULL | Correo electrónico. |

**Clave primaria:** id_cliente.

La unicidad de identificacion deberá validarse antes de establecerla como clave candidata alternativa.

### 8.18. Relación pedido

Registra los pedidos realizados por los clientes.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_pedido | INTEGER | PK, NN | Identificador del pedido. |
| id_cliente | INTEGER | FK, NN | Cliente asociado. |
| fecha_pedido | TIMESTAMP | NN | Fecha y hora del pedido. |
| estado | VARCHAR(20) | NN | Estado del pedido. |

**Clave primaria:** id_pedido.

**Clave foránea:**

- id_cliente referencia cliente(id_cliente).

Un pedido definitivo deberá contener al menos un detalle.

### 8.19. Relación detalle_pedido

Registra los lotes, cantidades y precios asociados a cada pedido.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_detalle | INTEGER | PK, NN | Identificador del detalle. |
| id_pedido | INTEGER | FK, NN | Pedido asociado. |
| id_lote | INTEGER | FK, NN | Lote solicitado. |
| cantidad | NUMERIC(14,3) | NN, CHECK | Cantidad solicitada. |
| precio_unitario | NUMERIC(14,2) | NN, CHECK | Precio unitario acordado. |

**Clave primaria:** id_detalle.

**Claves foráneas:**

- id_pedido referencia pedido(id_pedido).
- id_lote referencia lote_produccion(id_lote).

La cantidad solicitada deberá ser positiva.

El precio unitario representa el valor comercial acordado durante la operación.

La asociación directa con el lote permite mantener la trazabilidad de los productos comercializados.

### 8.20. Relación entrega

Registra las operaciones de distribución asociadas a los pedidos.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_entrega | INTEGER | PK, NN | Identificador de la entrega. |
| id_pedido | INTEGER | FK, NN | Pedido asociado. |
| id_ruta | INTEGER | FK, NULL | Ruta de distribución. |
| fecha_entrega | TIMESTAMP | NULL | Fecha y hora de entrega. |
| estado | VARCHAR(20) | NN | Estado de la entrega. |

**Clave primaria:** id_entrega.

**Claves foráneas:**

- id_pedido referencia pedido(id_pedido).
- id_ruta referencia ruta(id_ruta).

La fecha de entrega deberá registrarse cuando la operación sea confirmada como realizada.

### 8.21. Relación detalle_entrega

Registra las cantidades entregadas correspondientes a cada detalle de pedido.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_entrega | INTEGER | PK, FK, NN | Entrega asociada. |
| id_detalle | INTEGER | PK, FK, NN | Detalle del pedido. |
| cantidad_entregada | NUMERIC(14,3) | NN, CHECK | Cantidad entregada. |

**Clave primaria compuesta:** (id_entrega, id_detalle).

**Claves foráneas:**

- id_entrega referencia entrega(id_entrega).
- id_detalle referencia detalle_pedido(id_detalle).

La cantidad acumulada de las entregas efectivas no podrá superar la cantidad solicitada.

El detalle deberá pertenecer al mismo pedido asociado a la entrega.

### 8.22. Relación factura

Registra la información general de los documentos de facturación.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_factura | INTEGER | PK, NN | Identificador de la factura. |
| id_pedido | INTEGER | FK, UQ, NN | Pedido facturado. |
| numero_factura | VARCHAR(50) | UQ, NN | Número único de factura. |
| fecha_emision | TIMESTAMP | NN | Fecha y hora de emisión. |
| estado | VARCHAR(20) | NN | Estado de la factura. |

**Clave primaria:** id_factura.

**Claves candidatas alternativas:**

- numero_factura.
- id_pedido.

**Clave foránea:**

- id_pedido referencia pedido(id_pedido).

Se propone permitir como máximo una factura por pedido.

Esta condición deberá validarse antes de la implementación definitiva.

### 8.23. Relación detalle_factura

Registra las cantidades, precios e impuestos correspondientes a los detalles facturados.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_detalle_factura | INTEGER | PK, NN | Identificador del detalle facturado. |
| id_factura | INTEGER | FK, NN | Factura asociada. |
| id_detalle | INTEGER | FK, UQ, NN | Detalle del pedido facturado. |
| cantidad_facturada | NUMERIC(14,3) | NN, CHECK | Cantidad facturada. |
| precio_unitario | NUMERIC(14,2) | NN, CHECK | Precio unitario facturado. |
| tasa_impuesto | NUMERIC(7,6) | NN, CHECK | Proporción del impuesto entre cero y uno. |

**Clave primaria:** id_detalle_factura.

**Clave candidata alternativa:** id_detalle.

**Claves foráneas:**

- id_factura referencia factura(id_factura).
- id_detalle referencia detalle_pedido(id_detalle).

**Restricción adicional propuesta:**

```sql
UNIQUE (id_detalle)
```

Durante el análisis de tercera forma normal se identificó la dependencia funcional:

```text
id_detalle → id_factura
```

Esta dependencia se deriva de la propuesta de una factura por pedido y de la obligación de que los detalles facturados pertenezcan al pedido correspondiente.

La incorporación de UNIQUE y NOT NULL sobre id_detalle permite convertir este atributo en una clave candidata alternativa.

Se propone permitir como máximo una línea de facturación por cada detalle de pedido.

El precio unitario facturado se conserva como dato histórico de la transacción.

La cantidad facturada no podrá superar la cantidad solicitada.

La tasa de impuesto deberá encontrarse entre cero y uno.

La decisión deberá reconsiderarse si la empresa requiere múltiples líneas de facturación para un mismo detalle de pedido.

## 9. Consolidación de claves primarias

| Relación | Clave primaria | Tipo |
|---|---|---|
| productor | id_productor | Simple |
| finca | id_finca | Simple |
| finca_productor | id_finca, id_productor | Compuesta |
| centro_acopio | id_centro | Simple |
| tanque | id_tanque | Simple |
| ruta | id_ruta | Simple |
| recepcion_leche | id_recepcion | Simple |
| almacenamiento | id_almacenamiento | Simple |
| tipo_prueba | id_tipo_prueba | Simple |
| prueba_calidad | id_prueba | Simple |
| producto | id_producto | Simple |
| lote_produccion | id_lote | Simple |
| detalle_lote | id_lote, id_almacenamiento | Compuesta |
| insumo | id_insumo | Simple |
| consumo_insumo | id_consumo | Simple |
| inventario | id_inventario | Simple |
| cliente | id_cliente | Simple |
| pedido | id_pedido | Simple |
| detalle_pedido | id_detalle | Simple |
| entrega | id_entrega | Simple |
| detalle_entrega | id_entrega, id_detalle | Compuesta |
| factura | id_factura | Simple |
| detalle_factura | id_detalle_factura | Simple |

### 9.1. Resumen de claves primarias

| Tipo | Cantidad |
|---|---:|
| Claves primarias simples | 20 |
| Claves primarias compuestas | 3 |
| Total | 23 |

## 10. Consolidación de claves foráneas

| Código | Relación de origen | Atributo | Relación referenciada | Atributo referenciado |
|---|---|---|---|---|
| FK-01 | finca_productor | id_finca | finca | id_finca |
| FK-02 | finca_productor | id_productor | productor | id_productor |
| FK-03 | tanque | id_centro | centro_acopio | id_centro |
| FK-04 | recepcion_leche | id_finca, id_productor | finca_productor | id_finca, id_productor |
| FK-05 | recepcion_leche | id_centro | centro_acopio | id_centro |
| FK-06 | recepcion_leche | id_ruta | ruta | id_ruta |
| FK-07 | almacenamiento | id_recepcion | recepcion_leche | id_recepcion |
| FK-08 | almacenamiento | id_tanque | tanque | id_tanque |
| FK-09 | prueba_calidad | id_recepcion | recepcion_leche | id_recepcion |
| FK-10 | prueba_calidad | id_tipo_prueba | tipo_prueba | id_tipo_prueba |
| FK-11 | lote_produccion | id_producto | producto | id_producto |
| FK-12 | detalle_lote | id_lote | lote_produccion | id_lote |
| FK-13 | detalle_lote | id_almacenamiento | almacenamiento | id_almacenamiento |
| FK-14 | consumo_insumo | id_lote | lote_produccion | id_lote |
| FK-15 | consumo_insumo | id_insumo | insumo | id_insumo |
| FK-16 | inventario | id_lote | lote_produccion | id_lote |
| FK-17 | pedido | id_cliente | cliente | id_cliente |
| FK-18 | detalle_pedido | id_pedido | pedido | id_pedido |
| FK-19 | detalle_pedido | id_lote | lote_produccion | id_lote |
| FK-20 | entrega | id_pedido | pedido | id_pedido |
| FK-21 | entrega | id_ruta | ruta | id_ruta |
| FK-22 | detalle_entrega | id_entrega | entrega | id_entrega |
| FK-23 | detalle_entrega | id_detalle | detalle_pedido | id_detalle |
| FK-24 | factura | id_pedido | pedido | id_pedido |
| FK-25 | detalle_factura | id_factura | factura | id_factura |
| FK-26 | detalle_factura | id_detalle | detalle_pedido | id_detalle |

### 10.1. Resumen de claves foráneas

| Tipo | Cantidad |
|---|---:|
| Claves foráneas simples | 25 |
| Claves foráneas compuestas | 1 |
| Total de restricciones de clave foránea | 26 |

### 10.2. Clave foránea compuesta

La relación recepcion_leche incorpora la siguiente referencia:

```sql
FOREIGN KEY (id_finca, id_productor)
REFERENCES finca_productor (id_finca, id_productor)
```

Esta restricción permite garantizar que el productor registrado en una recepción se encuentre asociado con la finca correspondiente.

La definición independiente de referencias hacia finca y productor no garantizaría por sí sola dicha asociación.

## 11. Claves candidatas alternativas

Además de las claves primarias seleccionadas, se identifican los siguientes atributos o combinaciones que pueden garantizar la unicidad de los registros.

| Relación | Clave candidata alternativa | Condición |
|---|---|---|
| productor | documento | Documento obligatorio y único. |
| tanque | codigo_tanque | Código obligatorio y único. |
| lote_produccion | codigo_lote | Código obligatorio y único. |
| inventario | id_lote, ubicacion | Una existencia por lote y ubicación. |
| factura | numero_factura | Número obligatorio y único. |
| factura | id_pedido | Máximo una factura por pedido. |
| detalle_factura | id_detalle | Máximo una línea facturada por detalle de pedido. |

Las claves candidatas deberán ser mínimas, únicas y no admitir valores nulos.

### 11.1. Consolidación de claves candidatas

| Elemento | Cantidad |
|---|---:|
| Claves primarias simples | 20 |
| Claves primarias compuestas | 3 |
| Total de claves primarias | 23 |
| Claves candidatas alternativas propuestas | 7 |
| Total de claves candidatas propuestas | 30 |

### 11.2. Ajuste derivado de la normalización

Durante el análisis de tercera forma normal se incorporó la propuesta de establecer id_detalle como clave candidata alternativa de detalle_factura.

La restricción propuesta corresponde a:

```sql
UNIQUE (id_detalle)
```

El atributo también deberá conservar la restricción NOT NULL.

La modificación no altera la cantidad de relaciones, claves primarias ni claves foráneas del esquema relacional.

La unicidad de factura.id_pedido y detalle_factura.id_detalle permanece condicionada a la validación de las reglas de facturación.

### 11.3. Claves adicionales pendientes de validación

| Relación | Atributo o combinación | Condición pendiente |
|---|---|---|
| recepcion_leche | numero_acta | Confirmar si es único globalmente. |
| cliente | identificacion | Confirmar las reglas de identificación. |
| tipo_prueba | nombre | Confirmar si identifica un único tipo de prueba. |
| consumo_insumo | id_lote, id_insumo | Confirmar si se consolidan los consumos. |
| detalle_pedido | id_pedido, id_lote | Confirmar si se permiten líneas repetidas por lote. |

Estas posibles claves no se incluyen dentro del total de 30 claves candidatas propuestas.

## 12. Representación de las relaciones

### 12.1. Relaciones asociativas

| Entidades relacionadas | Relación asociativa |
|---|---|
| finca y productor | finca_productor |
| recepcion_leche y tanque | almacenamiento |
| lote_produccion y almacenamiento | detalle_lote |
| lote_produccion e insumo | consumo_insumo |
| pedido y lote_produccion | detalle_pedido |
| entrega y detalle_pedido | detalle_entrega |

Estas relaciones permiten representar asociaciones de muchos a muchos e incorporar atributos propios de cada operación.

### 12.2. Matriz de cardinalidades

| Entidad principal | Entidad relacionada | Cardinalidad propuesta |
|---|---|---|
| productor | finca_productor | 1:N |
| finca | finca_productor | 1:N |
| finca_productor | recepcion_leche | 1:N |
| centro_acopio | tanque | 1:N |
| centro_acopio | recepcion_leche | 1:N |
| ruta | recepcion_leche | 1:N, asociación opcional |
| recepcion_leche | almacenamiento | 1:N |
| tanque | almacenamiento | 1:N |
| recepcion_leche | prueba_calidad | 1:N |
| tipo_prueba | prueba_calidad | 1:N |
| producto | lote_produccion | 1:N |
| lote_produccion | detalle_lote | 1:N |
| almacenamiento | detalle_lote | 1:N |
| lote_produccion | consumo_insumo | 1:N |
| insumo | consumo_insumo | 1:N |
| lote_produccion | inventario | 1:N |
| cliente | pedido | 1:N |
| pedido | detalle_pedido | 1:N |
| lote_produccion | detalle_pedido | 1:N |
| pedido | entrega | 1:N |
| ruta | entrega | 1:N, asociación opcional |
| entrega | detalle_entrega | 1:N |
| detalle_pedido | detalle_entrega | 1:N |
| pedido | factura | 1:0..1 |
| factura | detalle_factura | 1:N |
| detalle_pedido | detalle_factura | 1:0..1 |

Las cardinalidades de facturación corresponden a las condiciones propuestas durante el análisis de normalización.

Las cardinalidades mínimas de las relaciones operativas deberán interpretarse según el estado de cada proceso.

Los pedidos, lotes, entregas y facturas definitivos deberán contar con los detalles correspondientes.

### 12.3. Diagrama relacional

```mermaid
erDiagram
    productor ||--o{ finca_productor : participa
    finca ||--|{ finca_productor : vincula
    finca_productor ||--o{ recepcion_leche : origina
    centro_acopio ||--o{ tanque : dispone
    centro_acopio ||--o{ recepcion_leche : recibe
    ruta o|--o{ recepcion_leche : transporta
    recepcion_leche ||--o{ almacenamiento : distribuye
    tanque ||--o{ almacenamiento : contiene
    recepcion_leche ||--o{ prueba_calidad : requiere
    tipo_prueba ||--o{ prueba_calidad : clasifica
    producto ||--o{ lote_produccion : identifica
    lote_produccion ||--|{ detalle_lote : utiliza
    almacenamiento ||--o{ detalle_lote : aporta
    lote_produccion ||--o{ consumo_insumo : registra
    insumo ||--o{ consumo_insumo : suministra
    lote_produccion ||--o{ inventario : genera
    cliente ||--o{ pedido : realiza
    pedido ||--|{ detalle_pedido : contiene
    lote_produccion ||--o{ detalle_pedido : abastece
    pedido ||--o{ entrega : genera
    ruta o|--o{ entrega : distribuye
    entrega ||--|{ detalle_entrega : contiene
    detalle_pedido ||--o{ detalle_entrega : satisface
    pedido ||--o| factura : origina
    factura ||--|{ detalle_factura : contiene
    detalle_pedido ||--o| detalle_factura : factura
```

El diagrama representa las 23 relaciones y las 26 asociaciones del esquema relacional.

La obligatoriedad de los detalles se aplica a los registros definitivos. Los registros preliminares podrán encontrarse temporalmente incompletos bajo controles transaccionales.

## 13. Restricciones de integridad

### 13.1. Integridad de entidad

Cada relación deberá contar con una clave primaria.

Las claves primarias deberán ser únicas y no admitir valores nulos.

### 13.2. Integridad referencial

Las claves foráneas deberán corresponder a registros existentes en las relaciones referenciadas.

Las claves foráneas opcionales podrán admitir valores nulos cuando las reglas del negocio lo permitan.

### 13.3. Integridad de dominio

| Atributo | Restricción propuesta |
|---|---|
| capacidad_produccion | Mayor que cero cuando se registre. |
| capacidad_almacenamiento | Mayor que cero. |
| capacidad_litros | Mayor que cero. |
| cantidad_litros | Mayor que cero. |
| cantidad_litros_utilizados | Mayor que cero. |
| cantidad_producida | Mayor que cero. |
| cantidad_utilizada | Mayor que cero. |
| cantidad_disponible | Mayor o igual a cero. |
| cantidad | Mayor que cero. |
| cantidad_entregada | Mayor que cero. |
| cantidad_facturada | Mayor que cero. |
| precio_referencia | Mayor o igual a cero. |
| precio_unitario | Mayor o igual a cero. |
| tasa_impuesto | Entre cero y uno. |
| fecha_vencimiento | Posterior a fecha_produccion. |
| fecha_hora_salida | Igual o posterior a fecha_hora_ingreso, cuando exista. |
| tipo_ruta | Recolección o distribución. |
| categoria de tipo_prueba | Fisicoquímica o microbiológica. |
| estado | Valor perteneciente al catálogo autorizado de cada proceso. |

Los límites técnicos de temperatura y aceptación de pruebas deberán establecerse posteriormente.

### 13.4. Ejemplos de restricciones declarativas

```sql
CHECK (cantidad_litros > 0)
```

```sql
CHECK (cantidad_disponible >= 0)
```

```sql
CHECK (fecha_vencimiento > fecha_produccion)
```

```sql
CHECK (tasa_impuesto BETWEEN 0 AND 1)
```

```sql
CHECK (
    fecha_hora_salida IS NULL
    OR fecha_hora_salida >= fecha_hora_ingreso
)
```

Las restricciones CHECK deberán complementarse con NOT NULL cuando el atributo sea obligatorio.

Los ejemplos corresponden a propuestas y no han sido ejecutados.

### 13.5. Integridad semántica

| Código | Restricción |
|---|---|
| RI-01 | Cada finca deberá contar con un único administrador, bajo la propuesta establecida. |
| RI-02 | El productor de una recepción deberá estar asociado a la finca de origen. |
| RI-03 | El tanque utilizado deberá pertenecer al centro de acopio de la recepción. |
| RI-04 | Las cantidades inicialmente almacenadas no podrán superar las cantidades recibidas. |
| RI-05 | Las existencias de leche en un tanque no podrán superar su capacidad. |
| RI-06 | Una recepción rechazada deberá registrar el motivo del rechazo. |
| RI-07 | Una recepción deberá cumplir las pruebas requeridas antes de autorizar su utilización. |
| RI-08 | La leche rechazada o pendiente de aprobación no podrá utilizarse en producción. |
| RI-09 | Las cantidades utilizadas en producción no podrán superar las cantidades disponibles. |
| RI-10 | Los lotes definitivos deberán contar con registros de materia prima. |
| RI-11 | La fecha de vencimiento deberá ser posterior a la fecha de producción. |
| RI-12 | Las existencias de inventario no podrán ser negativas. |
| RI-13 | Las rutas asociadas a recepciones deberán corresponder a rutas de recolección. |
| RI-14 | Las rutas asociadas a entregas deberán corresponder a rutas de distribución. |
| RI-15 | Las cantidades efectivamente entregadas no podrán superar las cantidades solicitadas. |
| RI-16 | Los detalles de entrega deberán pertenecer al pedido asociado a la entrega. |
| RI-17 | Las cantidades facturadas no podrán superar las cantidades solicitadas. |
| RI-18 | Los detalles facturados deberán pertenecer al pedido asociado a la factura. |
| RI-19 | Cada detalle de pedido podrá aparecer como máximo en una línea de facturación, bajo la restricción de unicidad propuesta. |

Estas restricciones podrán implementarse posteriormente mediante índices únicos, restricciones declarativas, disparadores, procedimientos y operaciones transaccionales, según corresponda.

Las restricciones que requieren consultar otras relaciones no deberán implementarse exclusivamente mediante CHECK.

Las operaciones que modifican cantidades acumuladas deberán considerar el control de concurrencia para evitar inconsistencias.

### 13.6. Integridad transaccional

Las siguientes operaciones deberán ejecutarse de manera transaccional cuando involucren modificaciones relacionadas:

- Registro y distribución de una recepción.
- Aprobación o rechazo de la materia prima.
- Registro del consumo de leche.
- Registro de lotes de producción.
- Actualización de inventarios.
- Confirmación de pedidos.
- Confirmación de entregas.
- Emisión de facturas.

Cuando una operación no cumpla las restricciones correspondientes, deberá rechazarse o revertirse para evitar modificaciones parciales.

## 14. Cálculo de valores derivados

Para reducir redundancias innecesarias, se propone calcular determinados valores a partir de los atributos registrados.

### 14.1. Subtotal del detalle de pedido

```text
subtotal = cantidad × precio_unitario
```

### 14.2. Total del pedido

```text
total_pedido = SUM(cantidad × precio_unitario)
```

### 14.3. Subtotal del detalle de factura

```text
subtotal = cantidad_facturada × precio_unitario
```

### 14.4. Valor del impuesto

```text
valor_impuesto = subtotal × tasa_impuesto
```

### 14.5. Total del detalle de factura

```text
total_detalle = subtotal + valor_impuesto
```

### 14.6. Total de la factura

```text
total_factura = SUM(total_detalle)
```

Estos valores podrán obtenerse mediante consultas o vistas.

Las reglas de redondeo monetario y los requisitos legales de conservación de documentos fiscales deberán definirse antes de la implementación del proceso de facturación.

## 15. Políticas preliminares de actualización y eliminación

Para proteger la trazabilidad de la información se proponen las siguientes políticas:

- Evitar la eliminación física de productores, fincas, productos y clientes cuando existan registros históricos relacionados.
- Restringir la eliminación de recepciones utilizadas en producción.
- Restringir la eliminación de lotes asociados a pedidos, entregas o facturas.
- Conservar las facturas emitidas y los registros comerciales históricos.
- Utilizar estados de inactividad o anulación cuando corresponda.
- Evitar la modificación directa de los identificadores primarios.
- Ejecutar mediante transacciones las operaciones que afecten varias relaciones.

Como política inicial, se propone utilizar RESTRICT o NO ACTION en las relaciones que protegen información histórica.

La eliminación en cascada no se aplicará de manera generalizada y deberá justificarse individualmente.

## 16. Orden propuesto de creación de las tablas

El siguiente orden considera las dependencias referenciales entre las relaciones.

1. productor
2. finca
3. centro_acopio
4. ruta
5. tipo_prueba
6. producto
7. insumo
8. cliente
9. finca_productor
10. tanque
11. recepcion_leche
12. almacenamiento
13. prueba_calidad
14. lote_produccion
15. detalle_lote
16. consumo_insumo
17. inventario
18. pedido
19. detalle_pedido
20. entrega
21. detalle_entrega
22. factura
23. detalle_factura

Este orden facilitará la creación posterior de las tablas mediante instrucciones SQL, evitando referencias a relaciones que todavía no existan.

## 17. Ejemplo de trazabilidad relacional

Para ilustrar el funcionamiento del esquema se presenta un ejemplo hipotético con datos ficticios.

### 17.1. Recepción de leche

| Identificador de recepción | Finca | Productor | Cantidad recibida |
|---|---|---|---:|
| 1001 | Finca 1 | Productor 1 | 1000 litros |

### 17.2. Distribución entre tanques

| Identificador de almacenamiento | Recepción | Tanque | Cantidad |
|---|---|---|---:|
| 501 | 1001 | Tanque 1 | 600 litros |
| 502 | 1001 | Tanque 2 | 400 litros |

La suma de las cantidades almacenadas corresponde a los 1000 litros recibidos.

### 17.3. Utilización en producción

Suponiendo que la recepción fue aprobada mediante las pruebas de calidad requeridas:

| Lote | Almacenamiento | Cantidad utilizada |
|---|---|---:|
| 701 | 501 | 350 litros |
| 702 | 501 | 250 litros |
| 702 | 502 | 300 litros |

El almacenamiento 501 aporta un total de 600 litros.

El almacenamiento 502 aporta 300 litros y conserva 100 litros pendientes de utilización, suponiendo que no existen pérdidas ni otros movimientos.

El ejemplo demuestra que una recepción puede distribuirse entre varios tanques y participar en la generación de varios lotes de producción.

### 17.4. Comercialización

| Pedido | Lote | Cantidad solicitada |
|---|---|---:|
| 901 | 701 | 20 unidades |
| 902 | 702 | 30 unidades |

La relación detalle_pedido permite identificar los lotes solicitados por cada cliente.

### 17.5. Distribución

| Entrega | Pedido | Cantidad entregada |
|---|---|---:|
| 801 | 901 | 20 unidades |
| 802 | 902 | 30 unidades |

Los detalles de entrega deberán corresponder a los detalles de los pedidos asociados.

### 17.6. Facturación

| Factura | Pedido | Cantidad facturada |
|---|---|---:|
| 601 | 901 | 20 unidades |
| 602 | 902 | 30 unidades |

La relación detalle_factura permite identificar los detalles de pedido facturados.

### 17.7. Flujo de trazabilidad

```mermaid
flowchart TD
    A[Productor] --> C[Finca productor]
    B[Finca] --> C
    C --> D[Recepcion de leche]
    E[Centro de acopio] --> D
    E --> F[Tanque]
    D --> G[Almacenamiento]
    F --> G
    D --> H[Pruebas de calidad]
    G --> I[Detalle del lote]
    I --> J[Lote de produccion]
    K[Producto] --> J
    J --> L[Inventario]
    J --> M[Detalle del pedido]
    N[Cliente] --> O[Pedido]
    O --> M
    O --> P[Entrega]
    P --> Q[Detalle de entrega]
    M --> Q
    O --> R[Factura]
    R --> S[Detalle de factura]
    M --> S
```

La estructura permite reconstruir el origen de la materia prima desde el producto comercializado y consultar los procesos relacionados.

Los datos anteriores son exclusivamente ilustrativos y no corresponden a registros reales ni a pruebas ejecutadas sobre una base de datos.

## 18. Validación del esquema relacional

| Elemento | Resultado |
|---|---|
| Entidades transformadas | 23 |
| Relaciones o tablas propuestas | 23 |
| Claves primarias | 23 |
| Claves primarias simples | 20 |
| Claves primarias compuestas | 3 |
| Restricciones de clave foránea | 26 |
| Claves foráneas simples | 25 |
| Claves foráneas compuestas | 1 |
| Claves candidatas alternativas propuestas | 7 |
| Total de claves candidatas propuestas | 30 |
| Relaciones asociativas de muchos a muchos | 6 |
| Tipos de datos | Propuestos |
| Restricciones de dominio | Documentadas |
| Análisis de dependencias funcionales | Desarrollado |
| Análisis de anomalías de inserción | Desarrollado |
| Análisis de anomalías de actualización | Desarrollado |
| Análisis de anomalías de eliminación | Desarrollado |
| Primera forma normal | Evaluada en las 23 relaciones |
| Segunda forma normal | Evaluada en las 23 relaciones |
| Tercera forma normal | Evaluada bajo las condiciones documentadas |
| Relaciones con condiciones específicas pendientes para 3FN | 3 |
| Criterios de integridad | Documentados |
| Criterios de calidad | Documentados |
| Justificación técnica | Documentada |
| Implementación SQL | Pendiente |
| Ejecución de pruebas de integridad | Pendiente |
| Medición real de indicadores de calidad | Pendiente |

### 18.1. Resultados de normalización

El análisis de dependencias funcionales permitió evaluar la estructura de las 23 relaciones del esquema relacional.

La aplicación de primera forma normal permitió verificar la ausencia de grupos repetitivos y la representación individual de los atributos.

La aplicación de segunda forma normal permitió evaluar las dependencias parciales respecto de las claves candidatas.

La aplicación de tercera forma normal permitió identificar posibles dependencias transitivas y determinantes que no corresponden a superclaves.

Como resultado del análisis se incorporó la propuesta de una restricción de unicidad sobre id_detalle en detalle_factura.

### 18.2. Ajuste derivado de la normalización

Bajo la propuesta de una factura por pedido y la correspondencia entre los detalles facturados y el pedido asociado, se identifica la dependencia funcional:

```text
id_detalle → id_factura
```

Si se permiten líneas repetidas, el determinante id_detalle no necesariamente constituye una superclave.

Se propone establecer:

```sql
UNIQUE (id_detalle)
```

La restricción, junto con NOT NULL, permite convertir id_detalle en una clave candidata alternativa.

La solución conserva las 23 relaciones, las 23 claves primarias y las 26 restricciones de clave foránea.

Con este ajuste se establecen siete claves candidatas alternativas y un total de 30 claves candidatas propuestas.

Si se requieren varias líneas de facturación por detalle de pedido, deberá revisarse el diseño.

### 18.3. Condiciones pendientes para tercera forma normal

| Relación | Condición pendiente |
|---|---|
| prueba_calidad | Validar si el estado de aprobación depende exclusivamente del tipo de prueba y del resultado. |
| lote_produccion | Validar si la fecha de vencimiento depende exclusivamente del producto y de la fecha de producción. |
| detalle_factura | Validar la restricción de unicidad sobre id_detalle y las reglas comerciales de facturación. |

El esquema relacional constituye una propuesta normalizada hasta tercera forma normal bajo las dependencias funcionales y reglas del negocio documentadas.

La validación realizada corresponde al diseño lógico y documental. No representa pruebas ejecutadas sobre una base de datos implementada.

### 18.4. Evidencias documentales

| Actividad | Documento |
|---|---|
| Transformación del modelo entidad-relación | esquema-relacional.md |
| Análisis de dependencias funcionales | dependencias-funcionales.md |
| Análisis de anomalías | normalizacion.md |
| Aplicación de formas normales | normalizacion.md |
| Criterios de integridad | integridad-calidad.md |
| Criterios de calidad | integridad-calidad.md |
| Justificación técnica | justificacion-tecnica.md |
| Seguimiento y control de cambios | bitacora.md |

### 18.5. Control de versiones

| Versión | Fecha | Descripción |
|---|---|---|
| 1.0 | 7 de diciembre de 2026 | Transformación inicial del modelo entidad-relación y definición de 23 relaciones. |
| 1.1 | 7 de diciembre de 2026 | Incorporación de los resultados de normalización, actualización de claves candidatas y restricción propuesta de unicidad en detalle_factura. |

## 19. Aspectos pendientes de validación

- Confirmar las longitudes y precisiones de los tipos de datos.
- Definir la unidad y el periodo de medición de la capacidad de producción.
- Confirmar la unicidad de los números de acta.
- Confirmar la unicidad de las identificaciones de clientes.
- Definir los catálogos de estados.
- Validar la asignación de un único administrador por finca.
- Confirmar la combinación de diferentes almacenamientos en un lote.
- Confirmar el manejo de entregas parciales.
- Validar la restricción de una factura por pedido.
- Validar la restricción UNIQUE(id_detalle) en detalle_factura.
- Confirmar las dependencias funcionales del estado de aprobación de pruebas.
- Confirmar las dependencias funcionales de la fecha de vencimiento de los lotes.
- Definir los parámetros de aceptación de las pruebas de calidad.
- Definir el manejo de resultados cuantitativos y cualitativos.
- Establecer el control de pérdidas, salidas parciales y transferencias entre tanques.
- Determinar si la capacidad del centro de acopio es independiente o derivada.
- Definir las políticas de redondeo monetario.
- Validar las dependencias funcionales y claves candidatas propuestas con las reglas definitivas del negocio.
- Confirmar el cumplimiento de las formas normales bajo dichas reglas.
- Implementar físicamente las tablas y restricciones.
- Ejecutar los casos de prueba de integridad y calidad.
- Medir los indicadores de calidad sobre datos representativos.
- Mantener la coherencia entre los documentos del repositorio.

## 20. Conclusiones

La transformación del modelo entidad-relación permitió establecer una propuesta de esquema relacional compuesta por 23 relaciones, con sus respectivos atributos, claves primarias y claves foráneas.

La utilización de relaciones asociativas permite representar adecuadamente las relaciones de muchos a muchos y conservar la información correspondiente a los procesos empresariales.

La definición de 23 claves primarias y 26 restricciones de clave foránea establece los fundamentos para garantizar la identificación de los registros y la integridad referencial.

El análisis de dependencias funcionales permitió identificar siete claves candidatas alternativas propuestas, obteniendo un total de 30 claves candidatas bajo las condiciones documentadas.

La definición preliminar de dominios y restricciones establece las bases para garantizar la integridad y consistencia de los datos.

El esquema relacional incorpora los resultados del análisis de anomalías y normalización hasta tercera forma normal.

La restricción propuesta en detalle_factura permite resolver la dependencia funcional identificada bajo las condiciones de facturación documentadas.

La estructura desarrollada facilita la trazabilidad de la información desde el origen de la materia prima hasta la comercialización de los productos terminados.

Como grupo, consideramos que el esquema relacional constituye una base técnica para la futura implementación de un sistema integrado de gestión de datos para Lácteos del Valle S.A.S.

Su validación definitiva dependerá de la confirmación de las reglas operativas, la implementación física y la ejecución de pruebas de integridad y calidad.

## 21. Referencias

Grupo 5. (2026). *Documento de requerimientos – TID-A1, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Reglas de negocio – TID-A1 y TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Modelo entidad-relación corregido – TID-A1 y TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Análisis de dependencias funcionales – TID-A2*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Análisis de anomalías y normalización – TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Criterios de integridad y calidad de los datos – TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Justificación técnica del esquema relacional normalizado – TID-A2*. Proyecto integrador Lácteos del Valle S.A.S.

---

[Volver al inicio](../README.md) |
[Requerimientos](../documentacion/requerimientos.md) |
[Reglas de negocio](../documentacion/reglas-de-negocio.md) |
[Modelo entidad-relación](modelo-entidad-relacion.md) |
[Dependencias funcionales](dependencias-funcionales.md) |
[Normalización](normalizacion.md) |
[Integridad y calidad](../documentacion/integridad-calidad.md) |
[Justificación técnica](../documentacion/justificacion-tecnica.md) |
[Bitácora](../bitacora.md)
