
# Análisis de dependencias funcionales – TID-A2

## Lácteos del Valle S.A.S.

**Institución:** Institución Universitaria Antonio José Camacho  
**Programa:** Especialización en Gestión de Bases de Datos  
**Asignatura:** Modelado y Construcción de Bases de Datos Relacionales  
**Docente:** Paola Andrea Bedoya Toro  
**Grupo:** 5  
**Periodo académico:** 2026-2027  
**Versión:** 1.1  
**Fecha:** 7 de diciembre de 2026  
**Estado:** Análisis de dependencias funcionales actualizado conforme al proceso de normalización hasta tercera forma normal, sujeto a las condiciones documentadas.

### Integrantes

- Estefanía Garcés Mejía.
- María Catalina Dinas Mina.
- Handryk Ferney Riascos Mosquera.

---

## 1. Introducción

El análisis de dependencias funcionales constituye una etapa fundamental en el diseño de bases de datos relacionales, debido a que permite identificar las relaciones de determinación existentes entre los atributos de una tabla.

En el proyecto integrador de Lácteos del Valle S.A.S., este análisis se realiza sobre las 23 relaciones obtenidas mediante la transformación del modelo entidad-relación corregido.

Su finalidad es identificar las claves candidatas, reconocer posibles dependencias parciales y transitivas, y establecer los fundamentos para la aplicación de la primera, segunda y tercera forma normal.

La presente versión incorpora los resultados obtenidos durante el proceso de normalización, especialmente la propuesta de establecer una restricción de unicidad sobre el atributo id_detalle de la relación detalle_factura.

Asimismo, mantiene la coherencia con el esquema relacional actualizado, los criterios de integridad y calidad de los datos y la justificación técnica del proyecto.

## 2. Objetivo general

Analizar las dependencias funcionales del esquema relacional de Lácteos del Valle S.A.S., identificando los atributos determinantes, las claves candidatas y las posibles dependencias que puedan generar redundancias o inconsistencias en la información, con el propósito de establecer una estructura normalizada hasta tercera forma normal bajo las reglas del negocio documentadas.

## 3. Objetivos específicos

- Identificar las dependencias funcionales de las 23 relaciones.
- Reconocer los atributos determinantes y dependientes.
- Identificar las claves primarias y candidatas alternativas.
- Analizar las dependencias funcionales completas.
- Identificar posibles dependencias parciales.
- Identificar posibles dependencias transitivas.
- Analizar el cierre de los atributos.
- Verificar la minimalidad de las claves candidatas.
- Establecer los fundamentos para la normalización hasta tercera forma normal.
- Incorporar las decisiones derivadas del análisis de normalización.
- Mantener la coherencia con el esquema relacional actualizado.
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

Las dependencias funcionales se establecen a partir de las reglas semánticas del negocio y deben cumplirse en todas las instancias válidas de una relación.

### 4.2. Dependencia funcional completa

Una dependencia funcional es completa cuando un atributo depende de todo el conjunto determinante y no de una parte de este.

Ejemplo:

```text
(id_lote, id_almacenamiento) → cantidad_litros_utilizados
```

La cantidad utilizada depende de la combinación entre el lote y el almacenamiento.

Ninguno de los atributos individuales determina por sí solo la cantidad utilizada.

### 4.3. Dependencia funcional parcial

Se presenta cuando un atributo depende de una parte de una clave candidata compuesta y no de la totalidad de esta.

Ejemplo hipotético:

```text
(id_finca, id_productor) → nombre_productor

id_productor → nombre_productor
```

En este caso, el nombre del productor depende únicamente de id_productor.

Para evitar esta dependencia parcial, el nombre se conserva en la relación productor y no en finca_productor.

La segunda forma normal exige que los atributos no primos dependan completamente de todas las claves candidatas.

### 4.4. Dependencia funcional transitiva

Se presenta cuando un atributo determina otro atributo mediante un determinante intermedio.

Ejemplo hipotético:

```text
id_tanque → id_centro

id_centro → nombre_centro

id_tanque → nombre_centro
```

Para evitar almacenar información redundante, nombre_centro se conserva en centro_acopio y no en tanque.

La tercera forma normal permite evaluar las dependencias funcionales que presentan determinantes que no constituyen superclaves.

### 4.5. Clave candidata

Es un atributo o conjunto mínimo de atributos que permite identificar de manera única cada registro de una relación.

Una relación puede tener varias claves candidatas, de las cuales una se selecciona como clave primaria.

Las claves candidatas deberán cumplir las propiedades de unicidad y minimalidad.

En su implementación relacional, deberán garantizarse mediante restricciones que impidan valores nulos y duplicados.

### 4.6. Atributo primo

Es aquel atributo que forma parte de al menos una clave candidata.

### 4.7. Atributo no primo

Es aquel atributo que no pertenece a ninguna clave candidata.

### 4.8. Cierre de atributos

El cierre de un conjunto de atributos X, representado como X+, corresponde al conjunto de atributos que pueden determinarse mediante las dependencias funcionales establecidas.

Si el cierre de X contiene todos los atributos de una relación, X constituye una superclave.

Si además ningún subconjunto propio de X determina todos los atributos, X constituye una clave candidata.

### 4.9. Superclave

Una superclave corresponde a un atributo o conjunto de atributos que permite identificar de manera única todos los registros de una relación.

A diferencia de una clave candidata, una superclave puede contener atributos adicionales que no son necesarios para garantizar la identificación.

### 4.10. Relación con la tercera forma normal

Una relación cumple la tercera forma normal cuando, para cada dependencia funcional no trivial X → A, se cumple al menos una de las siguientes condiciones:

- X constituye una superclave.
- A constituye un atributo primo.

Este criterio permite evaluar las dependencias funcionales identificadas y determinar si se requieren ajustes en el esquema relacional.

## 5. Metodología del análisis

Para cada relación se aplican los siguientes pasos:

1. Identificar los atributos definidos en el esquema relacional.
2. Identificar la clave primaria.
3. Identificar las claves candidatas alternativas.
4. Establecer las dependencias funcionales principales.
5. Identificar los atributos primos y no primos cuando corresponda.
6. Analizar el cierre de los atributos determinantes.
7. Revisar las posibles dependencias parciales.
8. Revisar las posibles dependencias transitivas.
9. Verificar la coherencia con las reglas del negocio.
10. Incorporar las decisiones derivadas de la normalización.
11. Registrar las condiciones pendientes de validación.

Las dependencias funcionales se establecen a partir de las reglas semánticas del modelo y no únicamente de coincidencias entre datos de ejemplo.

El análisis corresponde al diseño lógico y documental. No constituye una validación ejecutada sobre una base de datos implementada.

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

**Resultado:** Compatible con tercera forma normal bajo las dependencias establecidas.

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

**Resultado:** Compatible con tercera forma normal bajo las dependencias establecidas.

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

La existencia de un único administrador por finca constituye una restricción condicional de unicidad.

Esta condición no implica que id_finca determine es_administrador en todos los registros de la relación.

**Resultado:** Compatible con tercera forma normal bajo las dependencias establecidas.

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

La existencia de un valor derivado entre diferentes relaciones no constituye automáticamente una violación de tercera forma normal.

**Resultado:** Compatible con tercera forma normal bajo las dependencias establecidas, con una condición adicional de consistencia pendiente de validación.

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

**Resultado:** Compatible con tercera forma normal bajo las dependencias establecidas.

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

El atributo tipo_ruta permite diferenciar las rutas de recolección y distribución.

**Resultado:** Compatible con tercera forma normal bajo las dependencias establecidas.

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

**Resultado:** Compatible con tercera forma normal bajo las dependencias establecidas.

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

La correspondencia entre el centro de acopio de la recepción y el centro al que pertenece el tanque deberá garantizarse mediante controles adicionales de integridad.

**Resultado:** Compatible con tercera forma normal bajo las dependencias establecidas.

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

Las categorías propuestas corresponden a pruebas fisicoquímicas y microbiológicas.

No se establece nombre como clave candidata hasta confirmar su unicidad.

**Resultado:** Compatible con tercera forma normal bajo las dependencias establecidas.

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

Si posteriormente se establece una regla fija y suficiente para determinar automáticamente la aprobación, deberá analizarse la siguiente dependencia:

```text
(id_tipo_prueba, resultado) → estado_aprobacion
```

Si dicha dependencia se cumple para todas las instancias válidas y su determinante no constituye una superclave, deberá revisarse el diseño.

Actualmente, el estado de aprobación se conserva como evidencia histórica de la evaluación.

**Resultado:** Tercera forma normal condicionada a la validación de las reglas de aprobación.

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

**Resultado:** Compatible con tercera forma normal bajo las dependencias establecidas.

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

Si posteriormente se establece que la fecha de vencimiento depende exclusivamente del producto y de la fecha de producción, deberá analizarse la siguiente dependencia:

```text
(id_producto, fecha_produccion) → fecha_vencimiento
```

Si dicha dependencia se cumple de manera general, deberá revisarse si corresponde calcular la fecha de vencimiento o modificar el diseño para evitar redundancias.

**Resultado:** Tercera forma normal condicionada a la validación de las reglas de vencimiento.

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

**Resultado:** Compatible con tercera forma normal bajo las dependencias establecidas.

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

**Resultado:** Compatible con tercera forma normal bajo las dependencias establecidas.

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

**Resultado:** Compatible con tercera forma normal bajo las dependencias establecidas.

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

La unicidad de la combinación deberá garantizarse mediante la siguiente restricción:

```sql
UNIQUE (id_lote, ubicacion)
```

Los dos atributos deberán ser obligatorios.

**Resultado:** Compatible con tercera forma normal bajo las dependencias establecidas.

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

**Resultado:** Compatible con tercera forma normal bajo las dependencias establecidas.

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

**Resultado:** Compatible con tercera forma normal bajo las dependencias establecidas.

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

**Resultado:** Compatible con tercera forma normal bajo las dependencias establecidas.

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

**Resultado:** Compatible con tercera forma normal bajo las dependencias establecidas.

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

**Resultado:** Compatible con tercera forma normal bajo las dependencias establecidas.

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

Las restricciones de unicidad propuestas corresponden a:

```sql
UNIQUE (numero_factura)

UNIQUE (id_pedido)
```

Ambos atributos deberán ser obligatorios.

Los valores totales de facturación se obtienen a partir de detalle_factura.

**Resultado:** Compatible con tercera forma normal bajo las dependencias y restricciones propuestas.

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

**Clave candidata alternativa propuesta:** id_detalle.

**Dependencias funcionales:**

```text
id_detalle_factura → id_factura, id_detalle,
                     cantidad_facturada, precio_unitario,
                     tasa_impuesto

id_detalle → id_detalle_factura, id_factura,
             cantidad_facturada, precio_unitario,
             tasa_impuesto
```

**Análisis de la estructura inicial:**

Cada detalle representa una línea de facturación.

Bajo la regla de una factura por pedido y la obligación de que cada detalle facturado pertenezca al pedido asociado a la factura, se identifica la siguiente dependencia:

```text
id_detalle → id_factura
```

Esta dependencia se deriva de las restricciones entre pedido, detalle_pedido y factura.

Si se permite repetir un detalle de pedido en varias líneas de una misma factura, id_detalle no constituye necesariamente una superclave.

En esta situación, la dependencia puede generar un incumplimiento de tercera forma normal, debido a que id_factura es un atributo no primo.

**Solución propuesta durante la normalización:**

Se propone establecer una única línea de facturación por cada detalle de pedido.

Para ello, se incorpora la siguiente restricción:

```sql
UNIQUE (id_detalle)
```

El atributo id_detalle deberá conservar también la restricción NOT NULL.

De esta manera, id_detalle constituye una clave candidata alternativa y determina todos los atributos de detalle_factura.

**Atributos primos:**

- id_detalle_factura.
- id_detalle.

**Atributos no primos:**

- id_factura.
- cantidad_facturada.
- precio_unitario.
- tasa_impuesto.

La dependencia id_detalle → id_factura deja de representar un incumplimiento de tercera forma normal bajo la nueva restricción propuesta, debido a que id_detalle constituye una superclave.

El precio unitario facturado se conserva como información histórica de la transacción.

La correspondencia entre el precio del pedido y el precio facturado deberá validarse mediante las reglas comerciales.

La restricción de unicidad no garantiza por sí sola que el detalle pertenezca al pedido asociado a la factura. Esta condición requiere controles adicionales de integridad.

**Resultado:** Compatible con tercera forma normal bajo la restricción propuesta, pendiente de validación de las reglas de facturación.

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
| DF-09 | tipo_prueba | id_tipo_prueba | nombre, pendiente de validación |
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
| DF-23 | detalle_factura | id_detalle_factura | id_detalle, incorporado como propuesta de normalización |

El resumen presenta los determinantes correspondientes a las claves primarias y posibles claves candidatas.

Las dependencias adicionales que no necesariamente constituyen claves se analizan en las secciones específicas.

Los atributos pendientes de validación que todavía no cuentan con una restricción de unicidad propuesta en el esquema no se incluyen en el total consolidado de claves candidatas.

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
| detalle_factura | id_detalle_factura, id_detalle |

### 8.1. Consolidación de claves candidatas

| Elemento | Cantidad |
|---|---:|
| Claves primarias simples | 20 |
| Claves primarias compuestas | 3 |
| Total de claves primarias seleccionadas | 23 |
| Claves candidatas alternativas simples | 6 |
| Claves candidatas alternativas compuestas | 1 |
| Total de claves candidatas alternativas propuestas | 7 |
| Total de claves candidatas propuestas | 30 |

Las cifras corresponden al esquema relacional actualizado y están condicionadas por las restricciones de unicidad propuestas.

### 8.2. Restricciones de unicidad

| Código | Relación | Atributo o combinación |
|---|---|---|
| UQ-01 | productor | documento |
| UQ-02 | tanque | codigo_tanque |
| UQ-03 | lote_produccion | codigo_lote |
| UQ-04 | inventario | (id_lote, ubicacion) |
| UQ-05 | factura | numero_factura |
| UQ-06 | factura | id_pedido |
| UQ-07 | detalle_factura | id_detalle |

Las restricciones UQ-06 y UQ-07 se encuentran condicionadas a la validación de las reglas de facturación.

### 8.3. Comparación entre versiones

| Elemento | Versión 1.0 | Versión 1.1 |
|---|---:|---:|
| Relaciones analizadas | 23 | 23 |
| Claves primarias | 23 | 23 |
| Claves candidatas alternativas propuestas | 6 | 7 |
| Total de claves candidatas propuestas | 29 | 30 |
| Claves foráneas | 26 | 26 |

La modificación corresponde a la incorporación de id_detalle como clave candidata alternativa de detalle_factura.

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

### 9.7. Relación detalle_factura

#### Situación anterior a la normalización

Bajo la regla de una factura por pedido y la correspondencia entre los detalles facturados y el pedido asociado, se establece:

```text
id_detalle_factura → id_factura, id_detalle,
                     cantidad_facturada, precio_unitario,
                     tasa_impuesto

id_detalle → id_factura
```

Cierre de id_detalle antes de incorporar la restricción de unicidad, considerando únicamente las dependencias indicadas:

```text
{id_detalle}+ = {
    id_detalle,
    id_factura
}
```

El cierre no contiene todos los atributos de la relación.

Por lo tanto, id_detalle no constituye una superclave bajo esta estructura inicial.

#### Situación posterior a la normalización propuesta

Se incorpora la restricción:

```sql
UNIQUE (id_detalle)
```

El atributo id_detalle también deberá ser obligatorio.

Las dependencias funcionales actualizadas corresponden a:

```text
id_detalle_factura → id_factura, id_detalle,
                     cantidad_facturada, precio_unitario,
                     tasa_impuesto

id_detalle → id_detalle_factura, id_factura,
             cantidad_facturada, precio_unitario,
             tasa_impuesto
```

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

Ambos identificadores determinan todos los atributos de la relación.

Al tratarse de determinantes simples y no existir una dependencia desde el conjunto vacío bajo las reglas propuestas, cumplen la propiedad de minimalidad.

Por lo tanto, ambos constituyen claves candidatas.

Esta solución se encuentra condicionada a la aceptación de una única línea de facturación por cada detalle de pedido.

### 9.8. Relación tanque

```text
{id_tanque}+ = {
    id_tanque,
    id_centro,
    codigo_tanque,
    capacidad_litros,
    estado
}

{codigo_tanque}+ = {
    id_tanque,
    id_centro,
    codigo_tanque,
    capacidad_litros,
    estado
}
```

Ambos determinantes constituyen claves candidatas bajo la restricción de unicidad del código del tanque.

### 9.9. Relación lote_produccion

```text
{id_lote}+ = {
    id_lote,
    id_producto,
    codigo_lote,
    fecha_produccion,
    fecha_vencimiento,
    cantidad_producida,
    estado
}

{codigo_lote}+ = {
    id_lote,
    id_producto,
    codigo_lote,
    fecha_produccion,
    fecha_vencimiento,
    cantidad_producida,
    estado
}
```

Ambos determinantes constituyen claves candidatas bajo la restricción de unicidad del código del lote.

### 9.10. Consolidación del análisis de cierres

| Relación | Determinante analizado | Resultado |
|---|---|---|
| productor | id_productor | Clave candidata |
| productor | documento | Clave candidata |
| finca_productor | (id_finca, id_productor) | Clave candidata compuesta |
| detalle_lote | (id_lote, id_almacenamiento) | Clave candidata compuesta |
| inventario | id_inventario | Clave candidata |
| inventario | (id_lote, ubicacion) | Clave candidata compuesta |
| detalle_entrega | (id_entrega, id_detalle) | Clave candidata compuesta |
| factura | id_factura | Clave candidata |
| factura | numero_factura | Clave candidata |
| factura | id_pedido | Clave candidata propuesta |
| detalle_factura | id_detalle_factura | Clave candidata |
| detalle_factura | id_detalle | Clave candidata propuesta |
| tanque | id_tanque | Clave candidata |
| tanque | codigo_tanque | Clave candidata |
| lote_produccion | id_lote | Clave candidata |
| lote_produccion | codigo_lote | Clave candidata |

Se desarrollan 16 cierres de claves candidatas correspondientes a nueve relaciones, incluyendo todas las relaciones con claves candidatas alternativas o compuestas.

En las relaciones restantes, el cierre de la clave primaria se obtiene directamente de las dependencias funcionales documentadas en la sección 6.

## 10. Análisis de dependencias parciales

La revisión de dependencias parciales se concentra en todas las relaciones que poseen claves candidatas compuestas, independientemente de si estas fueron seleccionadas como claves primarias.

| Relación | Clave candidata compuesta | Atributos no primos | Resultado |
|---|---|---|---|
| finca_productor | (id_finca, id_productor) | es_administrador | Dependencia completa |
| detalle_lote | (id_lote, id_almacenamiento) | cantidad_litros_utilizados | Dependencia completa |
| inventario | (id_lote, ubicacion) | cantidad_disponible, fecha_actualizacion | Dependencia completa |
| detalle_entrega | (id_entrega, id_detalle) | cantidad_entregada | Dependencia completa |

Bajo las dependencias funcionales establecidas, no se identifican dependencias parciales de atributos no primos en estas relaciones.

Las relaciones restantes poseen únicamente claves candidatas simples dentro del esquema actualmente propuesto.

La incorporación de id_detalle como clave candidata alternativa de detalle_factura no genera dependencias parciales, debido a que corresponde a una clave simple.

### 10.1. Resultado respecto de segunda forma normal

| Elemento | Resultado |
|---|---|
| Relaciones analizadas | 23 |
| Relaciones con claves candidatas compuestas | 4 |
| Relaciones con únicamente claves candidatas simples | 19 |
| Dependencias parciales identificadas | Ninguna bajo las reglas propuestas |
| Segunda forma normal | Compatible bajo las dependencias establecidas |

Este resultado deberá revisarse si se incorporan nuevas claves candidatas compuestas o dependencias funcionales adicionales.

## 11. Análisis de dependencias transitivas

### 11.1. Información del productor y la finca

En una estructura no normalizada podría presentarse:

```text
id_recepcion → id_productor

id_productor → nombre_productor, telefono, correo
```

La información del productor se conserva en productor.

La información descriptiva de la finca se conserva en finca.

La recepción utiliza una clave foránea compuesta hacia finca_productor para garantizar la asociación correspondiente.

### 11.2. Información del centro de acopio

En una estructura no normalizada podría presentarse:

```text
id_tanque → id_centro

id_centro → nombre_centro, direccion
```

La información descriptiva se conserva en centro_acopio.

Esto evita repetir el nombre y la dirección del centro en cada tanque.

### 11.3. Información de los tipos de prueba

En una estructura no normalizada podría presentarse:

```text
id_prueba → id_tipo_prueba

id_tipo_prueba → nombre, categoria, unidad_medida
```

Los atributos descriptivos se conservan en tipo_prueba.

La relación prueba_calidad almacena únicamente la información correspondiente a la evaluación realizada.

### 11.4. Información del producto

En una estructura no normalizada podría presentarse:

```text
id_lote → id_producto

id_producto → nombre, categoria, unidad_medida
```

La información del producto se conserva en producto.

Esto permite evitar la repetición de sus características en cada lote elaborado.

### 11.5. Información del cliente

En una estructura no normalizada podría presentarse:

```text
id_pedido → id_cliente

id_cliente → nombre, direccion, telefono, correo
```

Los datos del cliente se conservan en cliente.

El pedido almacena únicamente la referencia correspondiente y los atributos propios de la operación comercial.

### 11.6. Información del insumo

En una estructura no normalizada podría presentarse:

```text
id_consumo → id_insumo

id_insumo → nombre, descripcion, unidad_medida
```

Los datos descriptivos del insumo se conservan en insumo.

Esto evita duplicar la información en cada registro de consumo.

### 11.7. Información del detalle de factura

Bajo la propuesta de una factura por pedido y la correspondencia obligatoria entre los detalles del pedido y la factura, se presenta:

```text
id_detalle_factura → id_detalle

id_detalle → id_factura
```

En la estructura inicial, si id_detalle no constituye una superclave, la dependencia hacia id_factura puede generar un incumplimiento de tercera forma normal.

Durante el proceso de normalización se propone incorporar:

```sql
UNIQUE (id_detalle)
```

El atributo deberá ser obligatorio.

Con esta restricción se establece la dependencia:

```text
id_detalle → id_detalle_factura, id_factura,
             cantidad_facturada, precio_unitario,
             tasa_impuesto
```

El determinante id_detalle se convierte en una clave candidata alternativa.

Por lo tanto, la dependencia hacia id_factura cumple el criterio de tercera forma normal bajo la nueva restricción propuesta.

### 11.8. Alternativas de diseño para facturación

| Alternativa | Descripción | Consideración |
|---|---|---|
| A | Establecer una línea de factura por detalle de pedido. | Permite conservar las 23 relaciones y establecer id_detalle como clave candidata. |
| B | Permitir varias líneas de factura por detalle de pedido y revisar la necesidad de almacenar id_factura en detalle_factura. | Requiere modificar el diseño si se mantiene una factura por pedido. |
| C | Permitir varias facturas por pedido. | Requiere revisar las cardinalidades, las claves candidatas y las reglas de facturación. |

Para el alcance actual del proyecto se propone la alternativa A.

La decisión conserva la estructura general del esquema relacional y permite resolver la dependencia funcional identificada.

No obstante, deberá confirmarse que la organización no requiere múltiples líneas de facturación para un mismo detalle de pedido.

### 11.9. Resultado del análisis

La separación de entidades descriptivas permite evitar diversas dependencias transitivas que podrían aparecer en estructuras de datos no normalizadas.

La dependencia identificada en detalle_factura cuenta con una solución de diseño propuesta.

Las condiciones relacionadas con la aprobación de pruebas, la fecha de vencimiento de los lotes y las reglas de facturación requieren validación definitiva.

## 12. Dependencias funcionales pendientes de validación

| Relación | Dependencia o condición por revisar | Motivo |
|---|---|---|
| recepcion_leche | numero_acta → demás atributos | Confirmar si el número de acta es único. |
| cliente | identificacion → demás atributos | Confirmar la unicidad de la identificación. |
| tipo_prueba | nombre → demás atributos | Confirmar si los nombres de pruebas son únicos. |
| consumo_insumo | (id_lote, id_insumo) → demás atributos | Determinar si se permiten consumos repetidos. |
| detalle_pedido | (id_pedido, id_lote) → demás atributos | Determinar si un lote puede repetirse en un pedido. |
| factura | id_pedido → demás atributos | Validar la propuesta de una factura por pedido. |
| detalle_factura | id_detalle → id_factura | Validar las reglas que originan esta dependencia. |
| detalle_factura | id_detalle → precio_unitario | Confirmar la correspondencia comercial entre el precio del pedido y el precio facturado. |
| detalle_factura | id_detalle → demás atributos | Validar la propuesta de una única línea facturada por detalle de pedido. |
| prueba_calidad | (id_tipo_prueba, resultado) → estado_aprobacion | Determinar si existen criterios fijos y suficientes para la aprobación. |
| lote_produccion | (id_producto, fecha_produccion) → fecha_vencimiento | Determinar si la fecha de vencimiento se calcula mediante reglas fijas. |

Adicionalmente, se deberá determinar si capacidad_almacenamiento de centro_acopio representa un valor independiente o derivado de las capacidades de los tanques.

La existencia de valores derivados no implica automáticamente una violación de tercera forma normal, pero puede generar redundancias e inconsistencias entre relaciones.

### 12.1. Condiciones específicas de tercera forma normal

| Relación | Condición | Estado |
|---|---|---|
| prueba_calidad | Validar si la aprobación depende exclusivamente del tipo de prueba y del resultado. | Pendiente de validación |
| lote_produccion | Validar si el vencimiento depende exclusivamente del producto y de la fecha de producción. | Pendiente de validación |
| detalle_factura | Validar la restricción UNIQUE(id_detalle) y las reglas de facturación. | Solución propuesta, pendiente de validación |

Estas condiciones se encuentran documentadas en el análisis de normalización y en el esquema relacional actualizado.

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
- Las existencias del inventario no pueden ser negativas.
- Una recepción rechazada debe registrar el motivo correspondiente.
- Las cantidades facturadas no pueden superar las cantidades solicitadas.

Estas condiciones requieren restricciones de dominio, integridad referencial o validaciones adicionales entre registros.

### 13.1. Relación con los mecanismos de integridad

| Mecanismo | Aplicación |
|---|---|
| PRIMARY KEY | Garantiza la identificación única de los registros. |
| UNIQUE | Garantiza la unicidad de los atributos o combinaciones establecidos. |
| NOT NULL | Garantiza la obligatoriedad de los atributos. |
| FOREIGN KEY | Garantiza la existencia de registros relacionados. |
| CHECK | Permite validar condiciones de dominio dentro de un registro. |
| Índices únicos parciales | Permiten establecer restricciones condicionales de unicidad. |
| Disparadores | Permiten aplicar determinadas validaciones adicionales entre registros. |
| Transacciones | Permiten garantizar la ejecución completa y consistente de operaciones relacionadas. |

Las restricciones que requieren consultar otras relaciones deberán implementarse mediante mecanismos adecuados y no exclusivamente mediante CHECK.

### 13.2. Ejemplos de restricciones propuestas

Unicidad del documento del productor:

```sql
UNIQUE (documento)
```

Unicidad del código del tanque:

```sql
UNIQUE (codigo_tanque)
```

Unicidad del inventario por lote y ubicación:

```sql
UNIQUE (id_lote, ubicacion)
```

Una factura por pedido:

```sql
UNIQUE (id_pedido)
```

Una línea de facturación por detalle de pedido:

```sql
UNIQUE (id_detalle)
```

Las restricciones anteriores deberán incorporarse en las relaciones correspondientes y complementarse con NOT NULL cuando representen claves candidatas.

Estos fragmentos son ejemplos de diseño y no corresponden a instrucciones ejecutadas sobre una base de datos implementada.

### 13.3. Relación con la calidad de los datos

La correcta identificación de las dependencias funcionales contribuye a fortalecer las siguientes dimensiones de calidad:

| Dimensión | Contribución |
|---|---|
| Unicidad | Reduce la posibilidad de registros duplicados. |
| Consistencia | Evita almacenar información contradictoria. |
| Completitud | Facilita la identificación de atributos obligatorios. |
| Validez | Permite establecer dominios y reglas de aceptación. |
| Trazabilidad | Facilita la asociación entre registros de diferentes procesos. |
| Exactitud | Facilita la identificación de inconsistencias que deberán contrastarse con fuentes autorizadas. |
| Oportunidad | Proporciona una estructura organizada para registrar y consultar información actualizada. |

Las dependencias funcionales no garantizan por sí solas la exactitud ni la oportunidad de los datos.

Estas dimensiones deberán evaluarse mediante los criterios e indicadores establecidos en el documento de integridad y calidad.

## 14. Resultados del análisis

| Elemento | Resultado |
|---|---|
| Relaciones analizadas | 23 |
| Claves primarias identificadas | 23 |
| Claves primarias simples | 20 |
| Claves primarias compuestas | 3 |
| Restricciones de clave foránea | 26 |
| Claves candidatas alternativas propuestas | 7 |
| Claves candidatas alternativas simples | 6 |
| Claves candidatas alternativas compuestas | 1 |
| Total de claves candidatas propuestas | 30 |
| Relaciones con claves candidatas compuestas | 4 |
| Relaciones con únicamente claves candidatas simples | 19 |
| Dependencias parciales identificadas bajo las reglas actuales | Ninguna |
| Dependencias transitivas potenciales | Identificadas y analizadas |
| Dependencia adicional en detalle_factura | Solución de diseño propuesta |
| Primera forma normal | Evaluada |
| Segunda forma normal | Evaluada |
| Tercera forma normal | Evaluada bajo las condiciones documentadas |
| Relaciones con condiciones específicas pendientes para 3FN | 3 |
| Validación definitiva de dependencias funcionales | Pendiente |
| Implementación física | Pendiente |
| Ejecución de pruebas SQL | Pendiente |

### 14.1. Matriz de evaluación de tercera forma normal

| Código | Relación | Resultado bajo las dependencias propuestas |
|---|---|---|
| DF-01 | productor | Compatible |
| DF-02 | finca | Compatible |
| DF-03 | finca_productor | Compatible |
| DF-04 | centro_acopio | Compatible |
| DF-05 | tanque | Compatible |
| DF-06 | ruta | Compatible |
| DF-07 | recepcion_leche | Compatible |
| DF-08 | almacenamiento | Compatible |
| DF-09 | tipo_prueba | Compatible |
| DF-10 | prueba_calidad | Condicionado |
| DF-11 | producto | Compatible |
| DF-12 | lote_produccion | Condicionado |
| DF-13 | detalle_lote | Compatible |
| DF-14 | insumo | Compatible |
| DF-15 | consumo_insumo | Compatible |
| DF-16 | inventario | Compatible |
| DF-17 | cliente | Compatible |
| DF-18 | pedido | Compatible |
| DF-19 | detalle_pedido | Compatible |
| DF-20 | entrega | Compatible |
| DF-21 | detalle_entrega | Compatible |
| DF-22 | factura | Compatible bajo las restricciones propuestas |
| DF-23 | detalle_factura | Condicionado a la restricción propuesta |

### 14.2. Consolidación de resultados

| Clasificación | Cantidad |
|---|---:|
| Relaciones evaluadas | 23 |
| Relaciones compatibles con tercera forma normal bajo las dependencias propuestas | 20 |
| Relaciones con condiciones específicas pendientes de validación | 3 |
| Total | 23 |

La clasificación compatible corresponde a las dependencias funcionales actualmente documentadas y no constituye una certificación definitiva de todas las reglas semánticas del negocio.

### 14.3. Representación del proceso de análisis

```mermaid
flowchart TD
    A[Modelo entidad relacion corregido] --> B[Esquema relacional]
    B --> C[Identificacion de atributos]
    C --> D[Identificacion de claves primarias]
    D --> E[Identificacion de claves candidatas]
    E --> F[Analisis de dependencias funcionales]
    F --> G[Analisis de cierre de atributos]
    G --> H[Analisis de dependencias parciales]
    H --> I[Analisis de dependencias transitivas]
    I --> J{Existen dependencias problematicas}
    J -->|Si| K[Proponer ajustes al esquema]
    K --> L[Revisar reglas del negocio]
    L --> F
    J -->|No| M[Evaluacion de formas normales]
    M --> N[Criterios de integridad y calidad]
    N --> O[Validacion definitiva pendiente]
```

### 14.4. Representación de la decisión de facturación

```mermaid
flowchart TD
    A[Detalle de factura inicial] --> B[Analizar dependencia de id_detalle]
    B --> C[id_detalle determina id_factura]
    C --> D{id_detalle es superclave}
    D -->|No| E[Posible incumplimiento de 3FN]
    E --> F[Proponer UNIQUE sobre id_detalle]
    F --> G[Conservar NOT NULL]
    G --> H[id_detalle como clave candidata]
    H --> I[Evaluar tercera forma normal]
    D -->|Si| I
    I --> J[Validar reglas de facturacion]
```

### 14.5. Control de cambios

| Código | Cambio realizado | Justificación |
|---|---|---|
| CDF-01 | Actualización de la versión del documento. | Mantener la coherencia con el esquema relacional actualizado. |
| CDF-02 | Incorporación de id_detalle como clave candidata alternativa. | Resolver la dependencia funcional identificada en detalle_factura. |
| CDF-03 | Actualización de las dependencias funcionales de detalle_factura. | Representar la nueva restricción de unicidad propuesta. |
| CDF-04 | Actualización de las claves candidatas alternativas de seis a siete. | Incorporar la nueva clave candidata propuesta. |
| CDF-05 | Actualización del total de claves candidatas de 29 a 30. | Consolidar los resultados del análisis. |
| CDF-06 | Incorporación del cierre de id_detalle. | Demostrar su condición de clave candidata bajo la restricción propuesta. |
| CDF-07 | Ampliación del análisis de dependencias transitivas. | Documentar la solución propuesta para facturación. |
| CDF-08 | Incorporación de resultados de tercera forma normal. | Mantener la coherencia con el documento de normalización. |
| CDF-09 | Actualización de las referencias documentales. | Integrar los documentos desarrollados durante TID-A2. |
| CDF-10 | Incorporación de condiciones pendientes de validación. | Diferenciar las decisiones propuestas de las reglas definitivas. |

### 14.6. Control de versiones

| Versión | Fecha | Descripción |
|---|---|---|
| 1.0 | 7 de diciembre de 2026 | Análisis inicial de las dependencias funcionales de las 23 relaciones. |
| 1.1 | 7 de diciembre de 2026 | Actualización conforme al proceso de normalización, incorporación de una nueva clave candidata propuesta, análisis de cierres y consolidación de resultados. |

## 15. Conclusiones

El análisis de dependencias funcionales permitió identificar los atributos determinantes y dependientes de las 23 relaciones que conforman el esquema relacional de Lácteos del Valle S.A.S.

La identificación de claves primarias y candidatas alternativas establece los fundamentos para evaluar la unicidad y la correcta organización de los datos.

Se identificaron 23 claves primarias y siete claves candidatas alternativas propuestas, obteniendo un total de 30 claves candidatas bajo las condiciones documentadas.

El análisis de las relaciones con claves candidatas compuestas permitió identificar dependencias funcionales completas, sin evidenciar dependencias parciales bajo las reglas propuestas.

La separación de entidades descriptivas contribuye a reducir posibles dependencias transitivas y redundancias.

Durante el análisis de tercera forma normal se identificó una dependencia funcional adicional en detalle_factura, relacionada con la determinación de id_factura a partir de id_detalle.

Como solución se propone establecer una restricción de unicidad sobre id_detalle, conservando su obligatoriedad y convirtiéndolo en una clave candidata alternativa.

Esta modificación permite conservar las 23 relaciones y las 26 restricciones de clave foránea del esquema relacional.

El análisis permitió establecer una propuesta de diseño compatible con tercera forma normal bajo las dependencias funcionales y reglas del negocio documentadas.

No obstante, se mantienen condiciones específicas pendientes de validación en los procesos de aprobación de pruebas de calidad, determinación del vencimiento de los lotes y facturación.

Como grupo, consideramos que los resultados obtenidos fortalecen la organización, consistencia, integridad y trazabilidad de los datos de Lácteos del Valle S.A.S.

El trabajo desarrollado constituye una base técnica para la futura implementación de una solución integrada de gestión de datos.

La validación definitiva deberá realizarse mediante la confirmación de las reglas del negocio, la implementación de las restricciones correspondientes y la ejecución de pruebas de integridad y calidad.

## 16. Referencias

Grupo 5. (2026). *Documento de requerimientos – TID-A1, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Reglas de negocio – TID-A1 y TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Modelo entidad-relación corregido – TID-A1 y TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Esquema relacional – TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Análisis de anomalías y normalización – TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Criterios de integridad y calidad de los datos – TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Justificación técnica del esquema relacional normalizado – TID-A2*. Proyecto integrador Lácteos del Valle S.A.S.

---

[Volver al inicio](../README.md) |
[Requerimientos](../documentacion/requerimientos.md) |
[Reglas de negocio](../documentacion/reglas-de-negocio.md) |
[Modelo entidad-relación](modelo-entidad-relacion.md) |
[Esquema relacional](esquema-relacional.md) |
[Normalización](normalizacion.md) |
[Integridad y calidad](../documentacion/integridad-calidad.md) |
[Justificación técnica](../documentacion/justificacion-tecnica.md) |
[Bitácora](../bitacora.md)
