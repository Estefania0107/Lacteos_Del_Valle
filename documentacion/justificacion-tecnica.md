
# Justificación técnica del esquema relacional normalizado – TID-A2

## Lácteos del Valle S.A.S.

**Institución:** Institución Universitaria Antonio José Camacho  
**Programa:** Especialización en Gestión de Bases de Datos  
**Asignatura:** Modelado y Construcción de Bases de Datos Relacionales  
**Docente:** Paola Andrea Bedoya Toro  
**Grupo:** 5  
**Periodo académico:** 2026-2027  
**Versión:** 1.0  
**Fecha:** 7 de diciembre de 2026  
**Estado:** Propuesta de diseño lógico desarrollada, pendiente de validación definitiva.

### Integrantes

- Estefanía Garcés Mejía.
- María Catalina Dinas Mina.
- Handryk Ferney Riascos Mosquera.

---

## 1. Introducción

El presente documento tiene como propósito sustentar las decisiones técnicas adoptadas durante la transformación del modelo entidad-relación de Lácteos del Valle S.A.S. en un esquema relacional normalizado.

El desarrollo responde a la necesidad de establecer una estructura de datos integrada que permita gestionar la información generada durante los procesos de recepción de leche, almacenamiento, control de calidad, producción, inventarios, comercialización, distribución y facturación.

Como continuidad de la actividad TID-A1, se incorporaron ajustes al modelo conceptual y se desarrolló la actividad TID-A2, abordando la transformación al modelo relacional, el análisis de dependencias funcionales, la identificación de anomalías, la aplicación de las formas normales y el establecimiento de criterios de integridad y calidad.

El resultado corresponde a una propuesta de diseño lógico conformada por 23 relaciones, orientada a reducir redundancias, fortalecer la consistencia de los datos y garantizar la trazabilidad de los procesos empresariales.

## 2. Planteamiento del problema

Lácteos del Valle S.A.S. presenta dificultades para gestionar de manera integrada la información generada a lo largo de su cadena de producción y comercialización, debido a la fragmentación de sus fuentes de datos, la falta de interoperabilidad entre sus sistemas y las limitaciones de su infraestructura tecnológica.

Esta situación dificulta:

- La identificación del origen de la materia prima.
- El seguimiento de las cantidades recibidas y almacenadas.
- La consulta de los resultados de las pruebas de calidad.
- La identificación de la materia prima utilizada en los lotes.
- El control de las existencias de productos terminados.
- La integración de los procesos comerciales y de distribución.
- La consolidación de información para la toma de decisiones.

Desde la perspectiva de la gestión de bases de datos, estas dificultades justifican el diseño de una estructura relacional integrada, normalizada y respaldada por restricciones de integridad.

## 3. Objetivos

### 3.1. Objetivo general

Justificar técnicamente el diseño del esquema relacional normalizado de Lácteos del Valle S.A.S., considerando las necesidades empresariales, las dependencias funcionales, las formas normales y los criterios de integridad y calidad de los datos.

### 3.2. Objetivos específicos

- Sustentar la transformación del modelo entidad-relación al modelo relacional.
- Justificar la selección de entidades, atributos y relaciones.
- Explicar la definición de claves primarias, candidatas y foráneas.
- Sustentar la aplicación de primera, segunda y tercera forma normal.
- Explicar las estrategias utilizadas para prevenir anomalías.
- Justificar los mecanismos de integridad y calidad de los datos.
- Identificar los beneficios, limitaciones y condiciones pendientes del diseño propuesto.

## 4. Metodología de desarrollo

El desarrollo del esquema relacional se organizó mediante las siguientes etapas:

| Etapa | Actividad | Resultado |
|---|---|---|
| 1 | Análisis del contexto empresarial. | Identificación de necesidades de información. |
| 2 | Revisión de requerimientos. | Definición de requerimientos funcionales y no funcionales. |
| 3 | Definición de reglas del negocio. | Identificación de restricciones operativas. |
| 4 | Corrección del modelo entidad-relación. | Consolidación del modelo conceptual. |
| 5 | Transformación al modelo relacional. | Definición de 23 relaciones. |
| 6 | Análisis de dependencias funcionales. | Identificación de determinantes y claves candidatas. |
| 7 | Análisis de anomalías. | Identificación de riesgos de redundancia. |
| 8 | Aplicación de formas normales. | Propuesta de normalización hasta 3FN. |
| 9 | Definición de criterios de integridad. | Restricciones estructurales y semánticas. |
| 10 | Definición de criterios de calidad. | Dimensiones, indicadores y mecanismos de seguimiento. |
| 11 | Justificación técnica. | Sustentación de las decisiones de diseño. |
| 12 | Revisión documental. | Verificación de coherencia entre los entregables. |

### 4.1. Representación de la metodología

```mermaid
flowchart TD
    A[Análisis del problema] --> B[Requerimientos]
    B --> C[Reglas del negocio]
    C --> D[Modelo entidad-relación]
    D --> E[Esquema relacional]
    E --> F[Dependencias funcionales]
    F --> G[Análisis de anomalías]
    G --> H[Normalización 1FN, 2FN y 3FN]
    H --> I[Criterios de integridad]
    I --> J[Criterios de calidad]
    J --> K[Justificación técnica]
    K --> L[Revisión documental]
```

## 5. Justificación del modelo relacional

La selección del modelo relacional se fundamenta en la naturaleza estructurada de los procesos empresariales y en la necesidad de establecer relaciones consistentes entre los registros.

Los procesos de recepción, almacenamiento, producción, inventarios y comercialización requieren identificar entidades, establecer asociaciones y controlar operaciones que modifican información relacionada.

El modelo relacional permite:

- Organizar la información mediante tablas.
- Identificar registros de manera única.
- Establecer asociaciones mediante claves foráneas.
- Aplicar restricciones de integridad.
- Reducir redundancias mediante normalización.
- Ejecutar consultas estructuradas.
- Gestionar operaciones transaccionales.
- Facilitar la trazabilidad de la información.

La utilización de una base de datos relacional constituye una alternativa adecuada para gestionar la información operativa estructurada de Lácteos del Valle S.A.S.

## 6. Justificación de la estructura del esquema relacional

El esquema relacional está conformado por 23 relaciones, organizadas de acuerdo con los procesos empresariales identificados.

### 6.1. Gestión de productores y fincas

| Relación | Justificación técnica |
|---|---|
| productor | Centraliza la información de identificación y contacto de los productores. |
| finca | Permite identificar las unidades productivas de origen de la leche. |
| finca_productor | Representa la asociación entre productores y fincas, incluyendo la condición de administrador. |

La separación de estas relaciones evita repetir los datos personales de los productores en cada finca o recepción.

La relación finca_productor permite representar una asociación de muchos a muchos, bajo la propuesta de que un productor puede estar vinculado a varias fincas y una finca puede contar con varios productores.

La condición de administrador se registra dentro de la asociación, debido a que corresponde a la participación de un productor en una finca específica.

### 6.2. Gestión de recepción y almacenamiento

| Relación | Justificación técnica |
|---|---|
| centro_acopio | Identifica los establecimientos donde se recibe y almacena la leche. |
| tanque | Permite identificar los recipientes de almacenamiento y sus capacidades. |
| recepcion_leche | Registra el ingreso de la materia prima y su origen. |
| almacenamiento | Permite distribuir una recepción entre uno o varios tanques. |

La separación entre recepción y almacenamiento responde a la necesidad de representar situaciones en las que una cantidad de leche recibida debe distribuirse entre diferentes tanques.

Esta estructura evita almacenar múltiples identificadores de tanque dentro de un mismo atributo y facilita el control de cantidades.

### 6.3. Gestión de calidad

| Relación | Justificación técnica |
|---|---|
| tipo_prueba | Centraliza la clasificación y las características de las pruebas de calidad. |
| prueba_calidad | Registra los resultados de las pruebas realizadas a cada recepción. |

La separación entre el catálogo de pruebas y los resultados permite evitar la repetición de categorías y unidades de medida.

Asimismo, facilita la clasificación de las pruebas fisicoquímicas y microbiológicas.

Los criterios técnicos de aceptación deberán establecerse posteriormente con base en las condiciones operativas y normativas aplicables.

### 6.4. Gestión de producción

| Relación | Justificación técnica |
|---|---|
| producto | Centraliza la información descriptiva de los productos elaborados. |
| lote_produccion | Identifica las unidades de producción y sus características. |
| detalle_lote | Relaciona los lotes con los registros de almacenamiento utilizados. |
| insumo | Centraliza la información de los insumos. |
| consumo_insumo | Registra las cantidades de insumos utilizadas en los lotes. |

La relación detalle_lote permite identificar la procedencia de la materia prima utilizada durante la producción.

Esta estructura admite que una recepción contribuya a diferentes lotes y que un lote utilice materia prima procedente de diferentes registros de almacenamiento, bajo las condiciones propuestas.

La separación entre insumo y consumo_insumo evita repetir la información descriptiva de los insumos en cada operación productiva.

### 6.5. Gestión de inventarios

| Relación | Justificación técnica |
|---|---|
| inventario | Permite controlar las existencias de productos terminados por lote y ubicación. |

La identificación de existencias mediante el lote y la ubicación permite conservar información relacionada con la procedencia, disponibilidad y vencimiento de los productos.

Se propone establecer una restricción de unicidad sobre la combinación id_lote y ubicacion.

### 6.6. Gestión comercial

| Relación | Justificación técnica |
|---|---|
| cliente | Centraliza la información de los compradores. |
| pedido | Registra las operaciones comerciales solicitadas por los clientes. |
| detalle_pedido | Identifica los lotes, cantidades y precios asociados con cada pedido. |

La separación entre pedido y detalle_pedido permite representar operaciones comerciales que incluyen varios productos o lotes.

La asociación directa entre detalle_pedido y lote_produccion fortalece la trazabilidad comercial.

El precio unitario registrado en el detalle del pedido representa el valor comercial de la transacción y no necesariamente el precio de referencia vigente del producto.

### 6.7. Gestión de distribución

| Relación | Justificación técnica |
|---|---|
| ruta | Identifica y clasifica las rutas de recolección y distribución. |
| entrega | Registra las operaciones de entrega asociadas con los pedidos. |
| detalle_entrega | Identifica las cantidades entregadas por cada detalle del pedido. |

La separación entre entrega y detalle_entrega permite representar entregas parciales y controlar las cantidades acumuladas.

La clasificación de rutas permite diferenciar las operaciones de recolección de materia prima de las operaciones de distribución de productos terminados.

### 6.8. Gestión de facturación

| Relación | Justificación técnica |
|---|---|
| factura | Registra la información general del documento de facturación. |
| detalle_factura | Registra las cantidades, precios e impuestos correspondientes a las líneas facturadas. |

La separación entre factura y detalle_factura permite evitar la repetición de los datos generales del documento en cada línea.

Para el alcance académico se propone una factura por pedido y una línea de facturación por detalle de pedido.

Estas condiciones deberán validarse antes de establecerlas como restricciones definitivas.

### 6.9. Consolidación de relaciones

| Proceso | Cantidad de relaciones |
|---|---:|
| Productores y fincas | 3 |
| Recepción y almacenamiento | 4 |
| Control de calidad | 2 |
| Producción | 5 |
| Inventarios | 1 |
| Gestión comercial | 3 |
| Distribución | 3 |
| Facturación | 2 |
| Total | 23 |

## 7. Justificación de las cardinalidades

Las cardinalidades permiten representar la cantidad de asociaciones posibles entre las entidades del modelo.

### 7.1. Relaciones uno a muchos

Se utilizan cuando un registro de una entidad puede estar relacionado con varios registros de otra entidad.

Ejemplos:

| Entidad principal | Entidad dependiente | Justificación |
|---|---|---|
| centro_acopio | tanque | Un centro puede contar con varios tanques. |
| recepcion_leche | almacenamiento | Una recepción puede distribuirse entre varios tanques. |
| recepcion_leche | prueba_calidad | Una recepción puede tener varias pruebas. |
| producto | lote_produccion | Un producto puede elaborarse en diferentes lotes. |
| cliente | pedido | Un cliente puede realizar varios pedidos. |
| pedido | entrega | Un pedido puede distribuirse mediante varias entregas. |

Estas relaciones se representan mediante claves foráneas en las tablas dependientes.

### 7.2. Relaciones muchos a muchos

Se utilizan cuando varios registros de una entidad pueden relacionarse con varios registros de otra entidad.

| Entidades relacionadas | Relación asociativa |
|---|---|
| finca y productor | finca_productor |
| lote_produccion y almacenamiento | detalle_lote |
| lote_produccion e insumo | consumo_insumo |
| pedido y lote_produccion | detalle_pedido |
| entrega y detalle_pedido | detalle_entrega |

La utilización de relaciones asociativas permite representar estas asociaciones sin almacenar listas de identificadores dentro de una misma columna.

También permite incorporar atributos propios de cada asociación, como cantidades utilizadas, cantidades solicitadas y cantidades entregadas.

### 7.3. Relaciones uno a uno opcionales

Se propone que un pedido pueda tener como máximo una factura.

Esta condición se representa mediante una clave foránea obligatoria y única en factura.id_pedido.

Un pedido puede existir sin factura mientras no se haya realizado la operación correspondiente.

La restricción deberá revisarse si la empresa requiere facturación parcial, múltiples facturas por pedido u otros procesos comerciales adicionales.

## 8. Justificación de las claves del esquema relacional

### 8.1. Claves primarias

Se establecen 23 claves primarias, una por cada relación.

De estas:

- 20 corresponden a claves primarias simples.
- 3 corresponden a claves primarias compuestas.

Las claves primarias simples permiten identificar registros mediante identificadores internos estables.

Las claves primarias compuestas permiten identificar asociaciones cuya identidad depende de la combinación de varios atributos.

### 8.2. Claves primarias compuestas

| Relación | Clave primaria | Justificación |
|---|---|---|
| finca_productor | id_finca, id_productor | Evitar asociaciones duplicadas entre una finca y un productor. |
| detalle_lote | id_lote, id_almacenamiento | Identificar la utilización de un almacenamiento en un lote. |
| detalle_entrega | id_entrega, id_detalle | Identificar una línea de pedido dentro de una entrega. |

Estas claves representan la identidad lógica de las asociaciones bajo las reglas propuestas.

### 8.3. Claves candidatas alternativas

| Relación | Clave candidata alternativa |
|---|---|
| productor | documento |
| tanque | codigo_tanque |
| lote_produccion | codigo_lote |
| inventario | id_lote, ubicacion |
| factura | numero_factura |
| factura | id_pedido |
| detalle_factura | id_detalle |

La utilización de claves candidatas alternativas permite conservar la unicidad de atributos empresariales sin depender exclusivamente de los identificadores internos.

Se propone un total de 30 claves candidatas, incluyendo las 23 claves primarias y las siete alternativas.

Las claves alternativas deberán establecerse mediante restricciones UNIQUE y NOT NULL.

La unicidad de factura.id_pedido y detalle_factura.id_detalle permanece condicionada a la validación de las reglas de facturación.

### 8.4. Claves foráneas

El esquema contiene 26 restricciones de clave foránea:

- 25 claves foráneas simples.
- 1 clave foránea compuesta.

La clave foránea compuesta de recepcion_leche referencia la combinación id_finca e id_productor de finca_productor.

Esta decisión permite verificar que el productor registrado en una recepción se encuentre asociado con la finca correspondiente.

Una referencia independiente hacia productor y otra hacia finca no garantizarían por sí solas la existencia de dicha asociación.

## 9. Justificación de las dependencias funcionales

Las dependencias funcionales permiten identificar cómo determinados atributos establecen el valor de otros atributos dentro de una relación.

Su análisis constituye un fundamento para identificar claves candidatas y evaluar las formas normales.

### 9.1. Dependencias funcionales simples

Ejemplo:

```text
id_productor → documento, nombre, telefono, correo, estado
```

El identificador del productor determina sus características registradas.

La restricción de unicidad sobre documento permite establecer una clave candidata alternativa.

### 9.2. Dependencias funcionales compuestas

Ejemplo:

```text
(id_lote, id_almacenamiento) → cantidad_litros_utilizados
```

La cantidad de leche utilizada depende de la combinación entre el lote y el almacenamiento correspondiente.

No depende exclusivamente del lote ni exclusivamente del almacenamiento.

### 9.3. Dependencias transitivas

Ejemplo de una estructura no normalizada:

```text
id_tanque → id_centro

id_centro → nombre_centro
```

Si nombre_centro se almacenara dentro de tanque, existiría una dependencia transitiva problemática.

La separación de centro_acopio y tanque permite conservar la información descriptiva del centro en su relación correspondiente.

### 9.4. Dependencia funcional identificada en facturación

Durante el análisis se identificó la siguiente dependencia:

```text
id_detalle → id_factura
```

Esta dependencia se deriva de la propuesta de una factura por pedido y de la obligación de que los detalles facturados pertenezcan al pedido correspondiente.

Si un detalle de pedido pudiera repetirse en varias líneas de facturación, id_detalle no sería necesariamente una superclave.

Para resolver esta situación se propone establecer:

```sql
UNIQUE (id_detalle)
```

De esta manera, id_detalle se convierte en una clave candidata alternativa de detalle_factura.

La decisión permite conservar las 23 relaciones existentes y resolver la dependencia problemática bajo las reglas propuestas.

Si la empresa requiere varias líneas de facturación para un mismo detalle, deberá reconsiderarse esta solución.

## 10. Justificación del proceso de normalización

La normalización permite organizar los datos con el propósito de reducir redundancias y prevenir anomalías derivadas de estructuras inadecuadas.

### 10.1. Primera forma normal (1FN)

Se establecieron atributos individuales y relaciones independientes para representar asociaciones múltiples.

Por ejemplo, una recepción distribuida entre varios tanques se representa mediante registros individuales en almacenamiento.

Esto evita almacenar listas de tanques y cantidades dentro de una misma columna.

Las 23 relaciones cumplen estructuralmente con primera forma normal bajo los dominios definidos.

### 10.2. Segunda forma normal (2FN)

Se analizaron las claves candidatas simples y compuestas para identificar posibles dependencias parciales.

Las relaciones finca_productor, detalle_lote y detalle_entrega conservan atributos que dependen de la totalidad de sus claves primarias compuestas.

También se evaluó la clave candidata alternativa compuesta de inventario.

No se identificaron dependencias parciales de atributos no primos bajo las dependencias funcionales establecidas.

Por lo tanto, las 23 relaciones cumplen segunda forma normal bajo las condiciones documentadas.

### 10.3. Tercera forma normal (3FN)

Se evaluaron las dependencias funcionales no triviales para verificar que sus determinantes correspondan a superclaves o que los atributos determinados sean primos.

La separación de catálogos, entidades principales y relaciones operativas permite evitar dependencias transitivas problemáticas.

La incorporación propuesta de UNIQUE(id_detalle) en detalle_factura permite resolver la dependencia funcional identificada durante el análisis.

Sin embargo, se mantienen condiciones específicas pendientes de validación en:

- prueba_calidad: determinación del estado de aprobación.
- lote_produccion: determinación de la fecha de vencimiento.
- detalle_factura: incorporación y validación de la nueva restricción de unicidad.

Por lo tanto, el resultado corresponde a una propuesta de normalización hasta tercera forma normal, condicionada a las dependencias funcionales y reglas del negocio documentadas.

### 10.4. Resumen del proceso de normalización

| Forma normal | Criterio evaluado | Resultado |
|---|---|---|
| 1FN | Atributos individuales y ausencia de grupos repetitivos. | 23 relaciones conformes estructuralmente. |
| 2FN | Ausencia de dependencias parciales de atributos no primos. | 23 relaciones conformes bajo las dependencias identificadas. |
| 3FN | Evaluación de determinantes y atributos primos. | 23 relaciones evaluadas; 3 con condiciones específicas pendientes. |

## 11. Justificación de la prevención de anomalías

El diseño normalizado contribuye a prevenir anomalías de inserción, actualización y eliminación.

### 11.1. Anomalías de inserción

La separación de entidades permite registrar información sin depender innecesariamente de operaciones posteriores.

Por ejemplo, es posible registrar un productor sin que exista todavía una recepción de leche asociada.

### 11.2. Anomalías de actualización

La centralización de los atributos descriptivos evita modificar repetidamente la misma información.

Por ejemplo, el teléfono de un productor puede actualizarse en productor sin modificar cada recepción asociada.

### 11.3. Anomalías de eliminación

La separación de entidades evita que la eliminación de una operación implique necesariamente la pérdida de información independiente.

Por ejemplo, eliminar un pedido preliminar no debe ocasionar la eliminación de los datos del cliente.

Las restricciones referenciales y las políticas de conservación histórica deberán complementar esta separación.

### 11.4. Beneficios esperados

| Problema | Estrategia aplicada |
|---|---|
| Duplicidad de información | Normalización y restricciones de unicidad. |
| Datos descriptivos repetidos | Separación de entidades y catálogos. |
| Asociaciones incorrectas | Claves foráneas. |
| Dependencias parciales | Separación de atributos según sus determinantes. |
| Dependencias transitivas | Organización de atributos en relaciones independientes. |
| Pérdida de información histórica | Políticas de eliminación restringida. |
| Cantidades inconsistentes | Validaciones semánticas y transaccionales. |

## 12. Justificación de los tipos de datos

La selección de tipos de datos busca garantizar una representación adecuada de la información y facilitar la aplicación de restricciones.

| Tipo de dato | Aplicación | Justificación |
|---|---|---|
| INTEGER | Identificadores internos. | Permite representar claves numéricas. |
| VARCHAR | Documentos, nombres, códigos y contactos. | Conserva caracteres y formatos variables. |
| TEXT | Descripciones y observaciones. | Permite almacenar información descriptiva extensa. |
| NUMERIC | Cantidades, temperaturas, precios e impuestos. | Conserva precisión decimal. |
| DATE | Fechas de producción y vencimiento. | Representa fechas sin componentes horarios. |
| TIMESTAMP | Recepciones y eventos operativos. | Permite registrar fechas y horas. |
| BOOLEAN | Indicadores lógicos. | Representa condiciones verdaderas o falsas. |

La utilización de NUMERIC para valores monetarios permite evitar problemas de representación asociados con tipos de punto flotante.

Los documentos y números telefónicos se representan mediante tipos de texto debido a que pueden contener ceros iniciales, prefijos u otros caracteres.

Las longitudes, precisiones y convenciones temporales deberán validarse durante el diseño físico.

## 13. Justificación de los criterios de integridad

Los criterios de integridad complementan el diseño normalizado y permiten establecer mecanismos para controlar la validez de los registros.

| Tipo de integridad | Mecanismo propuesto | Beneficio |
|---|---|---|
| Entidad | PRIMARY KEY | Identificación única. |
| Referencial | FOREIGN KEY | Asociaciones válidas. |
| Dominio | Tipos de datos y CHECK | Valores permitidos. |
| Unicidad | UNIQUE | Prevención de duplicidades. |
| Obligatoriedad | NOT NULL | Disponibilidad de datos indispensables. |
| Semántica | Triggers, procedimientos y validaciones | Cumplimiento de reglas empresariales. |
| Transaccional | Transacciones y control de concurrencia | Consistencia de operaciones relacionadas. |

### 13.1. Integridad de las operaciones de almacenamiento

Se deberá impedir que la cantidad almacenada supere la cantidad recibida.

También deberá controlarse que las existencias de leche en un tanque no superen su capacidad disponible.

Estas condiciones requieren mecanismos de validación entre registros y relaciones.

### 13.2. Integridad de los procesos de producción

Se deberá impedir la utilización de leche rechazada o pendiente de aprobación.

Asimismo, las cantidades utilizadas deberán corresponder con la materia prima disponible.

### 13.3. Integridad de los procesos comerciales

Las cantidades entregadas y facturadas deberán mantener correspondencia con las cantidades solicitadas.

Las líneas de entrega y facturación deberán pertenecer al pedido correspondiente.

### 13.4. Integridad transaccional

Las operaciones relacionadas deberán ejecutarse dentro de transacciones cuando exista riesgo de modificaciones parciales.

El control de concurrencia resulta especialmente importante durante la actualización de inventarios, el consumo de materia prima y la confirmación de entregas.

## 14. Justificación de los criterios de calidad

La calidad de los datos permite evaluar si la información resulta adecuada para las necesidades de la organización.

Se establecieron siete dimensiones:

| Dimensión | Justificación |
|---|---|
| Exactitud | Garantiza la correspondencia con los hechos registrados. |
| Completitud | Permite disponer de los datos indispensables. |
| Consistencia | Evita contradicciones entre registros relacionados. |
| Unicidad | Previene duplicidades no autorizadas. |
| Validez | Garantiza el cumplimiento de dominios y reglas. |
| Oportunidad | Favorece la disponibilidad de información actualizada. |
| Trazabilidad | Permite reconstruir el origen y recorrido de los datos. |

### 14.1. Indicadores propuestos

| Indicador | Meta propuesta |
|---|---:|
| Exactitud | ≥ 99 % |
| Completitud | 100 % |
| Consistencia | 100 % |
| Unicidad | 100 % |
| Validez | 100 % |
| Oportunidad | ≥ 95 % |
| Trazabilidad | 100 % |
| Concordancia de inventarios | ≥ 99 % |

Los indicadores permiten establecer mecanismos cuantitativos de seguimiento y mejoramiento.

Las metas corresponden a propuestas académicas y deberán validarse según las necesidades empresariales.

No representan mediciones realizadas sobre información real.

## 15. Justificación de la trazabilidad empresarial

Uno de los principales beneficios esperados del esquema relacional consiste en facilitar la identificación del origen de la materia prima utilizada en los productos terminados.

### 15.1. Flujo de trazabilidad

```mermaid
flowchart TD
    A[Productor] --> C[Asociación finca-productor]
    B[Finca] --> C
    C --> D[Recepción de leche]
    E[Centro de acopio] --> D
    E --> F[Tanque]
    D --> G[Almacenamiento]
    F --> G
    D --> H[Pruebas de calidad]
    G --> I[Detalle del lote]
    I --> J[Lote de producción]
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

El diagrama representa las asociaciones utilizadas para reconstruir la trazabilidad de la información. No sustituye el modelo entidad-relación ni sus cardinalidades.

### 15.2. Ejemplo ilustrativo

Supóngase que una finca entrega 1000 litros de leche a un centro de acopio.

La recepción se distribuye de la siguiente manera:

- 600 litros en un primer tanque.
- 400 litros en un segundo tanque.

Posteriormente, una parte de la leche almacenada se utiliza para elaborar diferentes lotes de producción.

Cada lote conserva la referencia hacia los registros de almacenamiento utilizados.

Cuando un producto se incorpora a un pedido, su detalle mantiene la referencia hacia el lote correspondiente.

De esta manera, resulta posible reconstruir el origen de la materia prima desde el producto comercializado.

El ejemplo utiliza cantidades ficticias y tiene una finalidad exclusivamente académica.

## 16. Justificación de la tecnología propuesta

### 16.1. PostgreSQL

Se propone PostgreSQL como sistema gestor de bases de datos relacionales para una futura implementación del esquema.

Su selección se fundamenta en las siguientes características:

- Soporte de claves primarias y foráneas.
- Restricciones de unicidad y dominio.
- Gestión de transacciones.
- Control de concurrencia.
- Soporte de funciones y triggers.
- Disponibilidad de índices y vistas.
- Compatibilidad con consultas SQL.
- Posibilidad de integración con aplicaciones y servicios externos.
- Disponibilidad como software de código abierto.

Estas características resultan adecuadas para implementar los mecanismos de integridad y consistencia definidos durante el diseño lógico.

La selección constituye una propuesta tecnológica y no implica que la base de datos haya sido implementada.

### 16.2. MongoDB como tecnología complementaria

Como parte de una posible evolución del proyecto, se considera MongoDB para gestionar información semiestructurada, como registros de sensores, eventos de monitoreo o datos de telemetría.

La información transaccional principal deberá conservarse en el modelo relacional.

La incorporación de MongoDB no constituye un requisito para demostrar la normalización del esquema relacional en la actividad TID-A2.

Su utilización deberá justificarse en una etapa posterior, de acuerdo con las necesidades reales de integración y almacenamiento.

### 16.3. GitHub

GitHub se utiliza como repositorio de documentación y mecanismo de control de versiones del proyecto.

Su utilización permite:

- Organizar los entregables académicos.
- Conservar el historial de modificaciones.
- Facilitar el trabajo colaborativo.
- Documentar las decisiones técnicas.
- Mantener la trazabilidad de los cambios.
- Centralizar los archivos del proyecto.

### 16.4. Markdown y Mermaid

Markdown permite estructurar los documentos técnicos mediante encabezados, tablas, listas y bloques de código.

Mermaid permite representar diagramas mediante definiciones textuales que pueden mantenerse dentro del repositorio.

La utilización de estas herramientas facilita la actualización y conservación de la documentación.

## 17. Matriz de decisiones técnicas

| Código | Decisión | Justificación |
|---|---|---|
| JT-01 | Utilizar un modelo relacional. | Gestionar información empresarial estructurada. |
| JT-02 | Conservar 23 relaciones. | Representar los procesos identificados en el alcance. |
| JT-03 | Utilizar nombres en snake_case. | Mantener una convención uniforme. |
| JT-04 | Separar productores y fincas. | Evitar redundancias y representar asociaciones. |
| JT-05 | Incorporar finca_productor. | Controlar asociaciones y administradores. |
| JT-06 | Utilizar una FK compuesta en recepcion_leche. | Garantizar la asociación válida entre productor y finca. |
| JT-07 | Separar recepción y almacenamiento. | Permitir la distribución entre varios tanques. |
| JT-08 | Separar tipos y resultados de pruebas. | Evitar redundancias en la información de calidad. |
| JT-09 | Incorporar detalle_lote. | Garantizar la trazabilidad de la materia prima. |
| JT-10 | Separar insumos y consumos. | Identificar las cantidades utilizadas por lote. |
| JT-11 | Controlar inventario por lote y ubicación. | Diferenciar existencias y conservar trazabilidad. |
| JT-12 | Asociar detalles de pedido con lotes. | Identificar el origen de los productos comercializados. |
| JT-13 | Diferenciar rutas de recolección y distribución. | Representar operaciones logísticas diferentes. |
| JT-14 | Incorporar detalles de entrega. | Representar entregas parciales. |
| JT-15 | Incorporar factura y detalle_factura. | Integrar el proceso de facturación. |
| JT-16 | Proponer una factura por pedido. | Simplificar el alcance académico de facturación. |
| JT-17 | Proponer una línea facturada por detalle de pedido. | Resolver la dependencia funcional identificada. |
| JT-18 | Utilizar tipos NUMERIC para cantidades y precios. | Conservar precisión decimal. |
| JT-19 | Calcular totales comerciales mediante consultas. | Evitar redundancias innecesarias. |
| JT-20 | Aplicar restricciones de integridad. | Prevenir registros y asociaciones inválidas. |
| JT-21 | Utilizar controles transaccionales. | Garantizar consistencia en operaciones relacionadas. |
| JT-22 | Proponer PostgreSQL. | Facilitar la implementación del esquema relacional. |
| JT-23 | Definir indicadores de calidad. | Facilitar la medición y el mejoramiento continuo. |
| JT-24 | Utilizar GitHub para documentación. | Mantener el control de versiones del proyecto. |

Las decisiones relacionadas con las cardinalidades operativas, las reglas de facturación y la selección tecnológica deberán validarse antes de la implementación definitiva.

## 18. Matriz de cumplimiento de la actividad TID-A2

| Componente de la actividad | Evidencia documental | Estado |
|---|---|---|
| Transformación del modelo entidad-relación al modelo relacional. | esquema-relacional.md | Desarrollado |
| Identificación de claves primarias y foráneas. | esquema-relacional.md | Desarrollado |
| Análisis de dependencias funcionales. | dependencias-funcionales.md | Desarrollado |
| Identificación de anomalías de inserción, actualización y eliminación. | normalizacion.md | Desarrollado |
| Aplicación de primera forma normal. | normalizacion.md | Desarrollado |
| Aplicación de segunda forma normal. | normalizacion.md | Desarrollado |
| Aplicación de tercera forma normal. | normalizacion.md | Desarrollado bajo condiciones documentadas |
| Definición de criterios de integridad. | integridad-calidad.md | Desarrollado |
| Definición de criterios de calidad. | integridad-calidad.md | Desarrollado |
| Justificación técnica del esquema relacional. | justificacion-tecnica.md | Desarrollado |
| Control de cambios y decisiones. | bitacora.md | Pendiente de actualización final |
| Consolidación de la documentación. | README.md y documentos relacionados | Pendiente de revisión final |

## 19. Beneficios esperados del diseño

### 19.1. Beneficios técnicos

- Reducción de redundancias.
- Organización estructurada de la información.
- Prevención de asociaciones inválidas.
- Mayor facilidad de mantenimiento.
- Aplicación de restricciones de integridad.
- Disponibilidad de consultas relacionadas.
- Fortalecimiento del control transaccional.
- Base para futuras integraciones tecnológicas.

### 19.2. Beneficios operativos

- Identificación del origen de la leche.
- Seguimiento de las cantidades recibidas y almacenadas.
- Consulta de los resultados de calidad.
- Identificación de la materia prima utilizada en producción.
- Control de existencias por lote.
- Seguimiento de pedidos y entregas.
- Integración de la información de facturación.

### 19.3. Beneficios estratégicos

- Disponibilidad de información organizada para la toma de decisiones.
- Identificación de inconsistencias operativas.
- Fortalecimiento de la trazabilidad empresarial.
- Apoyo a los procesos de seguimiento y auditoría.
- Posibilidad de incorporar herramientas de análisis de datos.

Los beneficios corresponden a resultados esperados del diseño y deberán comprobarse mediante la implementación y evaluación del sistema.

## 20. Limitaciones y aspectos pendientes

El proyecto se encuentra en una etapa de diseño lógico y documentación académica.

Por lo tanto, se identifican las siguientes limitaciones:

| Código | Aspecto pendiente | Acción requerida |
|---|---|---|
| LP-01 | Validación de la asociación entre productores y fincas. | Confirmar cardinalidades y condiciones administrativas. |
| LP-02 | Capacidad de producción de las fincas. | Definir unidad de medida y periodo de referencia. |
| LP-03 | Capacidad de los centros de acopio. | Determinar si corresponde a un límite independiente o a la suma de los tanques. |
| LP-04 | Transferencias, pérdidas y retiros de leche. | Definir los movimientos necesarios para controlar los saldos. |
| LP-05 | Rangos de temperatura y aceptación de pruebas. | Establecer criterios técnicos y normativos aplicables. |
| LP-06 | Estado de aprobación de las pruebas. | Validar las dependencias funcionales adicionales. |
| LP-07 | Fecha de vencimiento de los lotes. | Confirmar las reglas de determinación del vencimiento. |
| LP-08 | Facturación por pedido. | Validar si se permiten varias facturas. |
| LP-09 | Líneas de facturación. | Validar la restricción UNIQUE(id_detalle). |
| LP-10 | Precios e impuestos. | Confirmar reglas comerciales, tributarias y de redondeo. |
| LP-11 | Catálogos de estados. | Estandarizar los valores permitidos. |
| LP-12 | Medición de oportunidad. | Incorporar mecanismos de auditoría temporal. |
| LP-13 | Implementación física. | Construir las tablas y restricciones en el sistema gestor. |
| LP-14 | Pruebas de integridad y calidad. | Ejecutar los casos de prueba documentados. |
| LP-15 | Medición de indicadores. | Evaluar conjuntos de datos representativos. |
| LP-16 | Coherencia documental. | Sincronizar las decisiones de normalización en los documentos relacionados. |

La identificación de estas limitaciones permite diferenciar las decisiones de diseño desarrolladas de aquellas que requieren validación adicional.

## 21. Resultados consolidados

| Elemento | Resultado |
|---|---|
| Entidades del modelo corregido | 23 |
| Relaciones del esquema relacional | 23 |
| Relaciones conceptuales documentadas | 26 |
| Claves primarias | 23 |
| Claves primarias simples | 20 |
| Claves primarias compuestas | 3 |
| Restricciones de clave foránea | 26 |
| Claves foráneas simples | 25 |
| Claves foráneas compuestas | 1 |
| Claves candidatas alternativas propuestas | 7 |
| Total de claves candidatas propuestas | 30 |
| Relaciones evaluadas en primera forma normal | 23 |
| Relaciones evaluadas en segunda forma normal | 23 |
| Relaciones evaluadas en tercera forma normal | 23 |
| Relaciones con condiciones específicas pendientes para 3FN | 3 |
| Criterios de dominio documentados | 23 |
| Controles semánticos propuestos | 27 |
| Operaciones con control transaccional | 8 |
| Dimensiones de calidad | 7 |
| Indicadores de calidad propuestos | 8 |
| Consultas SQL propuestas para calidad | 12 |
| Casos de prueba de integridad | 25 |
| Casos de prueba de calidad | 10 |
| Total de casos de prueba propuestos | 35 |
| Decisiones técnicas documentadas | 24 |
| Implementación física | Pendiente |
| Pruebas ejecutadas | Ninguna |

Los resultados corresponden al diseño lógico y a las propuestas documentadas durante el desarrollo académico.

## 22. Conclusiones

El desarrollo de la actividad TID-A2 permitió transformar el modelo entidad-relación de Lácteos del Valle S.A.S. en un esquema relacional conformado por 23 relaciones, organizadas de acuerdo con las necesidades de información identificadas.

El análisis de dependencias funcionales permitió establecer claves candidatas, identificar determinantes y reconocer posibles dependencias parciales y transitivas.

La aplicación de las formas normales permitió estructurar la información con el propósito de reducir redundancias y prevenir anomalías de inserción, actualización y eliminación.

La revisión de tercera forma normal permitió identificar una dependencia funcional problemática en detalle_factura, para la cual se propuso una restricción de unicidad adicional.

Los criterios de integridad y calidad complementan el diseño mediante restricciones, validaciones, controles transaccionales, indicadores y mecanismos de seguimiento.

La estructura propuesta facilita la integración de los procesos empresariales y fortalece la trazabilidad desde el origen de la materia prima hasta la comercialización de los productos terminados.

Como grupo, consideramos que el esquema relacional desarrollado constituye una base técnica para la futura implementación de un sistema integrado de gestión de datos.

Sin embargo, su cumplimiento definitivo deberá comprobarse mediante la validación de las reglas del negocio, la implementación física y la ejecución de pruebas.

## 23. Recomendaciones

- Validar las reglas del negocio con los responsables de los procesos empresariales.
- Mantener actualizada la documentación del proyecto.
- Confirmar las decisiones relacionadas con facturación y almacenamiento.
- Estandarizar los catálogos de estados y unidades de medida.
- Definir los criterios técnicos de aceptación de las pruebas de calidad.
- Implementar las restricciones de integridad en el sistema gestor.
- Ejecutar los casos de prueba documentados.
- Evaluar los indicadores de calidad sobre datos representativos.
- Incorporar mecanismos de auditoría y seguridad.
- Mantener el control de versiones de los cambios realizados.
- Revisar periódicamente las dependencias funcionales cuando se incorporen nuevas reglas del negocio.

## 24. Referencias

Bedoya Toro, P. A. (2026). *Proyecto integrador y Saber 1: Modelado y normalización de datos relacionales*. Institución Universitaria Antonio José Camacho.

Elmasri, R., & Navathe, S. B. (2016). *Fundamentals of database systems* (7th ed.). Pearson.

Silberschatz, A., Korth, H. F., & Sudarshan, S. (2020). *Database system concepts* (7th ed.). McGraw-Hill Education.

DAMA International. (2017). *DAMA-DMBOK: Data management body of knowledge* (2nd ed.). Technics Publications.

International Organization for Standardization. (2008). *ISO/IEC 25012:2008. Software engineering — Software product Quality Requirements and Evaluation (SQuaRE) — Data quality model*.

PostgreSQL Global Development Group. (s. f.). *PostgreSQL documentation*. https://www.postgresql.org/docs/

Grupo 5. (2026). *Documento de requerimientos – TID-A1, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Reglas de negocio – TID-A1 y TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Modelo entidad-relación corregido – TID-A1 y TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Esquema relacional – TID-A2*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Análisis de dependencias funcionales – TID-A2*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Análisis de anomalías y normalización – TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Criterios de integridad y calidad de los datos – TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

---

[Volver al inicio](../README.md) |
[Requerimientos](requerimientos.md) |
[Reglas de negocio](reglas-de-negocio.md) |
[Modelo entidad-relación](../modelado/modelo-entidad-relacion.md) |
[Esquema relacional](../modelado/esquema-relacional.md) |
[Dependencias funcionales](../modelado/dependencias-funcionales.md) |
[Normalización](../modelado/normalizacion.md) |
[Integridad y calidad](integridad-calidad.md) |
[Bitácora](../bitacora.md)
