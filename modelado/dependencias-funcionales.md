
# Análisis de dependencias funcionales – TID-A2

## Lácteos del Valle S.A.S.

**Institución:** Institución Universitaria Antonio José Camacho  
**Programa:** Especialización en Gestión de Bases de Datos  
**Asignatura:** Modelado y Construcción de Bases de Datos Relacionales  
**Docente:** Paola Andrea Bedoya Toro  
**Grupo:** 5  
**Versión:** 1.0  
**Fecha:** 7 de diciembre de 2026  

### Integrantes

- Estefanía Garcés Mejía.
- María Catalina Dinas Mina.
- Handryk Ferney Riascos Mosquera.

---

## 1. Introducción

El análisis de dependencias funcionales constituye una etapa fundamental en el diseño de bases de datos relacionales, debido a que permite identificar las relaciones de determinación existentes entre los atributos de una tabla.

En el proyecto integrador de Lácteos del Valle S.A.S., este análisis se realiza sobre las 23 relaciones obtenidas mediante la transformación del modelo entidad-relación corregido.

Su finalidad es identificar las claves candidatas, reconocer posibles dependencias parciales y transitivas, y establecer los fundamentos para la aplicación de la primera, segunda y tercera forma normal.

## 2. Objetivo general

Analizar las dependencias funcionales del esquema relacional de Lácteos del Valle S.A.S., identificando los atributos determinantes, las claves candidatas y las posibles dependencias que puedan generar redundancias o inconsistencias en la información.

## 3. Objetivos específicos

- Identificar las dependencias funcionales de las 23 relaciones.
- Reconocer los atributos determinantes y dependientes.
- Identificar las claves primarias y candidatas alternativas.
- Analizar las dependencias funcionales completas.
- Identificar posibles dependencias parciales.
- Identificar posibles dependencias transitivas.
- Establecer los fundamentos para la normalización hasta tercera forma normal.
- Documentar las condiciones y supuestos que requieren validación.

## 4. Fundamentos conceptuales

### 4.1. Dependencia funcional

Una dependencia funcional establece que el valor de un atributo o conjunto de atributos determina de manera única el valor de otro atributo o conjunto de atributos dentro de una relación.

Se representa mediante la siguiente notación:

```text
X → Y
```

Donde:

- X representa el atributo o conjunto de atributos determinantes.
- Y representa el atributo o conjunto de atributos dependientes.

Esto significa que, si dos registros presentan el mismo valor de X, necesariamente deberán presentar el mismo valor de Y.

### 4.2. Dependencia funcional completa

Una dependencia funcional es completa cuando un atributo depende de todo el conjunto determinante y no de una parte de este.

Ejemplo:

```text
(id_lote, id_almacenamiento) → cantidad_litros_utilizados
```

La cantidad utilizada depende de la combinación entre el lote y el almacenamiento.

### 4.3. Dependencia funcional parcial

Se presenta cuando un atributo depende de una parte de una clave candidata compuesta y no de la totalidad de esta.

Ejemplo hipotético:

```text
(id_finca, id_productor) → nombre_productor

id_productor → nombre_productor
```

En este caso, el nombre del productor depende únicamente de id_productor.

Para evitar esta dependencia parcial, el nombre se conserva en la relación productor y no en finca_productor.

### 4.4. Dependencia funcional transitiva

Se presenta cuando un atributo determina otro atributo mediante un determinante intermedio.

Ejemplo hipotético:

```text
id_tanque → id_centro

id_centro → nombre_centro

id_tanque → nombre_centro
```

Para evitar almacenar información redundante, nombre_centro se conserva en centro_acopio y no en tanque.

### 4.5. Clave candidata

Es un atributo o conjunto mínimo de atributos que permite identificar de manera única cada registro de una relación.

Una relación puede tener varias claves candidatas, de las cuales una se selecciona como clave primaria.

### 4.6. Atributo primo

Es aquel atributo que forma parte de al menos una clave candidata.

### 4.7. Atributo no primo

Es aquel atributo que no pertenece a ninguna clave candidata.

### 4.8. Cierre de atributos

El cierre de un conjunto de atributos X, representado como X+, corresponde al conjunto de atributos que pueden determinarse mediante las dependencias funcionales establecidas.

Si el cierre de X contiene todos los atributos de una relación, X constituye una superclave.

Si además ningún subconjunto propio de X determina todos los atributos, X constituye una clave candidata.

## 5. Metodología del análisis

Para cada relación se aplican los siguientes pasos:

1. Identificar los atributos definidos en el esquema relacional.
2. Identificar la clave primaria.
3. Identificar las claves candidatas alternativas.
4. Establecer las dependencias funcionales principales.
5. Revisar las posibles dependencias parciales.
6. Revisar las posibles dependencias transitivas.
7. Verificar la coherencia con las reglas del negocio.
8. Registrar las condiciones pendientes de validación.

Las dependencias funcionales se establecen a partir de las reglas semánticas del modelo y no únicamente de coincidencias entre datos de ejemplo.

## 6. Análisis de dependencias funcionales por relación

### 6.1. Relación productor

**Atributos:**

```text
productor(
    id_productor,
    documento,
    nombre,
    telefono,
    correo,
    estado
)
```

**Clave primaria:** id_productor.

**Clave candidata alternativa:** documento.

**Dependencias funcionales:**

```text
id_productor → documento, nombre, telefono, correo, estado

documento → id_productor, nombre, telefono, correo, estado
```

**Análisis:**

El identificador y el documento permiten identificar de manera única al productor.

No se identifican dependencias parciales, debido a que las claves candidatas son simples.

No se identifican dependencias transitivas problemáticas bajo las reglas propuestas.

### 6.2. Relación finca

**Atributos:**

```text
finca(
    id_finca,
    nombre,
    municipio,
    direccion,
    capacidad_produccion
)
```

**Clave primaria:** id_finca.

**Dependencia funcional:**

```text
id_finca → nombre, municipio, direccion, capacidad_produccion
```

**Análisis:**

Los atributos describen directamente a la finca identificada.

No se establece el nombre como clave candidata, debido a que pueden existir fincas con nombres iguales.

La unidad y el periodo de medición de capacidad_produccion requieren validación.

### 6.3. Relación finca_productor

**Atributos:**

```text
finca_productor(
    id_finca,
    id_productor,
    es_administrador
)
```

**Clave primaria compuesta:** (id_finca, id_productor).

**Dependencia funcional:**

```text
(id_finca, id_productor) → es_administrador
```

**Análisis:**

El atributo es_administrador depende de la combinación entre la finca y el productor.

Un productor puede administrar una finca y participar en otra sin ejercer funciones administrativas.

No se establece que id_finca o id_productor determinen individualmente es_administrador.

La dependencia es completa bajo las reglas propuestas.

La existencia de un único administrador por finca constituye una restricción condicional de unicidad y requiere validación.

### 6.4. Relación centro_acopio

**Atributos:**

```text
centro_acopio(
    id_centro,
    nombre,
    municipio,
    direccion,
    capacidad_almacenamiento
)
```

**Clave primaria:** id_centro.

**Dependencia funcional:**

```text
id_centro → nombre, municipio, direccion, capacidad_almacenamiento
```

**Análisis:**

Los atributos dependen del identificador del centro de acopio.

Se deberá determinar si capacidad_almacenamiento representa una capacidad operativa independiente o un valor calculado a partir de los tanques.

Si corresponde a un valor derivado, se recomienda calcularlo mediante una consulta para evitar inconsistencias.

### 6.5. Relación tanque

**Atributos:**

```text
tanque(
    id_tanque,
    id_centro,
    codigo_tanque,
    capacidad_litros,
    estado
)
```

**Clave primaria:** id_tanque.

**Clave candidata alternativa:** codigo_tanque.

**Dependencias funcionales:**

```text
id_tanque → id_centro, codigo_tanque, capacidad_litros, estado

codigo_tanque → id_tanque, id_centro, capacidad_litros, estado
```

**Análisis:**

Cada tanque puede identificarse mediante su identificador o su código único.

La información descriptiva del centro de acopio no se almacena en esta relación.

Esto evita dependencias transitivas asociadas con los atributos del centro.

### 6.6. Relación ruta

**Atributos:**

```text
ruta(
    id_ruta,
    origen,
    destino,
    tipo_ruta,
    descripcion
)
```

**Clave primaria:** id_ruta.

**Dependencia funcional:**

```text
id_ruta → origen, destino, tipo_ruta, descripcion
```

**Análisis:**

Los atributos dependen del identificador de la ruta.

No se considera que origen y destino constituyan una clave candidata, debido a que pueden existir rutas diferentes entre los mismos puntos.

### 6.7. Relación recepcion_leche

**Atributos:**

```text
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
```

**Clave primaria:** id_recepcion.

**Dependencia funcional:**

```text
id_recepcion → id_finca, id_productor, id_centro,
               id_ruta, numero_acta, fecha_hora_recepcion,
               cantidad_litros, temperatura_recepcion,
               estado, motivo_rechazo
```

**Análisis:**

Los atributos representan información correspondiente a una recepción específica.

Los datos descriptivos del productor, la finca, el centro de acopio y la ruta se conservan en sus respectivas relaciones.

La combinación (id_finca, id_productor) constituye una clave foránea compuesta, pero no una clave candidata de recepcion_leche, debido a que pueden existir múltiples recepciones para la misma asociación.

El atributo numero_acta podrá considerarse una clave candidata únicamente si se confirma su unicidad.

El estado de rechazo condiciona la obligatoriedad de motivo_rechazo, pero no determina un motivo específico.

### 6.8. Relación almacenamiento

**Atributos:**

```text
almacenamiento(
    id_almacenamiento,
    id_recepcion,
    id_tanque,
    cantidad_litros,
    fecha_hora_ingreso,
    fecha_hora_salida
)
```

**Clave primaria:** id_almacenamiento.

**Dependencia funcional:**

```text
id_almacenamiento → id_recepcion, id_tanque,
                    cantidad_litros, fecha_hora_ingreso,
                    fecha_hora_salida
```

**Análisis:**

Cada registro representa una operación de almacenamiento de leche.

No se establece la combinación (id_recepcion, id_tanque) como clave candidata, debido a que podrían existir diferentes operaciones de almacenamiento entre una misma recepción y un mismo tanque.

Los datos descriptivos del tanque y de la recepción se mantienen separados.

### 6.9. Relación tipo_prueba

**Atributos:**

```text
tipo_prueba(
    id_tipo_prueba,
    nombre,
    categoria,
    unidad_medida
)
```

**Clave primaria:** id_tipo_prueba.

**Dependencia funcional:**

```text
id_tipo_prueba → nombre, categoria, unidad_medida
```

**Análisis:**

La categoría y la unidad de medida se conservan en el catálogo de tipos de prueba.

Esto evita repetir dicha información en cada resultado registrado.

No se establece nombre como clave candidata hasta confirmar su unicidad.

### 6.10. Relación prueba_calidad

**Atributos:**

```text
prueba_calidad(
    id_prueba,
    id_recepcion,
    id_tipo_prueba,
    fecha_hora,
    resultado,
    estado_aprobacion,
    observaciones
)
```

**Clave primaria:** id_prueba.

**Dependencia funcional:**

```text
id_prueba → id_recepcion, id_tipo_prueba, fecha_hora,
            resultado, estado_aprobacion, observaciones
```

**Análisis:**

Cada evaluación posee un identificador independiente.

No se establece la combinación (id_recepcion, id_tipo_prueba) como clave candidata, debido a que una prueba puede repetirse.

La categoría y la unidad de medida se obtienen mediante la relación tipo_prueba.

No se presupone que resultado determine por sí solo estado_aprobacion, debido a que los criterios de aceptación pueden depender del tipo de prueba y de las condiciones aplicables.

Si posteriormente se establece una regla fija que determine automáticamente la aprobación, deberá revisarse si este atributo debe almacenarse como evidencia histórica o calcularse.

### 6.11. Relación producto

**Atributos:**

```text
producto(
    id_producto,
    nombre,
    descripcion,
    categoria,
    unidad_medida,
    precio_referencia
)
```

**Clave primaria:** id_producto.

**Dependencia funcional:**

```text
id_producto → nombre, descripcion, categoria,
              unidad_medida, precio_referencia
```

**Análisis:**

Los atributos describen directamente al producto.

No se establece que categoria determine unidad_medida o precio_referencia, debido a que los productos de una misma categoría pueden presentar diferentes características comerciales.

### 6.12. Relación lote_produccion

**Atributos:**

```text
lote_produccion(
    id_lote,
    id_producto,
    codigo_lote,
    fecha_produccion,
    fecha_vencimiento,
    cantidad_producida,
    estado
)
```

**Clave primaria:** id_lote.

**Clave candidata alternativa:** codigo_lote.

**Dependencias funcionales:**

```text
id_lote → id_producto, codigo_lote, fecha_produccion,
          fecha_vencimiento, cantidad_producida, estado

codigo_lote → id_lote, id_producto, fecha_produccion,
              fecha_vencimiento, cantidad_producida, estado
```

**Análisis:**

Cada lote puede identificarse mediante su identificador o su código único.

La información descriptiva del producto permanece en producto.

La fecha de vencimiento se conserva como característica del lote.

Si posteriormente se establece que la fecha de vencimiento depende exclusivamente del producto y de la fecha de producción, deberá revisarse dicha dependencia.

### 6.13. Relación detalle_lote

**Atributos:**

```text
detalle_lote(
    id_lote,
    id_almacenamiento,
    cantidad_litros_utilizados
)
```

**Clave primaria compuesta:** (id_lote, id_almacenamiento).

**Dependencia funcional:**

```text
(id_lote, id_almacenamiento) → cantidad_litros_utilizados
```

**Análisis:**

La cantidad de leche utilizada depende de la combinación entre el lote y el almacenamiento.

Un almacenamiento puede aportar leche a varios lotes.

Un lote puede utilizar leche de diferentes almacenamientos, según la propuesta de diseño.

No se identifican dependencias parciales bajo estas condiciones.

### 6.14. Relación insumo

**Atributos:**

```text
insumo(
    id_insumo,
    nombre,
    descripcion,
    unidad_medida
)
```

**Clave primaria:** id_insumo.

**Dependencia funcional:**

```text
id_insumo → nombre, descripcion, unidad_medida
```

**Análisis:**

Los atributos describen directamente al insumo.

La unidad de medida se conserva en el catálogo para evitar su repetición en los registros de consumo.

### 6.15. Relación consumo_insumo

**Atributos:**

```text
consumo_insumo(
    id_consumo,
    id_lote,
    id_insumo,
    cantidad_utilizada
)
```

**Clave primaria:** id_consumo.

**Dependencia funcional:**

```text
id_consumo → id_lote, id_insumo, cantidad_utilizada
```

**Análisis:**

Cada registro identifica un consumo de insumo asociado a un lote.

No se establece la combinación (id_lote, id_insumo) como clave candidata, debido a que podrían registrarse varios consumos del mismo insumo durante la elaboración de un lote.

Si se decide consolidar un único consumo por lote e insumo, deberá incorporarse una restricción de unicidad y analizarse esta combinación como clave candidata alternativa.

### 6.16. Relación inventario

**Atributos:**

```text
inventario(
    id_inventario,
    id_lote,
    ubicacion,
    cantidad_disponible,
    fecha_actualizacion
)
```

**Clave primaria:** id_inventario.

**Clave candidata alternativa:** (id_lote, ubicacion).

**Dependencias funcionales:**

```text
id_inventario → id_lote, ubicacion,
                cantidad_disponible, fecha_actualizacion

(id_lote, ubicacion) → id_inventario,
                       cantidad_disponible,
                       fecha_actualizacion
```

**Análisis:**

La existencia disponible corresponde a un lote ubicado en un lugar específico.

Ni id_lote ni ubicacion determinan individualmente cantidad_disponible o fecha_actualizacion.

Por lo tanto, los atributos no primos dependen completamente de la clave candidata compuesta.

La unicidad de la combinación (id_lote, ubicacion) deberá garantizarse mediante una restricción UNIQUE.

### 6.17. Relación cliente

**Atributos:**

```text
cliente(
    id_cliente,
    identificacion,
    nombre,
    tipo_cliente,
    direccion,
    telefono,
    correo
)
```

**Clave primaria:** id_cliente.

**Dependencia funcional:**

```text
id_cliente → identificacion, nombre, tipo_cliente,
             direccion, telefono, correo
```

**Análisis:**

Los atributos describen directamente al cliente.

La identificación podrá considerarse una clave candidata cuando se confirme que es única y suficiente para distinguir todos los clientes.

Si existen diferentes tipos de documentos, deberá evaluarse la necesidad de incorporar dicho atributo.

### 6.18. Relación pedido

**Atributos:**

```text
pedido(
    id_pedido,
    id_cliente,
    fecha_pedido,
    estado
)
```

**Clave primaria:** id_pedido.

**Dependencia funcional:**

```text
id_pedido → id_cliente, fecha_pedido, estado
```

**Análisis:**

Cada pedido se identifica mediante id_pedido.

Los datos personales y comerciales del cliente se conservan en cliente.

El total del pedido se obtiene a partir de los detalles correspondientes.

### 6.19. Relación detalle_pedido

**Atributos:**

```text
detalle_pedido(
    id_detalle,
    id_pedido,
    id_lote,
    cantidad,
    precio_unitario
)
```

**Clave primaria:** id_detalle.

**Dependencia funcional:**

```text
id_detalle → id_pedido, id_lote, cantidad, precio_unitario
```

**Análisis:**

Cada detalle representa una línea comercial asociada a un pedido y a un lote.

El precio unitario corresponde al valor acordado en la transacción y puede diferir del precio de referencia del producto.

No se presupone que id_lote determine precio_unitario.

La combinación (id_pedido, id_lote) no se establece como clave candidata hasta confirmar si se permite repetir un lote en diferentes líneas del pedido.

### 6.20. Relación entrega

**Atributos:**

```text
entrega(
    id_entrega,
    id_pedido,
    id_ruta,
    fecha_entrega,
    estado
)
```

**Clave primaria:** id_entrega.

**Dependencia funcional:**

```text
id_entrega → id_pedido, id_ruta, fecha_entrega, estado
```

**Análisis:**

Cada entrega posee un identificador independiente.

Un pedido puede asociarse con varias entregas, según la propuesta de entregas parciales.

Por esta razón, id_pedido no constituye una clave candidata de entrega.

### 6.21. Relación detalle_entrega

**Atributos:**

```text
detalle_entrega(
    id_entrega,
    id_detalle,
    cantidad_entregada
)
```

**Clave primaria compuesta:** (id_entrega, id_detalle).

**Dependencia funcional:**

```text
(id_entrega, id_detalle) → cantidad_entregada
```

**Análisis:**

La cantidad entregada depende de la combinación entre una entrega y un detalle del pedido.

Un mismo detalle puede distribuirse entre varias entregas.

No se identifican dependencias parciales bajo la propuesta de entregas parciales.

La correspondencia entre el pedido de la entrega y el pedido del detalle deberá garantizarse mediante una restricción adicional de integridad.

### 6.22. Relación factura

**Atributos:**

```text
factura(
    id_factura,
    id_pedido,
    numero_factura,
    fecha_emision,
    estado
)
```

**Clave primaria:** id_factura.

**Claves candidatas alternativas:**

- numero_factura.
- id_pedido, bajo la propuesta de una factura por pedido.

**Dependencias funcionales:**

```text
id_factura → id_pedido, numero_factura,
             fecha_emision, estado

numero_factura → id_factura, id_pedido,
                 fecha_emision, estado

id_pedido → id_factura, numero_factura,
            fecha_emision, estado
```

**Análisis:**

Las dependencias asociadas con id_pedido son válidas únicamente bajo la restricción de una factura por pedido.

Si se permite emitir varias facturas para un mismo pedido, id_pedido dejará de constituir una clave candidata.

Los valores totales de facturación se obtienen a partir de detalle_factura.

### 6.23. Relación detalle_factura

**Atributos:**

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

**Clave primaria:** id_detalle_factura.

**Dependencia funcional principal:**

```text
id_detalle_factura → id_factura, id_detalle,
                     cantidad_facturada, precio_unitario,
                     tasa_impuesto
```

**Análisis:**

Cada detalle representa una línea de facturación.

El precio unitario facturado se conserva como información histórica de la transacción.

No se establece que id_detalle determine necesariamente precio_unitario o tasa_impuesto, debido a que las condiciones comerciales y tributarias requieren validación.

Si se confirma que el precio facturado siempre debe ser idéntico al precio del pedido, deberá analizarse la dependencia adicional:

```text
id_detalle → precio_unitario
```

Asimismo, bajo la regla de una factura por pedido y la obligación de que cada detalle facturado pertenezca al pedido de la factura, puede existir la siguiente dependencia:

```text
id_detalle → id_factura
```

Esta dependencia se deriva de las restricciones entre pedido, detalle_pedido y factura.

Si se permite repetir un detalle de pedido en varias líneas de una misma factura, id_detalle no será una superclave y esta dependencia deberá revisarse durante la normalización.

Si se establece una única línea de facturación por detalle de pedido, id_detalle podrá convertirse en clave candidata alternativa mediante una restricción de unicidad.

La decisión definitiva se documentará durante el análisis de tercera forma normal.

## 7. Resumen de dependencias funcionales

| Código | Relación | Determinante principal | Determinantes alternativos propuestos |
|---|---|---|---|
| DF-01 | productor | id_productor | documento |
| DF-02 | finca | id_finca | Ninguno identificado |
| DF-03 | finca_productor | (id_finca, id_productor) | Ninguno identificado |
| DF-04 | centro_acopio | id_centro | Ninguno identificado |
| DF-05 | tanque | id_tanque | codigo_tanque |
| DF-06 | ruta | id_ruta | Ninguno identificado |
| DF-07 | recepcion_leche | id_recepcion | numero_acta, pendiente de validación |
| DF-08 | almacenamiento | id_almacenamiento | Ninguno identificado |
| DF-09 | tipo_prueba | id_tipo_prueba | Ninguno confirmado |
| DF-10 | prueba_calidad | id_prueba | Ninguno identificado |
| DF-11 | producto | id_producto | Ninguno identificado |
| DF-12 | lote_produccion | id_lote | codigo_lote |
| DF-13 | detalle_lote | (id_lote, id_almacenamiento) | Ninguno identificado |
| DF-14 | insumo | id_insumo | Ninguno identificado |
| DF-15 | consumo_insumo | id_consumo | (id_lote, id_insumo), pendiente de validación |
| DF-16 | inventario | id_inventario | (id_lote, ubicacion) |
| DF-17 | cliente | id_cliente | identificacion, pendiente de validación |
| DF-18 | pedido | id_pedido | Ninguno identificado |
| DF-19 | detalle_pedido | id_detalle | (id_pedido, id_lote), pendiente de validación |
| DF-20 | entrega | id_entrega | Ninguno identificado |
| DF-21 | detalle_entrega | (id_entrega, id_detalle) | Ninguno identificado |
| DF-22 | factura | id_factura | numero_factura, id_pedido |
| DF-23 | detalle_factura | id_detalle_factura | id_detalle, pendiente de validación |

El resumen presenta los determinantes correspondientes a las claves primarias y posibles claves candidatas. Las dependencias adicionales que no necesariamente constituyen claves se analizan en las secciones específicas.

## 8. Análisis de claves candidatas

| Relación | Claves candidatas propuestas |
|---|---|
| productor | id_productor, documento |
| finca | id_finca |
| finca_productor | (id_finca, id_productor) |
| centro_acopio | id_centro |
| tanque | id_tanque, codigo_tanque |
| ruta | id_ruta |
| recepcion_leche | id_recepcion |
| almacenamiento | id_almacenamiento |
| tipo_prueba | id_tipo_prueba |
| prueba_calidad | id_prueba |
| producto | id_producto |
| lote_produccion | id_lote, codigo_lote |
| detalle_lote | (id_lote, id_almacenamiento) |
| insumo | id_insumo |
| consumo_insumo | id_consumo |
| inventario | id_inventario, (id_lote, ubicacion) |
| cliente | id_cliente |
| pedido | id_pedido |
| detalle_pedido | id_detalle |
| entrega | id_entrega |
| detalle_entrega | (id_entrega, id_detalle) |
| factura | id_factura, numero_factura, id_pedido |
| detalle_factura | id_detalle_factura |

**Total de claves primarias seleccionadas:** 23.

**Total de claves candidatas alternativas propuestas:** 6.

**Total de claves candidatas identificadas:** 29.

Las cifras corresponden al esquema relacional actual y están condicionadas por las restricciones de unicidad propuestas.

## 9. Análisis del cierre de atributos

### 9.1. Relación productor

Dependencias funcionales:

```text
id_productor → documento, nombre, telefono, correo, estado

documento → id_productor, nombre, telefono, correo, estado
```

Cierre del identificador:

```text
{id_productor}+ = {
    id_productor,
    documento,
    nombre,
    telefono,
    correo,
    estado
}
```

Cierre del documento:

```text
{documento}+ = {
    id_productor,
    documento,
    nombre,
    telefono,
    correo,
    estado
}
```

Ambos atributos determinan la totalidad de la relación y son mínimos.

Por lo tanto, constituyen claves candidatas bajo las restricciones establecidas.

### 9.2. Relación finca_productor

Dependencia funcional:

```text
(id_finca, id_productor) → es_administrador
```

Cierre de la combinación:

```text
{id_finca, id_productor}+ = {
    id_finca,
    id_productor,
    es_administrador
}
```

Cierres individuales:

```text
{id_finca}+ = {id_finca}

{id_productor}+ = {id_productor}
```

Ninguno de los atributos individuales determina toda la relación.

Por lo tanto, la combinación constituye una clave candidata compuesta y mínima.

### 9.3. Relación detalle_lote

Dependencia funcional:

```text
(id_lote, id_almacenamiento) → cantidad_litros_utilizados
```

Cierre:

```text
{id_lote, id_almacenamiento}+ = {
    id_lote,
    id_almacenamiento,
    cantidad_litros_utilizados
}
```

Cierres individuales:

```text
{id_lote}+ = {id_lote}

{id_almacenamiento}+ = {id_almacenamiento}
```

La combinación determina todos los atributos y ninguno de sus componentes puede eliminarse sin perder dicha propiedad.

### 9.4. Relación inventario

Dependencias funcionales:

```text
id_inventario → id_lote, ubicacion,
                cantidad_disponible, fecha_actualizacion

(id_lote, ubicacion) → id_inventario,
                       cantidad_disponible,
                       fecha_actualizacion
```

Cierre de la clave primaria:

```text
{id_inventario}+ = {
    id_inventario,
    id_lote,
    ubicacion,
    cantidad_disponible,
    fecha_actualizacion
}
```

Cierre de la clave candidata alternativa:

```text
{id_lote, ubicacion}+ = {
    id_inventario,
    id_lote,
    ubicacion,
    cantidad_disponible,
    fecha_actualizacion
}
```

Cierres individuales:

```text
{id_lote}+ = {id_lote}

{ubicacion}+ = {ubicacion}
```

La combinación (id_lote, ubicacion) constituye una clave candidata mínima bajo la regla de una existencia por lote y ubicación.

### 9.5. Relación detalle_entrega

Dependencia funcional:

```text
(id_entrega, id_detalle) → cantidad_entregada
```

Cierre:

```text
{id_entrega, id_detalle}+ = {
    id_entrega,
    id_detalle,
    cantidad_entregada
}
```

Cierres individuales:

```text
{id_entrega}+ = {id_entrega}

{id_detalle}+ = {id_detalle}
```

La combinación constituye una clave candidata compuesta bajo la propuesta de entregas parciales.

### 9.6. Relación factura

Bajo la restricción de una factura por pedido:

```text
{id_factura}+ = {
    id_factura,
    id_pedido,
    numero_factura,
    fecha_emision,
    estado
}

{numero_factura}+ = {
    id_factura,
    id_pedido,
    numero_factura,
    fecha_emision,
    estado
}

{id_pedido}+ = {
    id_factura,
    id_pedido,
    numero_factura,
    fecha_emision,
    estado
}
```

Los tres atributos constituyen claves candidatas simples bajo las restricciones de unicidad propuestas.

## 10. Análisis de dependencias parciales

La revisión de dependencias parciales se concentra en todas las relaciones que poseen claves candidatas compuestas, independientemente de si estas fueron seleccionadas como claves primarias.

| Relación | Clave candidata compuesta | Atributos no primos | Resultado preliminar |
|---|---|---|---|
| finca_productor | (id_finca, id_productor) | es_administrador | Dependencia completa |
| detalle_lote | (id_lote, id_almacenamiento) | cantidad_litros_utilizados | Dependencia completa |
| inventario | (id_lote, ubicacion) | cantidad_disponible, fecha_actualizacion | Dependencia completa |
| detalle_entrega | (id_entrega, id_detalle) | cantidad_entregada | Dependencia completa |

Bajo las dependencias funcionales establecidas, no se identifican dependencias parciales de atributos no primos en estas relaciones.

Las relaciones restantes poseen únicamente claves candidatas simples dentro del esquema actualmente propuesto.

Este resultado deberá revisarse si se incorporan nuevas claves candidatas compuestas.

## 11. Análisis de dependencias transitivas

### 11.1. Información del productor y la finca

En una estructura no normalizada podría presentarse:

```text
id_recepcion → id_productor

id_productor → nombre_productor, telefono, correo
```

La información del productor se conserva en productor.

### 11.2. Información del centro de acopio

En una estructura no normalizada podría presentarse:

```text
id_tanque → id_centro

id_centro → nombre_centro, direccion
```

La información descriptiva se conserva en centro_acopio.

### 11.3. Información de los tipos de prueba

En una estructura no normalizada podría presentarse:

```text
id_prueba → id_tipo_prueba

id_tipo_prueba → nombre, categoria, unidad_medida
```

Los atributos descriptivos se conservan en tipo_prueba.

### 11.4. Información del producto

En una estructura no normalizada podría presentarse:

```text
id_lote → id_producto

id_producto → nombre, categoria, unidad_medida
```

La información del producto se conserva en producto.

### 11.5. Información del cliente

En una estructura no normalizada podría presentarse:

```text
id_pedido → id_cliente

id_cliente → nombre, direccion, telefono, correo
```

Los datos del cliente se conservan en cliente.

### 11.6. Información del insumo

En una estructura no normalizada podría presentarse:

```text
id_consumo → id_insumo

id_insumo → nombre, descripcion, unidad_medida
```

Los datos descriptivos del insumo se conservan en insumo.

### 11.7. Información del detalle de factura

Bajo la propuesta de una factura por pedido y la correspondencia obligatoria entre los detalles del pedido y la factura, se presenta:

```text
id_detalle_factura → id_detalle

id_detalle → id_factura
```

Si id_detalle no es una clave candidata de detalle_factura, esta dependencia puede generar un incumplimiento de tercera forma normal.

Se deberá determinar si corresponde establecer una única línea de facturación por detalle de pedido o modificar la estructura para evitar la dependencia problemática.

### 11.8. Resultado del análisis

La separación de entidades descriptivas permite evitar diversas dependencias transitivas que podrían aparecer en estructuras de datos no normalizadas.

Sin embargo, la revisión de detalle_factura y de los atributos derivados o condicionados por reglas operativas permanece pendiente antes de certificar el cumplimiento de tercera forma normal.

## 12. Dependencias funcionales pendientes de validación

| Relación | Dependencia o condición por revisar | Motivo |
|---|---|---|
| recepcion_leche | numero_acta → demás atributos | Confirmar si el número de acta es único. |
| cliente | identificacion → demás atributos | Confirmar la unicidad de la identificación. |
| tipo_prueba | nombre → demás atributos | Confirmar si los nombres de pruebas son únicos. |
| consumo_insumo | (id_lote, id_insumo) → demás atributos | Determinar si se permiten consumos repetidos. |
| detalle_pedido | (id_pedido, id_lote) → demás atributos | Determinar si un lote puede repetirse en un pedido. |
| factura | id_pedido → demás atributos | Validar la propuesta de una factura por pedido. |
| detalle_factura | id_detalle → id_factura | Revisar la dependencia derivada de las reglas de facturación. |
| detalle_factura | id_detalle → precio_unitario | Determinar si el precio facturado es independiente o idéntico al precio del pedido. |
| detalle_factura | id_detalle → demás atributos | Confirmar si existe una única línea facturada por detalle de pedido. |
| prueba_calidad | (id_tipo_prueba, resultado) → estado_aprobacion | Determinar si existen criterios fijos y suficientes para la aprobación. |
| lote_produccion | (id_producto, fecha_produccion) → fecha_vencimiento | Determinar si la fecha de vencimiento se calcula mediante reglas fijas. |

Adicionalmente, se deberá determinar si capacidad_almacenamiento de centro_acopio representa un valor independiente o derivado de las capacidades de los tanques.

La existencia de valores derivados no implica automáticamente una violación de tercera forma normal, pero puede generar redundancias e inconsistencias entre relaciones.

## 13. Relación entre dependencias funcionales e integridad

Las dependencias funcionales permiten identificar restricciones de unicidad y relaciones de determinación entre atributos.

Sin embargo, no todas las reglas del negocio corresponden a dependencias funcionales.

Por ejemplo:

- La cantidad almacenada no puede superar la cantidad recibida.
- La cantidad utilizada no puede superar la cantidad disponible.
- La leche rechazada no puede utilizarse en producción.
- Las cantidades entregadas no pueden superar las cantidades solicitadas.
- La fecha de vencimiento debe ser posterior a la fecha de producción.
- El tanque debe pertenecer al centro de acopio correspondiente.
- Los detalles de una factura deben pertenecer al pedido facturado.

Estas condiciones requieren restricciones de dominio, integridad referencial o validaciones adicionales entre registros.

## 14. Resultados del análisis

| Elemento | Resultado |
|---|---|
| Relaciones analizadas | 23 |
| Claves primarias identificadas | 23 |
| Claves primarias simples | 20 |
| Claves primarias compuestas | 3 |
| Claves candidatas alternativas propuestas | 6 |
| Total de claves candidatas propuestas | 29 |
| Relaciones con claves candidatas compuestas | 4 |
| Dependencias parciales identificadas bajo las reglas actuales | Ninguna |
| Dependencias transitivas potenciales | Identificadas y analizadas |
| Dependencia adicional en detalle_factura | Requiere resolución |
| Validación definitiva de dependencias funcionales | Pendiente de revisión |
| Demostración de tercera forma normal | Pendiente |

## 15. Conclusiones

El análisis de dependencias funcionales permitió identificar los atributos determinantes y dependientes de las 23 relaciones que conforman el esquema relacional de Lácteos del Valle S.A.S.

La identificación de claves primarias y candidatas alternativas establece los fundamentos para evaluar la unicidad y la correcta organización de los datos.

El análisis de las relaciones con claves candidatas compuestas permitió identificar dependencias funcionales completas, sin evidenciar dependencias parciales bajo las reglas propuestas.

La separación de entidades descriptivas contribuye a reducir posibles dependencias transitivas y redundancias.

No obstante, se identificaron condiciones que requieren revisión, especialmente en el proceso de facturación, los resultados de calidad y los atributos derivados.

Estos resultados constituyen la base para el análisis de anomalías y la aplicación de las tres primeras formas normales.

## 16. Referencias

Bedoya Toro, P. A. (2026). *Proyecto integrador y Saber 1: Modelado y normalización de datos relacionales*. Institución Universitaria Antonio José Camacho.

Grupo 5. (2026). *Documento de requerimientos – TID-A1, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Reglas de negocio – TID-A1 y TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Modelo entidad-relación corregido – TID-A1 y TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Esquema relacional – TID-A2, versión 1.0*. Proyecto integrador Lácteos del Valle S.A.S.

---

[Volver al inicio](../README.md) |
[Requerimientos](../documentacion/requerimientos.md) |
[Reglas de negocio](../documentacion/reglas-de-negocio.md) |
[Modelo entidad-relación](modelo-entidad-relacion.md) |
[Esquema relacional](esquema-relacional.md) |
[Bitácora](../bitacora.md)
