
# Modelo entidad-relación corregido – TID-A1 y TID-A2

## Lácteos del Valle S.A.S.

**Asignatura:** Modelado y Construcción de Bases de Datos Relacionales  
**Grupo:** 5  
**Versión:** 1.1  
**Fecha de actualización:** 7 de diciembre de 2026  
**Estado:** Actualizado según retroalimentación docente, pendiente de validación final.  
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

Las modificaciones buscan garantizar la coherencia del modelo, fortalecer la trazabilidad de la materia prima y establecer las bases necesarias para su transformación al esquema relacional normalizado.

## 2. Objetivo

Representar gráficamente las entidades, atributos, identificadores, relaciones y cardinalidades que intervienen en los procesos de origen de la materia prima, acopio, recepción, almacenamiento, calidad, producción, inventarios, distribución, comercialización y facturación de Lácteos del Valle S.A.S.

## 3. Modelo entidad-relación corregido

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
        int id_detalle FK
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
    detalle_pedido ||..o{ detalle_factura : origina
```

*Figura 1. Modelo entidad-relación corregido de Lácteos del Valle S.A.S. Elaboración propia mediante Mermaid.*

## 4. Convenciones del modelo

### 4.1. Nomenclatura

Se adopta la convención snake_case para los nombres de las entidades y los atributos.

Esta convención establece:

- Utilizar letras minúsculas.
- Separar las palabras mediante guiones bajos.
- No utilizar espacios ni tildes.
- Mantener nombres descriptivos y consistentes.
- Utilizar el prefijo id_ para los identificadores.

### 4.2. Identificadores y relaciones

| Convención | Significado |
|---|---|
| PK | Llave primaria. |
| FK | Llave foránea. |
| UK | Restricción de unicidad. |
| PK, FK | Atributo que forma parte de una llave primaria y referencia otra entidad. |
| FK, UK | Llave foránea con restricción de unicidad. |
| Exactamente uno | Participación obligatoria de una entidad. |
| Cero o uno | Participación opcional de una entidad. |
| Cero o muchos | Participación opcional de múltiples registros. |
| Uno o muchos | Participación obligatoria de uno o varios registros. |
| Línea continua | Relación identificadora. |
| Línea discontinua | Relación no identificadora. |

### 4.3. Tipos de datos preliminares

| Tipo | Descripción |
|---|---|
| int | Identificadores y valores enteros. |
| string | Nombres, códigos, descripciones y textos. |
| decimal | Cantidades, temperaturas, capacidades y valores monetarios. |
| date | Fechas. |
| datetime | Fecha y hora de un evento. |
| boolean | Valores verdadero o falso. |

Los tipos de datos representados son preliminares. Su definición definitiva se realizará durante la construcción del esquema relacional.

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
| detalle_pedido | origina | detalle_factura | 1..1 | 0..N |

Las cardinalidades se establecen de acuerdo con las reglas del negocio documentadas.

Las participaciones obligatorias de los lotes, pedidos, entregas y facturas corresponden a registros definitivos o confirmados. Durante su elaboración podrán existir temporalmente sin detalles, siempre que no se autorice su finalización hasta cumplir las condiciones establecidas.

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
| detalle_factura | factura y detalle_pedido | Cantidad, precio e impuesto facturado. |

La utilización de estas entidades facilita la transformación del modelo entidad-relación al esquema relacional y evita almacenar múltiples valores dentro de un mismo atributo.

## 8. Justificación del diseño

### 8.1. Productores y fincas

En el modelo anterior se establecía una relación directa entre productor y finca, en la cual el productor desempeñaba la función de administrador.

La retroalimentación docente permitió identificar que no todos los productores asociados a una finca necesariamente desempeñan funciones administrativas.

Por esta razón, se incorpora finca_productor, que permite representar la asociación entre productores y fincas.

El atributo es_administrador identifica al productor responsable de administrar la finca.

Como propuesta de diseño, se establece un único administrador por finca, seleccionado entre sus productores asociados. Esta decisión deberá validarse con el grupo.

### 8.2. Origen de la materia prima

La entidad recepcion_leche incorpora los identificadores de la finca y del productor de origen.

Los atributos id_finca e id_productor constituyen conjuntamente una llave foránea compuesta que referencia la clave primaria de finca_productor.

Esta restricción permite garantizar que el productor registrado en la recepción se encuentre asociado a la finca correspondiente.

La leche se identifica como materia prima proveniente de las fincas, mientras que los productos terminados se relacionan con los lotes de producción.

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

### 8.4. Pruebas de calidad

Se incorpora la entidad tipo_prueba para clasificar las evaluaciones realizadas a la materia prima.

Las pruebas podrán clasificarse en:

- Fisicoquímicas: pH, acidez, densidad y contenido de grasa.
- Microbiológicas: recuento bacteriano y otras evaluaciones de microorganismos.

La entidad prueba_calidad registra el resultado individual de cada evaluación.

La unidad de medida y la categoría se almacenan en tipo_prueba, evitando su repetición en cada resultado.

Los límites de aceptación y los procedimientos de evaluación deberán validarse posteriormente.

### 8.5. Aprobación y rechazo de leche

La entidad recepcion_leche incorpora el atributo motivo_rechazo, complementando el atributo estado.

Los estados propuestos son:

- pendiente
- aceptada
- rechazada

Cuando una recepción sea rechazada, el motivo deberá registrarse obligatoriamente.

La leche rechazada o pendiente de aprobación no podrá utilizarse en producción.

### 8.6. Producción y trazabilidad de lotes

La entidad detalle_lote se modifica para relacionar los lotes de producción con los registros de almacenamiento.

De esta manera, es posible identificar las cantidades de leche utilizadas y los tanques en los cuales se almacenó la materia prima.

Una recepción puede utilizarse para generar varios lotes de producción.

Adicionalmente, se propone permitir que un lote utilice leche de varios registros de almacenamiento, conservando la procedencia de cada cantidad utilizada.

Esta última decisión deberá validarse con el grupo.

### 8.7. Gestión de inventarios

Se conserva la entidad inventario, que permite registrar las existencias disponibles de los productos por lote y ubicación.

La combinación de id_lote y ubicacion deberá ser única.

Las cantidades disponibles no podrán ser negativas.

Los productos vencidos no podrán ser despachados.

### 8.8. Comercialización y distribución

Se conservan las entidades cliente, pedido, detalle_pedido, entrega y detalle_entrega.

Cada detalle de pedido identifica el lote solicitado, la cantidad y el precio unitario.

Cada detalle de entrega referencia una línea del pedido, permitiendo registrar las cantidades efectivamente entregadas.

Esta estructura facilita el seguimiento de los productos comercializados y la identificación de los clientes que recibieron un lote determinado.

### 8.9. Clasificación de rutas

La entidad ruta conserva el atributo tipo_ruta, cuyos valores permitidos serán:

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

- Factura relacionada.
- Detalle del pedido.
- Cantidad facturada.
- Precio unitario.
- Tasa de impuesto.

Como propuesta inicial, cada pedido podrá generar como máximo una factura.

Los subtotales, impuestos y valores totales podrán calcularse a partir de los detalles registrados.

La restricción de una factura por pedido deberá validarse con el grupo.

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
    H -->|Aceptada| J[Almacenamiento autorizado]

    E --> K[Tanque]
    K --> J
    D --> J

    J --> L[Detalle del lote]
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

El esquema representa el flujo de información y las condiciones de autorización para producción. No implica que toda operación de almacenamiento físico deba ocurrir necesariamente después de finalizar las pruebas de laboratorio.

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

## 11. Restricciones complementarias

El diagrama entidad-relación representa las entidades, atributos y relaciones principales. Sin embargo, algunas reglas requieren restricciones adicionales que no pueden expresarse completamente mediante Mermaid.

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
| Cantidades entregadas | La suma de las entregas no puede superar la cantidad solicitada. |
| Facturación | El detalle facturado debe pertenecer al pedido asociado a la factura. |
| Cantidades facturadas | La suma de las cantidades facturadas no puede superar la cantidad solicitada. |
| Impuestos | La tasa de impuesto se representará como una proporción entre cero y uno. |

Estas restricciones deberán detallarse durante la construcción del esquema relacional y la definición de los criterios de integridad.

## 12. Correcciones realizadas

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

## 13. Validación preliminar del modelo

| Elemento | Modelo anterior | Modelo actualizado |
|---|---|---|
| Entidades identificadas | 18 | 23 |
| Relaciones representadas | 19 | 26 |
| Nomenclatura | Preliminar | snake_case |
| Identificadores primarios | Definidos preliminarmente | Actualizados |
| Llaves foráneas | Identificadas | Actualizadas |
| Facturación | No incluida | Incluida |
| Asociación de productores y fincas | Relación directa | Entidad asociativa |
| Distribución entre tanques | No representada | Representada |
| Clasificación de pruebas | Atributo | Entidad independiente |
| Trazabilidad | Preliminar | Ampliada |
| Normalización definitiva | Pendiente | Pendiente de desarrollo TID-A2 |
| Implementación física | Pendiente | Pendiente |
| Validación de reglas operativas | Pendiente | Pendiente |

La revisión permite identificar la correspondencia documental entre las entidades, los requerimientos y las reglas del negocio.

La normalización definitiva deberá realizarse mediante el análisis de las dependencias funcionales, claves candidatas y posibles anomalías.

## 14. Decisiones pendientes de validación

Las siguientes decisiones corresponden a propuestas de diseño que requieren revisión por parte del grupo:

- Permitir que un productor se encuentre asociado a varias fincas.
- Establecer un único administrador por finca, seleccionado entre sus productores asociados.
- Permitir que un lote utilice leche de diferentes registros de almacenamiento.
- Establecer un único producto terminado por lote.
- Permitir diferentes ubicaciones de inventario para un mismo lote.
- Permitir entregas parciales.
- Establecer una única factura por pedido.
- Definir los parámetros de aceptación de las pruebas de calidad.
- Definir el procedimiento de disposición de la leche rechazada.
- Establecer el control de salidas parciales, pérdidas y movimientos de leche entre tanques.
- Definir la identificación de los recorridos individuales de las rutas.

Estas decisiones no constituyen hechos confirmados de la organización y deberán validarse antes de considerar definitivo el esquema.

## 15. Conclusiones

El modelo entidad-relación corregido proporciona una representación organizada de los procesos empresariales de Lácteos del Valle S.A.S.

Las modificaciones realizadas permiten fortalecer la asociación entre productores y fincas, la distribución de leche entre tanques, la clasificación de las pruebas de calidad, el seguimiento de los lotes de producción y la facturación de los pedidos.

La estandarización de la nomenclatura y la documentación de las relaciones contribuyen a mejorar la consistencia del diseño.

El modelo actualizado constituye la base para el desarrollo de la actividad TID-A2, correspondiente a la transformación al esquema relacional, el análisis de dependencias funcionales, la identificación de anomalías, la normalización y la definición de criterios de integridad y calidad de los datos.

## 16. Referencias

Bedoya Toro, P. A. (2026). *Proyecto integrador y Saber 1: Modelado y normalización de datos relacionales* [Diapositivas de clase]. Institución Universitaria Antonio José Camacho.

Bedoya Toro, P. A. (2026). *Retroalimentación del modelo entidad-relación del grupo 5* [Sesión de clase, intervalo 00:41:26–01:03:58]. Institución Universitaria Antonio José Camacho.

Grupo 5. (2026). *Documento de requerimientos – TID-A1, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Reglas de negocio – TID-A1 y TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

---

[Volver al inicio](../README.md) |
[Requerimientos](../documentacion/requerimientos.md) |
[Reglas de negocio](../documentacion/reglas-de-negocio.md)
