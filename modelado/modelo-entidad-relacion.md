
# Modelo entidad-relación corregido – TID-A1 y TID-A2

## Lácteos del Valle S.A.S.

**Institución:** Institución Universitaria Antonio José Camacho  
**Programa:** Especialización en Gestión de Bases de Datos  
**Asignatura:** Modelado y Construcción de Bases de Datos Relacionales  
**Grupo:** 5  
**Periodo académico:** 2026-2027  
**Versión:** 1.2  
**Fecha de actualización:** 7 de diciembre de 2026  
**Estado:** Actualizado conforme a la retroalimentación docente y al análisis de normalización hasta tercera forma normal, pendiente de validación definitiva.  
**Herramienta de modelado:** Mermaid.

### Integrantes

- Estefanía Garcés Mejía.
- María Catalina Dinas Mina.
- Handryk Ferney Riascos Mosquera.

**Docente:** Paola Andrea Bedoya Toro.

---

## 1. Introducción

El modelo entidad-relación representa la estructura de información necesaria para gestionar los procesos empresariales de Lácteos del Valle S.A.S.

Su construcción se fundamenta en el levantamiento de requerimientos, la identificación de entidades y atributos, las reglas del negocio y las cardinalidades documentadas.

La presente versión incorpora las correcciones realizadas a partir de la retroalimentación de la docente durante la socialización del grupo 5, en el intervalo comprendido entre los minutos 00:41:26 y 01:03:58 de la sesión de clase.

Asimismo, incorpora los resultados obtenidos durante el desarrollo de la actividad TID-A2, correspondiente a la transformación del modelo entidad-relación al esquema relacional, el análisis de dependencias funcionales, la identificación de anomalías, la normalización hasta tercera forma normal y la definición de criterios de integridad y calidad de los datos.

Las modificaciones buscan garantizar la coherencia entre los diferentes documentos del proyecto, fortalecer la trazabilidad de la materia prima y establecer una estructura organizada para la futura implementación de la base de datos.

El modelo conserva las 23 entidades y las 26 relaciones directas previamente identificadas.

Las restricciones y cardinalidades derivadas de decisiones de diseño pendientes de aprobación se presentan como propuestas sujetas a validación.

## 2. Objetivos

### 2.1. Objetivo general

Representar gráficamente las entidades, atributos, identificadores, relaciones y cardinalidades que intervienen en los procesos de origen de la materia prima, acopio, recepción, almacenamiento, calidad, producción, inventarios, distribución, comercialización y facturación de Lácteos del Valle S.A.S., garantizando su correspondencia con el esquema relacional normalizado.

### 2.2. Objetivos específicos

- Identificar las entidades y atributos necesarios para representar los procesos empresariales.
- Establecer las relaciones y cardinalidades entre las entidades.
- Aplicar una nomenclatura uniforme mediante la convención snake_case.
- Identificar las claves primarias, claves foráneas y restricciones de unicidad.
- Representar las relaciones asociativas necesarias para resolver las relaciones de muchos a muchos.
- Incorporar las modificaciones derivadas del análisis de dependencias funcionales.
- Mantener la coherencia con las reglas del negocio actualizadas.
- Fortalecer la trazabilidad de la materia prima y los productos terminados.
- Documentar las restricciones complementarias de integridad y calidad.
- Identificar las decisiones pendientes de validación antes de la implementación física.

## 3. Modelo entidad-relación corregido y actualizado

```mermaid
erDiagram

    productor {
        int id_productor PK
        string documento UK
        string nombre
        string telefono
        string correo
        string estado
    }

    finca {
        int id_finca PK
        string nombre
        string municipio
        string direccion
        decimal capacidad_produccion
    }

    finca_productor {
        int id_finca PK, FK
        int id_productor PK, FK
        boolean es_administrador
    }

    centro_acopio {
        int id_centro PK
        string nombre
        string municipio
        string direccion
        decimal capacidad_almacenamiento
    }

    tanque {
        int id_tanque PK
        int id_centro FK
        string codigo_tanque UK
        decimal capacidad_litros
        string estado
    }

    recepcion_leche {
        int id_recepcion PK
        int id_finca FK
        int id_productor FK
        int id_centro FK
        int id_ruta FK
        string numero_acta
        datetime fecha_hora_recepcion
        decimal cantidad_litros
        decimal temperatura_recepcion
        string estado
        string motivo_rechazo
    }

    almacenamiento {
        int id_almacenamiento PK
        int id_recepcion FK
        int id_tanque FK
        decimal cantidad_litros
        datetime fecha_hora_ingreso
        datetime fecha_hora_salida
    }

    tipo_prueba {
        int id_tipo_prueba PK
        string nombre
        string categoria
        string unidad_medida
    }

    prueba_calidad {
        int id_prueba PK
        int id_recepcion FK
        int id_tipo_prueba FK
        datetime fecha_hora
        string resultado
        string estado_aprobacion
        string observaciones
    }

    producto {
        int id_producto PK
        string nombre
        string descripcion
        string categoria
        string unidad_medida
        decimal precio_referencia
    }

    lote_produccion {
        int id_lote PK
        int id_producto FK
        string codigo_lote UK
        date fecha_produccion
        date fecha_vencimiento
        decimal cantidad_producida
        string estado
    }

    detalle_lote {
        int id_lote PK, FK
        int id_almacenamiento PK, FK
        decimal cantidad_litros_utilizados
    }

    insumo {
        int id_insumo PK
        string nombre
        string descripcion
        string unidad_medida
    }

    consumo_insumo {
        int id_consumo PK
        int id_lote FK
        int id_insumo FK
        decimal cantidad_utilizada
    }

    inventario {
        int id_inventario PK
        int id_lote FK
        string ubicacion
        decimal cantidad_disponible
        datetime fecha_actualizacion
    }

    cliente {
        int id_cliente PK
        string identificacion
        string nombre
        string tipo_cliente
        string direccion
        string telefono
        string correo
    }

    pedido {
        int id_pedido PK
        int id_cliente FK
        date fecha_pedido
        string estado
    }

    detalle_pedido {
        int id_detalle PK
        int id_pedido FK
        int id_lote FK
        decimal cantidad
        decimal precio_unitario
    }

    ruta {
        int id_ruta PK
        string origen
        string destino
        string tipo_ruta
        string descripcion
    }

    entrega {
        int id_entrega PK
        int id_pedido FK
        int id_ruta FK
        datetime fecha_entrega
        string estado
    }

    detalle_entrega {
        int id_entrega PK, FK
        int id_detalle PK, FK
        decimal cantidad_entregada
    }

    factura {
        int id_factura PK
        int id_pedido FK, UK
        string numero_factura UK
        date fecha_emision
        string estado
    }

    detalle_factura {
        int id_detalle_factura PK
        int id_factura FK
        int id_detalle FK, UK
        decimal cantidad_facturada
        decimal precio_unitario
        decimal tasa_impuesto
    }

    productor ||--o{ finca_productor : participa
    finca ||--|{ finca_productor : tiene
    finca_productor ||..o{ recepcion_leche : origina

    centro_acopio ||..o{ tanque : tiene
    centro_acopio ||..o{ recepcion_leche : recibe

    recepcion_leche ||..o{ almacenamiento : genera
    tanque ||..o{ almacenamiento : contiene

    recepcion_leche ||..o{ prueba_calidad : registra
    tipo_prueba ||..o{ prueba_calidad : clasifica

    producto ||..o{ lote_produccion : tiene
    lote_produccion ||--|{ detalle_lote : contiene
    almacenamiento ||--o{ detalle_lote : suministra

    lote_produccion ||..o{ consumo_insumo : registra
    insumo ||..o{ consumo_insumo : integra

    lote_produccion ||..o{ inventario : tiene

    cliente ||..o{ pedido : realiza
    pedido ||..|{ detalle_pedido : contiene
    lote_produccion ||..o{ detalle_pedido : abastece

    ruta o|..o{ recepcion_leche : transporta
    ruta o|..o{ entrega : transporta

    pedido ||..o{ entrega : genera
    entrega ||--|{ detalle_entrega : contiene
    detalle_pedido ||--o{ detalle_entrega : origina

    pedido ||..o| factura : genera
    factura ||..|{ detalle_factura : contiene
    detalle_pedido ||..o| detalle_factura : origina
```

*Figura 1. Modelo entidad-relación corregido y actualizado de Lácteos del Valle S.A.S. Elaboración propia mediante Mermaid.*

### 3.1. Consideraciones del diagrama

El modelo representa las 23 entidades y las 26 relaciones directas identificadas durante el levantamiento de requerimientos y el análisis del negocio.

Las claves primarias y foráneas se representan mediante las convenciones PK y FK.

Las restricciones de unicidad individuales se identifican mediante UK.

Las restricciones compuestas se documentan adicionalmente, debido a que su representación mediante atributos individuales podría generar interpretaciones incorrectas.

Las principales restricciones compuestas son:

- Clave primaria de finca_productor: id_finca, id_productor.
- Clave primaria de detalle_lote: id_lote, id_almacenamiento.
- Clave primaria de detalle_entrega: id_entrega, id_detalle.
- Clave foránea compuesta de recepcion_leche hacia finca_productor: id_finca, id_productor.
- Restricción de unicidad de inventario: id_lote, ubicacion.

La restricción UK sobre detalle_factura.id_detalle corresponde a una propuesta derivada del análisis de normalización hasta tercera forma normal.

La restricción UK sobre factura.id_pedido también corresponde a una propuesta pendiente de validación de las reglas comerciales.

## 4. Convenciones del modelo

### 4.1. Nomenclatura

Se adopta la convención snake_case para los nombres de las entidades y los atributos.

Esta convención establece:

- Utilizar letras minúsculas.
- Separar las palabras mediante guiones bajos.
- No utilizar espacios ni tildes.
- Mantener nombres descriptivos y consistentes.
- Utilizar el prefijo id_ para los identificadores.
- Evitar abreviaturas que dificulten la interpretación de los atributos.
- Mantener la correspondencia de los nombres entre los documentos del proyecto.

### 4.2. Identificadores y relaciones

| Convención | Significado |
|---|---|
| PK | Clave primaria. |
| FK | Clave foránea. |
| UK | Restricción de unicidad en Mermaid. |
| UQ | Restricción de unicidad utilizada en la documentación del esquema relacional. |
| PK, FK | Atributo que forma parte de una clave primaria y referencia otra entidad. |
| FK, UK | Clave foránea con restricción de unicidad. |
| NN | Atributo obligatorio que no admite valores nulos. |
| NULL | Atributo opcional. |
| Exactamente uno | Participación obligatoria de una entidad. |
| Cero o uno | Participación opcional de una entidad. |
| Cero o muchos | Participación opcional de múltiples registros. |
| Uno o muchos | Participación obligatoria de uno o varios registros. |
| Línea continua | Relación identificadora. |
| Línea discontinua | Relación no identificadora. |

Las relaciones identificadoras se utilizan cuando la clave primaria de una entidad dependiente incorpora la clave primaria de la entidad relacionada.

Las relaciones no identificadoras se utilizan cuando la clave foránea no forma parte de la clave primaria de la entidad dependiente.

### 4.3. Tipos de datos representativos

| Tipo en Mermaid | Tipo relacional propuesto | Descripción |
|---|---|---|
| int | INTEGER | Identificadores y valores enteros. |
| string | VARCHAR o TEXT | Nombres, códigos, descripciones y textos. |
| decimal | NUMERIC | Cantidades, temperaturas, capacidades y valores monetarios. |
| date | DATE | Fechas. |
| datetime | TIMESTAMP | Fecha y hora de un evento. |
| boolean | BOOLEAN | Valores verdadero o falso. |

Los tipos de datos representados en Mermaid corresponden a una representación simplificada del esquema relacional.

Las longitudes, precisiones, restricciones de dominio y condiciones de obligatoriedad se encuentran documentadas en esquema-relacional.md.

### 4.4. Convenciones de cardinalidad

| Cardinalidad | Descripción |
|---|---|
| 0..1 | Cero o una ocurrencia. |
| 1..1 | Exactamente una ocurrencia. |
| 0..N | Cero o muchas ocurrencias. |
| 1..N | Una o muchas ocurrencias. |
| 1:N | Relación de uno a muchos. |
| N:M | Relación de muchos a muchos. |
| 1:0..1 | Relación de uno a uno con participación opcional. |

## 5. Componentes del modelo

| Componente | Entidades | Cantidad |
|---|---|---:|
| Origen de la materia prima | productor, finca, finca_productor | 3 |
| Acopio, recepción y almacenamiento | centro_acopio, tanque, recepcion_leche, almacenamiento | 4 |
| Control de calidad | tipo_prueba, prueba_calidad | 2 |
| Producción | producto, lote_produccion, detalle_lote, insumo, consumo_insumo | 5 |
| Inventarios | inventario | 1 |
| Comercialización | cliente, pedido, detalle_pedido | 3 |
| Distribución | ruta, entrega, detalle_entrega | 3 |
| Facturación | factura, detalle_factura | 2 |
| Total | | 23 |

### 5.1. Clasificación de las entidades

Las entidades se clasifican de acuerdo con su función dentro del modelo.

| Clasificación | Entidades |
|---|---|
| Entidades maestras y catálogos | productor, finca, centro_acopio, tanque, tipo_prueba, producto, insumo, cliente, ruta |
| Entidades operativas y transaccionales | recepcion_leche, prueba_calidad, lote_produccion, inventario, pedido, entrega, factura |
| Entidades asociativas | finca_productor, almacenamiento, detalle_lote, consumo_insumo, detalle_pedido, detalle_entrega |
| Entidad de detalle comercial | detalle_factura |

Esta clasificación corresponde a una organización funcional del modelo y no modifica las restricciones relacionales.

## 6. Relaciones y cardinalidades

| Entidad A | Verbo | Entidad B | Cantidad de A por B | Cantidad de B por A |
|---|---|---|---|---|
| productor | participa | finca_productor | 1..1 | 0..N |
| finca | tiene | finca_productor | 1..1 | 1..N |
| finca_productor | origina | recepcion_leche | 1..1 | 0..N |
| centro_acopio | tiene | tanque | 1..1 | 0..N |
| centro_acopio | recibe | recepcion_leche | 1..1 | 0..N |
| recepcion_leche | genera | almacenamiento | 1..1 | 0..N |
| tanque | contiene | almacenamiento | 1..1 | 0..N |
| recepcion_leche | registra | prueba_calidad | 1..1 | 0..N |
| tipo_prueba | clasifica | prueba_calidad | 1..1 | 0..N |
| producto | tiene | lote_produccion | 1..1 | 0..N |
| lote_produccion | contiene | detalle_lote | 1..1 | 1..N |
| almacenamiento | suministra | detalle_lote | 1..1 | 0..N |
| lote_produccion | registra | consumo_insumo | 1..1 | 0..N |
| insumo | integra | consumo_insumo | 1..1 | 0..N |
| lote_produccion | tiene | inventario | 1..1 | 0..N |
| cliente | realiza | pedido | 1..1 | 0..N |
| pedido | contiene | detalle_pedido | 1..1 | 1..N |
| lote_produccion | abastece | detalle_pedido | 1..1 | 0..N |
| ruta | transporta | recepcion_leche | 0..1 | 0..N |
| ruta | transporta | entrega | 0..1 | 0..N |
| pedido | genera | entrega | 1..1 | 0..N |
| entrega | contiene | detalle_entrega | 1..1 | 1..N |
| detalle_pedido | origina | detalle_entrega | 1..1 | 0..N |
| pedido | genera | factura | 1..1 | 0..1 |
| factura | contiene | detalle_factura | 1..1 | 1..N |
| detalle_pedido | origina | detalle_factura | 1..1 | 0..1 |

Las cardinalidades se establecen de acuerdo con las reglas del negocio documentadas en la versión 1.2 de reglas-de-negocio.md.

Las participaciones obligatorias de los lotes, pedidos, entregas y facturas corresponden a registros definitivos o confirmados.

Durante su elaboración podrán existir temporalmente sin detalles, siempre que no se autorice su finalización hasta cumplir las condiciones establecidas.

### 6.1. Consolidación de las relaciones

| Tipo de relación directa | Cantidad |
|---|---:|
| Relaciones de uno a muchos | 24 |
| Relaciones de uno a uno con participación opcional | 2 |
| Total | 26 |

### 6.2. Relaciones identificadoras

| Entidad principal | Entidad dependiente |
|---|---|
| productor | finca_productor |
| finca | finca_productor |
| lote_produccion | detalle_lote |
| almacenamiento | detalle_lote |
| entrega | detalle_entrega |
| detalle_pedido | detalle_entrega |

Estas relaciones se representan mediante líneas continuas en el diagrama.

Se identifican seis relaciones identificadoras y veinte relaciones no identificadoras.

### 6.3. Actualización de las relaciones de facturación

| Relación | Versión 1.1 | Versión 1.2 |
|---|---|---|
| pedido y factura | 1:0..1 | 1:0..1 |
| factura y detalle_factura | 1:N | 1:N |
| detalle_pedido y detalle_factura | 1:N | 1:0..1 |

La modificación de la última relación se fundamenta en la regla RN-107, incorporada durante el análisis de normalización.

Esta regla establece como propuesta que cada detalle de pedido pueda aparecer como máximo en una línea de facturación.

La cardinalidad definitiva dependerá de la validación de las reglas comerciales.

## 7. Entidades asociativas

Las entidades asociativas permiten representar relaciones de muchos a muchos y almacenar los atributos propios de dichas relaciones.

| Entidad asociativa | Entidades relacionadas | Información registrada |
|---|---|---|
| finca_productor | finca y productor | Asociación y función administrativa. |
| almacenamiento | recepcion_leche y tanque | Cantidades e intervalos de almacenamiento. |
| detalle_lote | lote_produccion y almacenamiento | Cantidad de leche utilizada. |
| consumo_insumo | lote_produccion e insumo | Cantidad de insumos utilizados. |
| detalle_pedido | pedido y lote_produccion | Cantidad y precio de los productos solicitados. |
| detalle_entrega | entrega y detalle_pedido | Cantidad efectivamente entregada. |

Se identifican seis asociaciones de muchos a muchos resueltas mediante entidades asociativas.

La utilización de estas entidades facilita la transformación del modelo entidad-relación al esquema relacional y evita almacenar múltiples valores dentro de un mismo atributo.

### 7.1. Tratamiento de detalle_factura

La entidad detalle_factura se conserva dentro del modelo, debido a que permite registrar las cantidades, precios e impuestos correspondientes a cada línea facturada.

Sin embargo, bajo la restricción de unicidad propuesta sobre id_detalle, deja de representar una asociación de muchos a muchos entre factura y detalle_pedido.

Una factura puede contener varios detalles de factura, mientras que cada detalle de pedido podrá aparecer como máximo en una línea de facturación.

La entidad conserva los siguientes atributos:

- id_detalle_factura.
- id_factura.
- id_detalle.
- cantidad_facturada.
- precio_unitario.
- tasa_impuesto.

El atributo id_detalle_factura continúa siendo la clave primaria.

El atributo id_detalle constituye una clave candidata alternativa bajo la restricción de unicidad propuesta.

## 8. Justificación del diseño

### 8.1. Productores y fincas

En el modelo anterior se establecía una relación directa entre productor y finca, en la cual el productor desempeñaba la función de administrador.

La retroalimentación docente permitió identificar que no todos los productores asociados a una finca necesariamente desempeñan funciones administrativas.

Por esta razón, se incorpora finca_productor, que permite representar la asociación entre productores y fincas.

El atributo es_administrador identifica al productor responsable de administrar la finca.

Como propuesta de diseño, se establece un único administrador por finca, seleccionado entre sus productores asociados.

Esta decisión deberá validarse con el grupo.

La combinación de id_finca e id_productor constituye una clave primaria compuesta que evita registrar varias veces una misma asociación.

### 8.2. Origen de la materia prima

La entidad recepcion_leche incorpora los identificadores de la finca y del productor de origen.

Los atributos id_finca e id_productor constituyen conjuntamente una clave foránea compuesta que referencia la clave primaria de finca_productor.

Esta restricción permite garantizar que el productor registrado en la recepción se encuentre asociado a la finca correspondiente.

La leche se identifica como materia prima proveniente de las fincas, mientras que los productos terminados se relacionan con los lotes de producción.

La identificación del origen constituye un elemento fundamental para garantizar la trazabilidad de la cadena láctea.

### 8.3. Recepción y almacenamiento

En el modelo anterior, cada recepción se encontraba relacionada directamente con un único tanque.

De acuerdo con la retroalimentación docente, una recepción puede distribuirse entre varios tanques dependiendo de su capacidad disponible.

Por esta razón, se elimina id_tanque de recepcion_leche y se incorpora la entidad almacenamiento.

Esta entidad permite registrar:

- Identificador de la recepción.
- Identificador del tanque.
- Cantidad de leche almacenada.
- Fecha y hora de ingreso.
- Fecha y hora de salida.

La separación permite conservar la trazabilidad de la materia prima y facilita el control de las capacidades de almacenamiento.

Adicionalmente, evita repetir los datos generales de una recepción por cada tanque utilizado.

La cantidad almacenada inicialmente no podrá superar la cantidad recibida.

El tanque utilizado deberá pertenecer al centro de acopio asociado a la recepción.

Estas condiciones requieren controles adicionales durante la implementación.

### 8.4. Pruebas de calidad

Se incorpora la entidad tipo_prueba para clasificar las evaluaciones realizadas a la materia prima.

Las pruebas podrán clasificarse en:

- Fisicoquímicas: pH, acidez, densidad y contenido de grasa.
- Microbiológicas: recuento bacteriano y otras evaluaciones de microorganismos.

La entidad prueba_calidad registra el resultado individual de cada evaluación.

La unidad de medida y la categoría se almacenan en tipo_prueba, evitando su repetición en cada resultado.

Los límites de aceptación y los procedimientos de evaluación deberán validarse posteriormente.

Durante el análisis de normalización se identificó una posible dependencia funcional entre el tipo de prueba, el resultado y el estado de aprobación.

```text
(id_tipo_prueba, resultado) → estado_aprobacion
```

Esta dependencia deberá confirmarse antes de determinar si se requieren modificaciones adicionales.

Actualmente, el estado de aprobación se conserva como información histórica de la evaluación realizada.

### 8.5. Aprobación y rechazo de leche

La entidad recepcion_leche incorpora el atributo motivo_rechazo, complementando el atributo estado.

Los estados propuestos son:

- pendiente
- aceptada
- rechazada

Cuando una recepción sea rechazada, el motivo deberá registrarse obligatoriamente.

La leche rechazada o pendiente de aprobación no podrá utilizarse en producción.

El procedimiento de disposición de la leche rechazada deberá definirse posteriormente.

### 8.6. Producción y trazabilidad de lotes

La entidad detalle_lote se modifica para relacionar los lotes de producción con los registros de almacenamiento.

De esta manera, es posible identificar las cantidades de leche utilizadas y los tanques en los cuales se almacenó la materia prima.

Una recepción puede utilizarse para generar varios lotes de producción.

Adicionalmente, se propone permitir que un lote utilice leche de varios registros de almacenamiento, conservando la procedencia de cada cantidad utilizada.

Esta última decisión deberá validarse con el grupo.

La combinación de id_lote e id_almacenamiento constituye una clave primaria compuesta.

El atributo cantidad_litros_utilizados depende de la combinación completa de ambos identificadores.

Durante el análisis de dependencias funcionales también se identificó la necesidad de validar si la fecha de vencimiento depende exclusivamente del producto y de la fecha de producción.

```text
(id_producto, fecha_produccion) → fecha_vencimiento
```

Actualmente, la fecha de vencimiento se conserva como característica histórica de cada lote.

### 8.7. Gestión de inventarios

Se conserva la entidad inventario, que permite registrar las existencias disponibles de los productos por lote y ubicación.

La combinación de id_lote y ubicacion deberá ser única.

La restricción propuesta es:

```sql
UNIQUE (id_lote, ubicacion)
```

Ambos atributos deberán ser obligatorios.

Esta combinación constituye una clave candidata alternativa de inventario.

Las cantidades disponibles no podrán ser negativas.

Los productos vencidos no podrán ser despachados.

Las operaciones que modifican las existencias deberán ejecutarse mediante mecanismos transaccionales que garanticen la consistencia de la información.

### 8.8. Comercialización y distribución

Se conservan las entidades cliente, pedido, detalle_pedido, entrega y detalle_entrega.

Cada detalle de pedido identifica el lote solicitado, la cantidad y el precio unitario.

Cada detalle de entrega referencia una línea del pedido, permitiendo registrar las cantidades efectivamente entregadas.

Esta estructura facilita el seguimiento de los productos comercializados y la identificación de los clientes que recibieron un lote determinado.

La combinación de id_entrega e id_detalle constituye la clave primaria compuesta de detalle_entrega.

La suma de las cantidades efectivamente entregadas no podrá superar la cantidad solicitada.

Los detalles de entrega deberán pertenecer al mismo pedido asociado a la entrega.

### 8.9. Clasificación de rutas

La entidad ruta conserva el atributo tipo_ruta, cuyos valores propuestos son:

- recoleccion
- distribucion

Las rutas de recolección se relacionan con las recepciones de leche.

Las rutas de distribución se relacionan con las entregas de productos terminados.

La asociación será obligatoria cuando el proceso requiera transporte mediante una ruta registrada.

La validación del tipo de ruta deberá realizarse mediante restricciones adicionales durante la implementación.

### 8.10. Facturación

Atendiendo la observación de la docente, se incorporan las entidades factura y detalle_factura.

La entidad factura registra:

- Identificador de la factura.
- Pedido relacionado.
- Número de factura.
- Fecha de emisión.
- Estado.

La entidad detalle_factura registra:

- Identificador del detalle de factura.
- Factura relacionada.
- Detalle del pedido.
- Cantidad facturada.
- Precio unitario.
- Tasa de impuesto.

Como propuesta inicial, cada pedido podrá generar como máximo una factura.

Los subtotales, impuestos y valores totales podrán calcularse a partir de los detalles registrados.

La restricción de una factura por pedido deberá validarse con el grupo.

Durante el análisis de normalización se identificó la siguiente dependencia funcional:

```text
id_detalle → id_factura
```

Esta dependencia se establece bajo las condiciones de que cada detalle pertenezca a un único pedido, cada pedido pueda generar como máximo una factura y cada detalle facturado corresponda al pedido asociado a la factura.

Para resolver la posible inconsistencia de tercera forma normal se propone incorporar:

```sql
UNIQUE (id_detalle)
```

El atributo id_detalle deberá conservar su condición de obligatoriedad.

La nueva cardinalidad propuesta es:

```text
detalle_pedido 1:0..1 detalle_factura
```

Esta modificación convierte id_detalle en una clave candidata alternativa de detalle_factura.

La decisión corresponde a la regla RN-107 del documento actualizado de reglas del negocio.

Su aprobación definitiva dependerá de la validación de los procesos comerciales y de facturación.

### 8.11. Correspondencia con la normalización

| Forma normal | Aplicación en el modelo |
|---|---|
| Primera forma normal | Los atributos representan valores individuales y se eliminan los grupos repetitivos. |
| Segunda forma normal | Los atributos no primos dependen completamente de las claves candidatas. |
| Tercera forma normal | Las dependencias funcionales no triviales cumplen el criterio de superclave o atributo primo, bajo las condiciones documentadas. |

La normalización se desarrolla detalladamente en dependencias-funcionales.md y normalizacion.md.

El modelo entidad-relación se actualiza para mantener la correspondencia con las decisiones derivadas de dichos análisis.

La conformidad definitiva con tercera forma normal depende de la validación de las reglas semánticas pendientes.

## 9. Trazabilidad de la cadena láctea

El siguiente esquema representa el recorrido conceptual de la información desde el origen de la materia prima hasta la comercialización y facturación de los productos terminados.

```mermaid
flowchart TD

    A[Productor] --> C[Asociacion finca productor]
    B[Finca] --> C

    C --> D[Recepcion de leche]
    E[Centro de acopio] --> D
    F[Ruta de recoleccion] --> D

    D --> G[Pruebas de calidad]
    G --> H{Resultado de calidad}

    H -->|Rechazada| I[Registrar motivo de rechazo]
    H -->|Pendiente| AA[Esperar evaluacion]
    AA --> G

    H -->|Aceptada| J[Materia prima autorizada]

    E --> K[Tanque]
    K --> AB[Registro de almacenamiento]
    D --> AB

    AB --> AC[Validar disponibilidad y aprobacion]
    J --> AC

    AC --> L[Detalle del lote]
    L --> M[Lote de produccion]

    N[Producto] --> M
    O[Insumos] --> P[Consumo de insumos]
    P --> M

    M --> Q[Inventario]
    M --> R[Detalle del pedido]

    S[Cliente] --> T[Pedido]
    T --> R

    T --> U[Entrega]
    V[Ruta de distribucion] --> U

    U --> W[Detalle de entrega]
    R --> W

    T --> X[Factura]
    X --> Y[Detalle de factura]
    R --> Y

    W --> Z[Cliente receptor]
```

*Figura 2. Recorrido conceptual de la trazabilidad de la cadena láctea. Elaboración propia.*

El esquema representa el flujo de información y las condiciones de autorización para producción.

No implica que toda operación de almacenamiento físico deba ocurrir necesariamente después de finalizar las pruebas de laboratorio.

La autorización de calidad constituye una condición indispensable para utilizar la materia prima en producción.

### 9.1. Trazabilidad hacia atrás

Permite identificar el origen de la materia prima utilizada en un producto terminado.

El recorrido de consulta comprende:

1. Cliente.
2. Pedido.
3. Detalle del pedido.
4. Lote de producción.
5. Detalle del lote.
6. Almacenamiento.
7. Recepción de leche.
8. Asociación finca_productor.
9. Productor y finca de origen.

Esta trazabilidad permite identificar la procedencia de la materia prima utilizada en los productos comercializados.

### 9.2. Trazabilidad hacia adelante

Permite identificar los productos y clientes relacionados con una recepción de leche determinada.

El recorrido comprende:

1. Recepción de leche.
2. Almacenamiento.
3. Detalle del lote.
4. Lote de producción.
5. Producto terminado.
6. Inventario.
7. Detalle del pedido.
8. Detalle de entrega.
9. Pedido y cliente.
10. Facturación relacionada.

Esta estructura facilita la identificación de productos afectados cuando se detectan problemas de calidad en una recepción de leche.

### 9.3. Trazabilidad comercial

La trazabilidad comercial permite identificar la relación entre los productos solicitados, entregados y facturados.

```mermaid
flowchart LR
    A[Cliente] --> B[Pedido]
    B --> C[Detalle del pedido]
    D[Lote de produccion] --> C
    B --> E[Entrega]
    E --> F[Detalle de entrega]
    C --> F
    B --> G[Factura]
    G --> H[Detalle de factura]
    C --> H
```

*Figura 3. Trazabilidad de las operaciones comerciales. Elaboración propia.*

Las relaciones permiten comparar las cantidades solicitadas, entregadas y facturadas.

La correspondencia entre los registros deberá garantizarse mediante las restricciones de integridad documentadas.

## 10. Integración futura con bases de datos no relacionales

El modelo conserva los identificadores de los tanques, recepciones, registros de almacenamiento y lotes de producción como elementos de referencia para la futura integración con los sistemas de monitoreo.

La información continua generada por sensores podrá almacenarse en una base de datos no relacional.

Entre las variables de monitoreo propuestas se encuentran:

- Temperatura de la leche.
- Temperatura ambiental.
- Humedad ambiental.
- Agitación.
- Eventos operativos.
- Alertas de funcionamiento.

La entidad almacenamiento incorpora las fechas y horas de ingreso y salida, permitiendo relacionar los registros de sensores con los periodos de permanencia de la materia prima en los tanques.

Los resultados oficiales de laboratorio se conservarán en el componente relacional.

La integración entre ambos componentes deberá garantizar la consistencia de los identificadores utilizados y evitar registros de monitoreo asociados a tanques inexistentes.

### 10.1. Arquitectura conceptual propuesta

```mermaid
flowchart TD
    A[Procesos empresariales] --> B[Base de datos relacional]
    C[Sensores y monitoreo] --> D[Base de datos no relacional]
    B --> E[Integracion mediante identificadores]
    D --> E
    E --> F[Consultas y reportes]
    F --> G[Toma de decisiones]
```

*Figura 4. Arquitectura conceptual de integración de datos. Elaboración propia.*

Se propone PostgreSQL como sistema gestor de la base de datos relacional y MongoDB como alternativa para el almacenamiento de información continua de monitoreo.

La selección definitiva de las tecnologías dependerá de los requerimientos técnicos y de infraestructura de las siguientes etapas del proyecto.

La implementación de esta arquitectura no forma parte de los resultados ejecutados en la presente actividad.

## 11. Restricciones complementarias

El diagrama entidad-relación representa las entidades, atributos y relaciones principales.

Sin embargo, algunas reglas requieren restricciones adicionales que no pueden expresarse completamente mediante Mermaid.

| Restricción | Validación requerida |
|---|---|
| Asociación de origen | La combinación id_finca e id_productor de recepcion_leche debe referenciar finca_productor. |
| Administración de fincas | Garantizar un único administrador por finca, según la propuesta adoptada. |
| Capacidad del tanque | La cantidad almacenada simultáneamente no puede superar su capacidad máxima. |
| Distribución de leche | Las cantidades distribuidas inicialmente no pueden superar la cantidad recibida. |
| Centro de acopio | El tanque debe pertenecer al centro asociado a la recepción. |
| Control de calidad | La leche rechazada o pendiente no puede utilizarse en producción. |
| Motivo de rechazo | Debe registrarse cuando el estado sea rechazada. |
| Consumo de materia prima | La cantidad utilizada no puede superar la cantidad disponible. |
| Integridad temporal | Las fechas de salida y vencimiento deben mantener una secuencia coherente. |
| Inventario | La combinación id_lote y ubicacion debe ser única. |
| Existencias | Las cantidades disponibles no pueden ser negativas. |
| Rutas | El tipo de ruta debe corresponder al proceso asociado. |
| Entregas | El detalle entregado debe pertenecer al pedido asociado a la entrega. |
| Cantidades entregadas | La suma de las entregas efectivas no puede superar la cantidad solicitada. |
| Facturación | El detalle facturado debe pertenecer al pedido asociado a la factura. |
| Cantidades facturadas | La cantidad facturada no puede superar la cantidad solicitada. |
| Impuestos | La tasa de impuesto se representará como una proporción entre cero y uno. |
| Factura por pedido | Cada pedido podrá generar como máximo una factura, según la propuesta. |
| Línea de facturación | Cada detalle de pedido podrá aparecer como máximo en una línea de facturación, según la propuesta. |
| Registros definitivos | Los lotes, pedidos, entregas y facturas definitivos deberán contar con sus detalles correspondientes. |
| Productos vencidos | No podrán despacharse productos vencidos. |
| Integridad transaccional | Las operaciones relacionadas deberán mantener la consistencia de la información. |

Estas restricciones se encuentran desarrolladas en el documento de integridad y calidad de los datos.

### 11.1. Claves primarias compuestas

| Entidad | Clave primaria compuesta |
|---|---|
| finca_productor | id_finca, id_productor |
| detalle_lote | id_lote, id_almacenamiento |
| detalle_entrega | id_entrega, id_detalle |

Las demás relaciones utilizan claves primarias simples.

### 11.2. Clave foránea compuesta

| Relación de origen | Atributos | Relación referenciada |
|---|---|---|
| recepcion_leche | id_finca, id_productor | finca_productor |

La restricción permite garantizar que la finca y el productor registrados en una recepción correspondan a una asociación existente.

Los dos atributos constituyen conjuntamente una única restricción de clave foránea.

### 11.3. Claves candidatas alternativas

| Código | Relación | Atributo o combinación | Regla relacionada |
|---|---|---|---|
| UQ-01 | productor | documento | RN-108 |
| UQ-02 | tanque | codigo_tanque | RN-13 |
| UQ-03 | lote_produccion | codigo_lote | RN-40 |
| UQ-04 | inventario | id_lote, ubicacion | RN-62 |
| UQ-05 | factura | numero_factura | RN-93 |
| UQ-06 | factura | id_pedido | RN-95 |
| UQ-07 | detalle_factura | id_detalle | RN-107 |

Las restricciones UQ-06 y UQ-07 corresponden a propuestas pendientes de validación de las reglas comerciales.

Todos los atributos que conforman las claves candidatas deberán ser obligatorios.

### 11.4. Consolidación de claves

| Elemento | Cantidad |
|---|---:|
| Entidades | 23 |
| Claves primarias simples | 20 |
| Claves primarias compuestas | 3 |
| Total de claves primarias | 23 |
| Claves foráneas simples | 25 |
| Claves foráneas compuestas | 1 |
| Total de restricciones de clave foránea | 26 |
| Claves candidatas alternativas propuestas | 7 |
| Total de claves candidatas propuestas | 30 |

### 11.5. Relación con la calidad de los datos

| Dimensión | Aplicación en el modelo |
|---|---|
| Exactitud | Representación adecuada de las cantidades, resultados y operaciones empresariales. |
| Completitud | Identificación de los atributos obligatorios de cada proceso. |
| Consistencia | Correspondencia entre entidades y registros relacionados. |
| Unicidad | Identificación de claves primarias y restricciones de unicidad. |
| Validez | Definición de dominios y tipos de datos apropiados. |
| Oportunidad | Registro de fechas y momentos relevantes de las operaciones. |
| Trazabilidad | Conservación de las relaciones entre materia prima, producción y comercialización. |

La aplicación efectiva de estas dimensiones deberá comprobarse mediante pruebas y mediciones durante la implementación.

## 12. Correcciones realizadas

### 12.1. Correcciones derivadas de la retroalimentación docente

| Observación identificada | Modelo anterior | Modelo corregido |
|---|---|---|
| Nomenclatura inconsistente | Entidades en mayúsculas y diferentes convenciones. | Convención snake_case. |
| Administración de fincas | Relación directa entre productor y finca. | Entidad finca_productor y atributo es_administrador. |
| Origen de la leche | Identificación de la finca. | Identificación de finca y productor asociado. |
| Almacenamiento | Una recepción relacionada con un tanque. | Entidad almacenamiento para distribuir recepciones. |
| Pruebas de calidad | Tipo y unidad repetidos en cada prueba. | Entidad tipo_prueba. |
| Rechazo de leche | Registro del estado. | Registro del estado y motivo de rechazo. |
| Producción | Detalle de lote relacionado directamente con recepción. | Detalle de lote relacionado con almacenamiento. |
| Rutas | Clasificación sin restricciones suficientemente documentadas. | Diferenciación entre recolección y distribución. |
| Facturación | No se encontraba representada. | Entidades factura y detalle_factura. |
| Cardinalidades | Relaciones preliminares. | Relaciones ajustadas según las reglas del negocio. |
| Trazabilidad | Seguimiento hasta la entrega. | Seguimiento ampliado hasta la facturación. |

### 12.2. Correcciones derivadas de TID-A2

| Código | Corrección | Justificación |
|---|---|---|
| CM-01 | Incorporación de UK en detalle_factura.id_detalle. | Representar la restricción de unicidad propuesta durante la normalización. |
| CM-02 | Actualización de la cardinalidad entre detalle_pedido y detalle_factura. | Representar una relación de uno a cero o uno. |
| CM-03 | Actualización de las entidades asociativas. | Diferenciar detalle_factura de las seis asociaciones de muchos a muchos. |
| CM-04 | Documentación de las claves primarias compuestas. | Mantener la correspondencia con el esquema relacional. |
| CM-05 | Documentación de la clave foránea compuesta. | Garantizar la asociación entre productor y finca. |
| CM-06 | Consolidación de siete claves candidatas alternativas. | Incorporar los resultados del análisis de dependencias funcionales. |
| CM-07 | Actualización de las restricciones complementarias. | Mantener la coherencia con los criterios de integridad. |
| CM-08 | Incorporación de las dimensiones de calidad. | Relacionar el modelo con los criterios de calidad de los datos. |
| CM-09 | Actualización de la trazabilidad comercial. | Representar la correspondencia entre pedidos, entregas y facturas. |
| CM-10 | Actualización de las decisiones pendientes. | Documentar las condiciones necesarias para validar tercera forma normal. |
| CM-11 | Actualización de las referencias y enlaces. | Facilitar la navegación entre los documentos del proyecto. |
| CM-12 | Actualización de la versión del modelo. | Registrar las modificaciones derivadas de TID-A2. |

### 12.3. Comparación entre versiones

| Elemento | Modelo inicial | Versión 1.1 | Versión 1.2 |
|---|---:|---:|---:|
| Entidades | 18 | 23 | 23 |
| Relaciones directas | 19 | 26 | 26 |
| Reglas del negocio asociadas | 18 | 106 | 118 |
| Relaciones directas de uno a muchos | No consolidado | 25 | 24 |
| Relaciones directas de uno a uno opcionales | No consolidado | 1 | 2 |
| Asociaciones de muchos a muchos | No consolidado | 7 | 6 |
| Claves primarias | No consolidado | 23 | 23 |
| Restricciones de clave foránea | No consolidado | 26 | 26 |
| Claves candidatas alternativas propuestas | No consolidado | 6 | 7 |
| Total de claves candidatas propuestas | No consolidado | 29 | 30 |

La actualización conserva la estructura general del modelo y modifica las restricciones necesarias para mantener la correspondencia con el esquema relacional normalizado.

### 12.4. Control de versiones

| Versión | Fecha | Descripción |
|---|---|---|
| 1.1 | 7 de diciembre de 2026 | Corrección del modelo entidad-relación conforme a la retroalimentación docente. |
| 1.2 | 7 de diciembre de 2026 | Actualización del modelo conforme al análisis de dependencias funcionales, normalización hasta tercera forma normal y criterios de integridad y calidad. |

## 13. Validación preliminar del modelo

| Elemento | Estado actual |
|---|---|
| Entidades identificadas | 23 entidades documentadas. |
| Relaciones representadas | 26 relaciones directas. |
| Nomenclatura | Estandarizada mediante snake_case. |
| Reglas del negocio | 118 reglas documentadas. |
| Claves primarias | 23 claves primarias identificadas. |
| Claves foráneas | 26 restricciones identificadas. |
| Claves candidatas alternativas | 7 propuestas. |
| Facturación | Representada y actualizada. |
| Asociación de productores y fincas | Representada mediante entidad asociativa. |
| Distribución entre tanques | Representada mediante almacenamiento. |
| Clasificación de pruebas | Representada mediante tipo_prueba. |
| Trazabilidad | Documentada desde el origen hasta la facturación. |
| Esquema relacional | Documentado. |
| Dependencias funcionales | Analizadas. |
| Anomalías de datos | Analizadas. |
| Normalización hasta tercera forma normal | Evaluada bajo las condiciones documentadas. |
| Criterios de integridad | Documentados. |
| Criterios de calidad | Documentados. |
| Justificación técnica | Documentada. |
| Validación definitiva de reglas operativas | Pendiente. |
| Implementación física | Pendiente. |
| Ejecución de pruebas | Pendiente. |
| Medición real de indicadores | Pendiente. |

La revisión permite identificar la correspondencia documental entre las entidades, los requerimientos, las reglas del negocio y el esquema relacional.

La normalización ha sido analizada hasta tercera forma normal bajo las dependencias funcionales y condiciones propuestas.

### 13.1. Condiciones de validación de tercera forma normal

| Relación | Condición pendiente |
|---|---|
| prueba_calidad | Confirmar si el estado de aprobación depende exclusivamente del tipo de prueba y del resultado. |
| lote_produccion | Confirmar si la fecha de vencimiento depende exclusivamente del producto y de la fecha de producción. |
| detalle_factura | Validar las restricciones propuestas de una factura por pedido y una línea de facturación por detalle de pedido. |

Las demás relaciones se consideran compatibles con tercera forma normal bajo las dependencias funcionales actualmente documentadas.

Esta evaluación corresponde al diseño lógico y no constituye una prueba de funcionamiento de la base de datos.

### 13.2. Correspondencia documental

| Documento | Finalidad |
|---|---|
| requerimientos.md | Identificación de las necesidades funcionales y no funcionales. |
| reglas-de-negocio.md | Definición de las 118 reglas y restricciones empresariales. |
| modelo-entidad-relacion.md | Representación gráfica de las entidades y relaciones. |
| esquema-relacional.md | Transformación del modelo al esquema relacional. |
| dependencias-funcionales.md | Identificación de determinantes y claves candidatas. |
| normalizacion.md | Análisis de anomalías y formas normales. |
| integridad-calidad.md | Definición de restricciones, criterios e indicadores. |
| justificacion-tecnica.md | Fundamentación de las decisiones de diseño. |
| bitacora.md | Registro de actividades, avances y decisiones. |
| README.md | Presentación general y navegación del proyecto. |

## 14. Decisiones pendientes de validación

Las siguientes decisiones corresponden a propuestas de diseño que requieren revisión por parte del grupo.

| Código | Decisión o condición pendiente |
|---|---|
| DV-01 | Permitir que un productor esté asociado a varias fincas. |
| DV-02 | Establecer un único administrador por finca, seleccionado entre sus productores asociados. |
| DV-03 | Permitir que un lote utilice leche procedente de varios registros de almacenamiento. |
| DV-04 | Establecer un único producto terminado por lote. |
| DV-05 | Permitir diferentes ubicaciones de inventario para un mismo lote. |
| DV-06 | Permitir entregas parciales de pedidos. |
| DV-07 | Definir el procedimiento de disposición de la leche rechazada. |
| DV-08 | Establecer los parámetros y límites de aceptación de las pruebas de calidad. |
| DV-09 | Permitir como máximo una factura por pedido. |
| DV-10 | Registrar los intervalos de permanencia de la leche en los tanques. |
| DV-11 | Definir cómo se identifican los recorridos individuales de una ruta. |
| DV-12 | Definir cómo se registran las salidas parciales, pérdidas y movimientos de leche entre tanques. |
| DV-13 | Permitir como máximo una línea de facturación por detalle de pedido. |
| DV-14 | Confirmar la unicidad del número de acta de recepción. |
| DV-15 | Confirmar la unicidad de la identificación de los clientes. |
| DV-16 | Confirmar si el nombre de un tipo de prueba es único. |
| DV-17 | Determinar si los consumos de un mismo insumo por lote deben consolidarse. |
| DV-18 | Determinar si un mismo lote puede aparecer en varias líneas de un pedido. |
| DV-19 | Determinar si la capacidad de almacenamiento del centro de acopio es independiente o derivada. |
| DV-20 | Confirmar si el estado de aprobación depende exclusivamente del tipo de prueba y del resultado. |
| DV-21 | Confirmar si la fecha de vencimiento depende exclusivamente del producto y de la fecha de producción. |
| DV-22 | Definir la correspondencia entre el precio acordado en el pedido y el precio facturado. |
| DV-23 | Definir los catálogos autorizados de estados para cada proceso. |
| DV-24 | Definir las unidades, periodos de medición y precisiones de los datos. |
| DV-25 | Definir las reglas de redondeo monetario y conservación de documentos fiscales. |

Estas decisiones no constituyen hechos confirmados de la organización y deberán validarse antes de considerar definitivo el esquema.

La numeración corresponde a las decisiones documentadas en reglas-de-negocio.md, versión 1.2.

## 15. Conclusiones

El modelo entidad-relación corregido proporciona una representación organizada de los procesos empresariales de Lácteos del Valle S.A.S.

Las modificaciones realizadas permiten fortalecer la asociación entre productores y fincas, la distribución de leche entre tanques, la clasificación de las pruebas de calidad, el seguimiento de los lotes de producción y la facturación de los pedidos.

La estandarización de la nomenclatura y la documentación de las relaciones contribuyen a mejorar la consistencia del diseño.

La transformación al esquema relacional permitió identificar las claves primarias, claves foráneas y claves candidatas necesarias para garantizar la integridad de los datos.

Durante el desarrollo de TID-A2 se analizaron las dependencias funcionales y las posibles anomalías de inserción, actualización y eliminación.

Como resultado del análisis de normalización, se propone incorporar una restricción de unicidad sobre id_detalle en detalle_factura.

Esta modificación permite establecer una clave candidata alternativa adicional y actualizar la cardinalidad entre detalle_pedido y detalle_factura.

El modelo actualizado conserva 23 entidades, 26 relaciones directas, 23 claves primarias y 26 restricciones de clave foránea.

Asimismo, consolida siete claves candidatas alternativas propuestas, para un total de 30 claves candidatas.

La correspondencia con las 118 reglas del negocio permite fortalecer la coherencia entre los requerimientos, el modelo entidad-relación, el esquema relacional y los criterios de integridad y calidad.

Como grupo, consideramos que el modelo desarrollado constituye una base fundamental para organizar la información empresarial, reducir redundancias, prevenir inconsistencias y garantizar la trazabilidad de la cadena láctea.

El análisis hasta tercera forma normal proporciona una estructura lógica que podrá utilizarse como fundamento para la futura implementación de la base de datos.

Las decisiones pendientes deberán validarse antes de considerar definitivo el diseño.

La implementación física y la ejecución de pruebas permitirán comprobar posteriormente el cumplimiento efectivo de las restricciones y criterios documentados.

## 16. Referencias

Bedoya Toro, P. A. (2026). [Retroalimentación del modelo entidad-relación del grupo 5 durante la sesión de clase, intervalo 00:41:26–01:03:58]. Institución Universitaria Antonio José Camacho.

Grupo 5. (2026). *Documento de requerimientos – TID-A1, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Reglas de negocio – TID-A1 y TID-A2, versión 1.2*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Modelo entidad-relación corregido – TID-A1 y TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Esquema relacional – TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Análisis de dependencias funcionales – TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Análisis de anomalías y normalización – TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Criterios de integridad y calidad de los datos – TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Justificación técnica del esquema relacional normalizado – TID-A2*. Proyecto integrador Lácteos del Valle S.A.S.

Mermaid. (s. f.). *Entity relationship diagrams*. https://mermaid.js.org/syntax/entityRelationshipDiagram.html

---

[Volver al inicio](../README.md) |
[Requerimientos](../documentacion/requerimientos.md) |
[Reglas de negocio](../documentacion/reglas-de-negocio.md) |
[Esquema relacional](esquema-relacional.md) |
[Dependencias funcionales](dependencias-funcionales.md) |
[Normalización](normalizacion.md) |
[Integridad y calidad](../documentacion/integridad-calidad.md) |
[Justificación técnica](../documentacion/justificacion-tecnica.md) |
[Bitácora](../bitacora.md)
