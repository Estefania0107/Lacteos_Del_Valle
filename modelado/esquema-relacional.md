
# Esquema relacional – TID-A2

## Lácteos del Valle S.A.S.

**Institución:** Institución Universitaria Antonio José Camacho  
**Programa:** Especialización en Gestión de Bases de Datos  
**Asignatura:** Modelado y Construcción de Bases de Datos Relacionales  
**Docente:** Paola Andrea Bedoya Toro  
**Grupo:** 5  
**Versión:** 1.0  
**Fecha:** 7 de diciembre de 2026  
**Estado:** Diseño lógico propuesto, pendiente de validación y normalización definitiva.

### Integrantes

- Estefanía Garcés Mejía.
- María Catalina Dinas Mina.
- Handryk Ferney Riascos Mosquera.

---

## 1. Introducción

El presente documento desarrolla la transformación del modelo entidad-relación corregido de Lácteos del Valle S.A.S. en un esquema relacional.

Esta transformación permite representar las entidades mediante relaciones o tablas, establecer sus atributos, identificar las claves primarias y foráneas, y definir las restricciones necesarias para garantizar la consistencia de la información.

El esquema constituye la base para el análisis de dependencias funcionales, la identificación de anomalías y la aplicación de las tres primeras formas normales.

## 2. Objetivo general

Transformar el modelo entidad-relación de Lácteos del Valle S.A.S. en un esquema relacional estructurado que permita representar los procesos empresariales y establecer los fundamentos de integridad, normalización y calidad de los datos.

## 3. Objetivos específicos

- Transformar las 23 entidades identificadas en relaciones.
- Definir los atributos de cada relación.
- Identificar las claves primarias simples y compuestas.
- Identificar las claves candidatas.
- Establecer las claves foráneas simples y compuestas.
- Representar las relaciones de uno a uno, uno a muchos y muchos a muchos.
- Proponer los dominios y tipos de datos.
- Identificar las restricciones de integridad.
- Preparar el esquema para el análisis de dependencias funcionales y normalización.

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
- detalle_factura.

### 4.4. Relaciones de uno a uno

Se incorpora una clave foránea con restricción de unicidad para impedir que un registro se encuentre asociado a más de un registro de la otra relación.

Ejemplo:

La relación factura contiene id_pedido como clave foránea única, debido a que se propone permitir como máximo una factura por pedido.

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

Se propone garantizar un único administrador por finca mediante una restricción adicional.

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

Se deberá determinar si la capacidad corresponde a un límite operativo independiente o a la suma de las capacidades de los tanques.

### 8.5. Relación tanque

Almacena la información de los tanques pertenecientes a los centros de acopio.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_tanque | INTEGER | PK, NN | Identificador del tanque. |
| id_centro | INTEGER | FK, NN | Centro de acopio asociado. |
| codigo_tanque | VARCHAR(40) | UQ, NN | Código único del tanque. |
| capacidad_litros | NUMERIC(14,3) | NN, CHECK | Capacidad máxima en litros. |
| estado | VARCHAR(20) | NN | Estado operativo del tanque. |

**Clave primaria:** id_tanque.

**Clave candidata alternativa:** codigo_tanque.

**Clave foránea:** id_centro referencia centro_acopio(id_centro).

### 8.6. Relación ruta

Registra las rutas utilizadas para la recolección y distribución.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_ruta | INTEGER | PK, NN | Identificador de la ruta. |
| origen | VARCHAR(150) | NN | Punto de origen. |
| destino | VARCHAR(150) | NN | Punto de destino. |
| tipo_ruta | VARCHAR(20) | NN, CHECK | Recolección o distribución. |
| descripcion | TEXT | NULL | Información complementaria. |

**Clave primaria:** id_ruta.

### 8.7. Relación recepcion_leche

Registra las recepciones de materia prima en los centros de acopio.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_recepcion | INTEGER | PK, NN | Identificador de la recepción. |
| id_finca | INTEGER | FK compuesta, NN | Finca de origen. |
| id_productor | INTEGER | FK compuesta, NN | Productor asociado a la finca. |
| id_centro | INTEGER | FK, NN | Centro receptor. |
| id_ruta | INTEGER | FK, NULL | Ruta de recolección asociada. |
| numero_acta | VARCHAR(50) | NN | Número del acta de recepción. |
| fecha_hora_recepcion | TIMESTAMP | NN | Fecha y hora de recepción. |
| cantidad_litros | NUMERIC(14,3) | NN, CHECK | Cantidad recibida en litros. |
| temperatura_recepcion | NUMERIC(6,2) | NN | Temperatura registrada en grados Celsius. |
| estado | VARCHAR(20) | NN, CHECK | Pendiente, aceptada o rechazada. |
| motivo_rechazo | TEXT | NULL condicional | Motivo obligatorio cuando la leche es rechazada. |

**Clave primaria:** id_recepcion.

**Claves foráneas:**

- (id_finca, id_productor) referencia finca_productor(id_finca, id_productor).
- id_centro referencia centro_acopio(id_centro).
- id_ruta referencia ruta(id_ruta).

La unicidad del número de acta deberá validarse antes de establecerlo como clave candidata.

### 8.8. Relación almacenamiento

Registra la distribución de la leche recibida entre los tanques.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_almacenamiento | INTEGER | PK, NN | Identificador del almacenamiento. |
| id_recepcion | INTEGER | FK, NN | Recepción de origen. |
| id_tanque | INTEGER | FK, NN | Tanque utilizado. |
| cantidad_litros | NUMERIC(14,3) | NN, CHECK | Cantidad almacenada. |
| fecha_hora_ingreso | TIMESTAMP | NN | Fecha y hora de ingreso. |
| fecha_hora_salida | TIMESTAMP | NULL | Fecha y hora de salida total del registro. |

**Clave primaria:** id_almacenamiento.

**Claves foráneas:**

- id_recepcion referencia recepcion_leche(id_recepcion).
- id_tanque referencia tanque(id_tanque).

### 8.9. Relación tipo_prueba

Contiene el catálogo de pruebas de calidad.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_tipo_prueba | INTEGER | PK, NN | Identificador del tipo de prueba. |
| nombre | VARCHAR(100) | NN | Nombre de la prueba. |
| categoria | VARCHAR(30) | NN, CHECK | Fisicoquímica o microbiológica. |
| unidad_medida | VARCHAR(30) | NULL | Unidad utilizada para expresar el resultado. |

**Clave primaria:** id_tipo_prueba.

### 8.10. Relación prueba_calidad

Registra los resultados de las evaluaciones realizadas a la leche.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_prueba | INTEGER | PK, NN | Identificador de la evaluación. |
| id_recepcion | INTEGER | FK, NN | Recepción evaluada. |
| id_tipo_prueba | INTEGER | FK, NN | Tipo de prueba aplicada. |
| fecha_hora | TIMESTAMP | NN | Fecha y hora de la evaluación. |
| resultado | VARCHAR(100) | NN | Resultado cuantitativo o cualitativo. |
| estado_aprobacion | VARCHAR(20) | NN | Estado del resultado. |
| observaciones | TEXT | NULL | Información complementaria. |

**Clave primaria:** id_prueba.

**Claves foráneas:**

- id_recepcion referencia recepcion_leche(id_recepcion).
- id_tipo_prueba referencia tipo_prueba(id_tipo_prueba).

Se conserva un resultado textual para admitir diferentes clases de pruebas. La necesidad de separar resultados numéricos y cualitativos deberá evaluarse posteriormente.

### 8.11. Relación producto

Almacena el catálogo de productos terminados.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_producto | INTEGER | PK, NN | Identificador del producto. |
| nombre | VARCHAR(150) | NN | Nombre del producto. |
| descripcion | TEXT | NULL | Descripción del producto. |
| categoria | VARCHAR(80) | NN | Categoría comercial. |
| unidad_medida | VARCHAR(30) | NN | Unidad de comercialización. |
| precio_referencia | NUMERIC(14,2) | NN, CHECK | Precio de referencia en pesos colombianos. |

**Clave primaria:** id_producto.

### 8.12. Relación lote_produccion

Registra los lotes generados durante el proceso productivo.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_lote | INTEGER | PK, NN | Identificador del lote. |
| id_producto | INTEGER | FK, NN | Producto elaborado. |
| codigo_lote | VARCHAR(50) | UQ, NN | Código único de trazabilidad. |
| fecha_produccion | DATE | NN | Fecha de elaboración. |
| fecha_vencimiento | DATE | NN, CHECK | Fecha de vencimiento. |
| cantidad_producida | NUMERIC(14,3) | NN, CHECK | Cantidad producida. |
| estado | VARCHAR(20) | NN | Estado del lote. |

**Clave primaria:** id_lote.

**Clave candidata alternativa:** codigo_lote.

**Clave foránea:** id_producto referencia producto(id_producto).

### 8.13. Relación detalle_lote

Representa la materia prima utilizada en cada lote.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_lote | INTEGER | PK, FK, NN | Lote de producción. |
| id_almacenamiento | INTEGER | PK, FK, NN | Registro de almacenamiento utilizado. |
| cantidad_litros_utilizados | NUMERIC(14,3) | NN, CHECK | Cantidad de leche utilizada. |

**Clave primaria compuesta:** (id_lote, id_almacenamiento).

**Claves foráneas:**

- id_lote referencia lote_produccion(id_lote).
- id_almacenamiento referencia almacenamiento(id_almacenamiento).

### 8.14. Relación insumo

Registra los insumos utilizados en los procesos productivos.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_insumo | INTEGER | PK, NN | Identificador del insumo. |
| nombre | VARCHAR(150) | NN | Nombre del insumo. |
| descripcion | TEXT | NULL | Descripción del insumo. |
| unidad_medida | VARCHAR(30) | NN | Unidad de medición. |

**Clave primaria:** id_insumo.

### 8.15. Relación consumo_insumo

Registra las cantidades de insumos utilizadas durante la producción.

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

### 8.16. Relación inventario

Registra las existencias disponibles por lote y ubicación.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_inventario | INTEGER | PK, NN | Identificador del inventario. |
| id_lote | INTEGER | FK, NN | Lote almacenado. |
| ubicacion | VARCHAR(150) | NN | Ubicación del inventario. |
| cantidad_disponible | NUMERIC(14,3) | NN, CHECK | Existencias disponibles. |
| fecha_actualizacion | TIMESTAMP | NN | Fecha de última actualización. |

**Clave primaria:** id_inventario.

**Clave candidata alternativa:** (id_lote, ubicacion).

**Clave foránea:** id_lote referencia lote_produccion(id_lote).

**Restricción adicional:** UNIQUE(id_lote, ubicacion).

### 8.17. Relación cliente

Almacena la información de los clientes de la empresa.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_cliente | INTEGER | PK, NN | Identificador del cliente. |
| identificacion | VARCHAR(30) | NN | Documento o identificación comercial. |
| nombre | VARCHAR(150) | NN | Nombre o razón social. |
| tipo_cliente | VARCHAR(40) | NN | Clasificación del cliente. |
| direccion | VARCHAR(250) | NN | Dirección del cliente. |
| telefono | VARCHAR(25) | NULL | Número de contacto. |
| correo | VARCHAR(150) | NULL | Correo electrónico. |

**Clave primaria:** id_cliente.

Se deberá validar si identificacion es única en todo el sistema o si requiere un tipo de documento adicional.

### 8.18. Relación pedido

Registra las solicitudes comerciales realizadas por los clientes.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_pedido | INTEGER | PK, NN | Identificador del pedido. |
| id_cliente | INTEGER | FK, NN | Cliente solicitante. |
| fecha_pedido | DATE | NN | Fecha de solicitud. |
| estado | VARCHAR(20) | NN | Estado del pedido. |

**Clave primaria:** id_pedido.

**Clave foránea:** id_cliente referencia cliente(id_cliente).

### 8.19. Relación detalle_pedido

Registra los lotes, cantidades y precios solicitados en cada pedido.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_detalle | INTEGER | PK, NN | Identificador del detalle. |
| id_pedido | INTEGER | FK, NN | Pedido asociado. |
| id_lote | INTEGER | FK, NN | Lote solicitado. |
| cantidad | NUMERIC(14,3) | NN, CHECK | Cantidad solicitada. |
| precio_unitario | NUMERIC(14,2) | NN, CHECK | Precio acordado por unidad. |

**Clave primaria:** id_detalle.

**Claves foráneas:**

- id_pedido referencia pedido(id_pedido).
- id_lote referencia lote_produccion(id_lote).

### 8.20. Relación entrega

Registra las entregas de productos asociadas a los pedidos.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_entrega | INTEGER | PK, NN | Identificador de la entrega. |
| id_pedido | INTEGER | FK, NN | Pedido asociado. |
| id_ruta | INTEGER | FK, NULL | Ruta de distribución. |
| fecha_entrega | TIMESTAMP | NULL condicional | Fecha y hora de entrega efectiva. |
| estado | VARCHAR(20) | NN | Estado de la entrega. |

**Clave primaria:** id_entrega.

**Claves foráneas:**

- id_pedido referencia pedido(id_pedido).
- id_ruta referencia ruta(id_ruta).

### 8.21. Relación detalle_entrega

Registra las cantidades efectivamente entregadas por cada detalle del pedido.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_entrega | INTEGER | PK, FK, NN | Entrega asociada. |
| id_detalle | INTEGER | PK, FK, NN | Detalle del pedido. |
| cantidad_entregada | NUMERIC(14,3) | NN, CHECK | Cantidad entregada. |

**Clave primaria compuesta:** (id_entrega, id_detalle).

**Claves foráneas:**

- id_entrega referencia entrega(id_entrega).
- id_detalle referencia detalle_pedido(id_detalle).

### 8.22. Relación factura

Registra la información general de facturación.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_factura | INTEGER | PK, NN | Identificador de la factura. |
| id_pedido | INTEGER | FK, UQ, NN | Pedido facturado. |
| numero_factura | VARCHAR(50) | UQ, NN | Número único de factura. |
| fecha_emision | DATE | NN | Fecha de emisión. |
| estado | VARCHAR(20) | NN | Estado de la factura. |

**Clave primaria:** id_factura.

**Claves candidatas alternativas:**

- numero_factura.
- id_pedido, bajo la propuesta de una factura por pedido.

**Clave foránea:** id_pedido referencia pedido(id_pedido).

### 8.23. Relación detalle_factura

Registra los productos facturados, sus cantidades, precios e impuestos.

| Atributo | Tipo de dato | Restricción | Descripción |
|---|---|---|---|
| id_detalle_factura | INTEGER | PK, NN | Identificador del detalle. |
| id_factura | INTEGER | FK, NN | Factura asociada. |
| id_detalle | INTEGER | FK, NN | Detalle del pedido facturado. |
| cantidad_facturada | NUMERIC(14,3) | NN, CHECK | Cantidad facturada. |
| precio_unitario | NUMERIC(14,2) | NN, CHECK | Precio unitario facturado. |
| tasa_impuesto | NUMERIC(7,6) | NN, CHECK | Proporción del impuesto entre cero y uno. |

**Clave primaria:** id_detalle_factura.

**Claves foráneas:**

- id_factura referencia factura(id_factura).
- id_detalle referencia detalle_pedido(id_detalle).

El precio facturado se conserva como dato histórico de la transacción. Su correspondencia con el precio del pedido deberá validarse mediante las reglas comerciales.

## 9. Resumen de claves primarias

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

**Total de claves primarias simples:** 20.

**Total de claves primarias compuestas:** 3.

## 10. Resumen de claves foráneas

| Relación dependiente | Clave foránea | Relación referenciada |
|---|---|---|
| finca_productor | id_finca | finca |
| finca_productor | id_productor | productor |
| tanque | id_centro | centro_acopio |
| recepcion_leche | id_finca, id_productor | finca_productor |
| recepcion_leche | id_centro | centro_acopio |
| recepcion_leche | id_ruta | ruta |
| almacenamiento | id_recepcion | recepcion_leche |
| almacenamiento | id_tanque | tanque |
| prueba_calidad | id_recepcion | recepcion_leche |
| prueba_calidad | id_tipo_prueba | tipo_prueba |
| lote_produccion | id_producto | producto |
| detalle_lote | id_lote | lote_produccion |
| detalle_lote | id_almacenamiento | almacenamiento |
| consumo_insumo | id_lote | lote_produccion |
| consumo_insumo | id_insumo | insumo |
| inventario | id_lote | lote_produccion |
| pedido | id_cliente | cliente |
| detalle_pedido | id_pedido | pedido |
| detalle_pedido | id_lote | lote_produccion |
| entrega | id_pedido | pedido |
| entrega | id_ruta | ruta |
| detalle_entrega | id_entrega | entrega |
| detalle_entrega | id_detalle | detalle_pedido |
| factura | id_pedido | pedido |
| detalle_factura | id_factura | factura |
| detalle_factura | id_detalle | detalle_pedido |

**Total de restricciones de clave foránea:** 26.

**Claves foráneas simples:** 25.

**Claves foráneas compuestas:** 1.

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

Las claves candidatas deberán ser mínimas, únicas y no admitir valores nulos.

La unicidad de numero_acta en recepcion_leche e identificacion en cliente permanece pendiente de validación.

## 12. Restricciones preliminares de dominio

| Relación | Atributo | Restricción propuesta |
|---|---|---|
| finca | capacidad_produccion | Mayor o igual a cero cuando se registre. |
| centro_acopio | capacidad_almacenamiento | Mayor que cero. |
| tanque | capacidad_litros | Mayor que cero. |
| ruta | tipo_ruta | recoleccion o distribucion. |
| recepcion_leche | cantidad_litros | Mayor que cero. |
| recepcion_leche | estado | pendiente, aceptada o rechazada. |
| recepcion_leche | motivo_rechazo | Obligatorio y no vacío cuando el estado sea rechazada. |
| almacenamiento | cantidad_litros | Mayor que cero. |
| almacenamiento | fecha_hora_salida | Igual o posterior a fecha_hora_ingreso cuando exista. |
| tipo_prueba | categoria | fisicoquimica o microbiologica. |
| producto | precio_referencia | Mayor o igual a cero. |
| lote_produccion | fecha_vencimiento | Posterior a fecha_produccion. |
| lote_produccion | cantidad_producida | Mayor que cero. |
| detalle_lote | cantidad_litros_utilizados | Mayor que cero. |
| consumo_insumo | cantidad_utilizada | Mayor que cero. |
| inventario | cantidad_disponible | Mayor o igual a cero. |
| detalle_pedido | cantidad | Mayor que cero. |
| detalle_pedido | precio_unitario | Mayor o igual a cero. |
| detalle_entrega | cantidad_entregada | Mayor que cero. |
| detalle_factura | cantidad_facturada | Mayor que cero. |
| detalle_factura | precio_unitario | Mayor o igual a cero. |
| detalle_factura | tasa_impuesto | Mayor o igual a cero y menor o igual a uno. |

Los catálogos definitivos de estados y los límites de aceptación de calidad deberán validarse antes de la implementación.

## 13. Restricciones de integridad entre relaciones

Algunas reglas requieren consultar varias relaciones y no pueden garantizarse exclusivamente mediante claves primarias, claves foráneas o restricciones CHECK.

| Código | Restricción |
|---|---|
| RI-01 | Cada finca deberá contar con un único administrador, según la propuesta de diseño. |
| RI-02 | El tanque utilizado deberá pertenecer al centro de acopio asociado a la recepción. |
| RI-03 | La suma de las cantidades distribuidas inicialmente entre tanques no podrá superar la cantidad recibida. |
| RI-04 | La ocupación simultánea de un tanque no podrá superar su capacidad máxima. |
| RI-05 | La leche pendiente o rechazada no podrá utilizarse en producción. |
| RI-06 | La aprobación de una recepción deberá cumplir las pruebas de calidad obligatorias. |
| RI-07 | La cantidad de leche utilizada no podrá superar la cantidad disponible del almacenamiento. |
| RI-08 | Los productos vencidos no podrán despacharse. |
| RI-09 | Las rutas asociadas a recepciones deberán ser de recolección. |
| RI-10 | Las rutas asociadas a entregas deberán ser de distribución. |
| RI-11 | Los detalles de una entrega deberán pertenecer al pedido asociado. |
| RI-12 | Las cantidades acumuladas entregadas no podrán superar las cantidades solicitadas. |
| RI-13 | Los detalles de una factura deberán pertenecer al pedido facturado. |
| RI-14 | Las cantidades acumuladas facturadas no podrán superar las cantidades solicitadas. |
| RI-15 | Los lotes, pedidos, entregas y facturas definitivos deberán contener los detalles correspondientes. |
| RI-16 | La fecha de ingreso al almacenamiento no podrá ser anterior a la recepción de origen. |
| RI-17 | La fecha efectiva de entrega no podrá ser anterior a la fecha del pedido. |
| RI-18 | La fecha de emisión de la factura no podrá ser anterior a la fecha del pedido. |

Estas restricciones podrán implementarse posteriormente mediante índices únicos, restricciones declarativas, disparadores, procedimientos y operaciones transaccionales, según corresponda.

Las operaciones que modifican cantidades acumuladas deberán considerar el control de concurrencia para evitar inconsistencias.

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

Los datos anteriores son exclusivamente ilustrativos y no corresponden a registros reales ni a pruebas ejecutadas sobre una base de datos.

## 18. Validación preliminar del esquema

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
| Claves candidatas alternativas identificadas | 6 |
| Relaciones asociativas | 7 |
| Tipos de datos | Propuestos |
| Restricciones de dominio | Propuestas |
| Análisis de dependencias funcionales | Pendiente |
| Análisis de anomalías | Pendiente |
| Normalización hasta tercera forma normal | Pendiente |
| Implementación SQL | Pendiente |
| Pruebas de integridad | Pendiente |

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
- Definir los parámetros de aceptación de las pruebas de calidad.
- Definir el manejo de resultados cuantitativos y cualitativos.
- Establecer el control de pérdidas, salidas parciales y transferencias entre tanques.
- Determinar si la capacidad del centro de acopio es independiente o derivada.
- Definir las políticas de redondeo monetario.
- Verificar las dependencias funcionales y las claves candidatas.
- Demostrar el cumplimiento de las formas normales.

## 20. Conclusiones

La transformación del modelo entidad-relación permitió establecer una propuesta de esquema relacional compuesta por 23 relaciones, con sus respectivos atributos, claves primarias y claves foráneas.

La utilización de relaciones asociativas permite representar adecuadamente las relaciones de muchos a muchos y conservar la información correspondiente a los procesos empresariales.

La definición preliminar de dominios y restricciones establece las bases para garantizar la integridad y consistencia de los datos.

El esquema relacional constituye el punto de partida para el análisis de dependencias funcionales, la identificación de anomalías y la aplicación de las tres primeras formas normales.

Su validación definitiva dependerá de la revisión de las reglas operativas y del desarrollo de las siguientes actividades de TID-A2.

## 21. Referencias

Bedoya Toro, P. A. (2026). *Proyecto integrador y Saber 1: Modelado y normalización de datos relacionales*. Institución Universitaria Antonio José Camacho.

Grupo 5. (2026). *Documento de requerimientos – TID-A1, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Reglas de negocio – TID-A1 y TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Modelo entidad-relación corregido – TID-A1 y TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

---

[Volver al inicio](../README.md) |
[Requerimientos](../documentacion/requerimientos.md) |
[Reglas de negocio](../documentacion/reglas-de-negocio.md) |
[Modelo entidad-relación](modelo-entidad-relacion.md) |
[Bitácora](../bitacora.md)
