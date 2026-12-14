
# Bitácora de trabajo – Proyecto integrador

## Lácteos del Valle S.A.S.

**Institución:** Institución Universitaria Antonio José Camacho  
**Programa:** Especialización en Gestión de Bases de Datos  
**Asignatura:** Modelado y Construcción de Bases de Datos Relacionales  
**Docente:** Paola Andrea Bedoya Toro  
**Grupo:** 5  
**Periodo académico:** 2026-2027
**Versión:** 1.3
**Última actualización:** 14 de diciembre de 2026
**Estado:** Implementación física de TID-A3 realizada en PostgreSQL, con scripts SQL y documentación publicados en GitHub. Pendiente de entrega académica.


### Integrantes

- Estefanía Garcés Mejía.
- María Catalina Dinas Mina.
- Handryk Ferney Riascos Mosquera.

---

## 1. Propósito de la bitácora

La presente bitácora tiene como finalidad documentar el desarrollo del proyecto integrador, registrando las actividades realizadas, los avances obtenidos, las decisiones de diseño, las dificultades identificadas, la retroalimentación docente y los aspectos pendientes de validación.

Este registro permitirá realizar un seguimiento continuo del proyecto y conservar la trazabilidad de las decisiones adoptadas durante cada etapa.

La versión 1.2 consolida las actividades correspondientes a TID-A1 y TID-A2, incluyendo el levantamiento de requerimientos, la corrección del modelo entidad-relación, la transformación al esquema relacional, el análisis de dependencias funcionales, la identificación de anomalías, la normalización hasta tercera forma normal y la definición de criterios de integridad y calidad.

Asimismo, registra las modificaciones realizadas sobre los documentos del repositorio para garantizar la correspondencia entre los diferentes entregables.

La bitácora diferencia las actividades documentales desarrolladas de las decisiones pendientes de aprobación y las pruebas que deberán ejecutarse durante la implementación física.

## 2. Información general de las actividades académicas

| Información | TID-A1 | TID-A2 |
|---|---|---|
| Código | TID-A1 | TID-A2 |
| Fecha de entrega | 4 de diciembre de 2026, sugerida | 11 de diciembre de 2026 |
| Fecha de inicio registrada | 30 de noviembre de 2026 | 7 de diciembre de 2026 |
| Fase | Levantamiento de requerimientos y modelado preliminar | Transformación y normalización del modelo relacional |
| Entregable principal | Modelo entidad-relación | Esquema relacional normalizado y justificación técnica |
| Herramientas | GitHub, Markdown y Mermaid | GitHub, Markdown, Mermaid y ejemplos SQL |
| Estado | Documentación corregida, pendiente de validación definitiva | Desarrollo documental consolidado, pendiente de revisión final y entrega |

## 3. Registro cronológico de actividades

### 3.1. Jornada del 30 de noviembre de 2026

**Actividad académica:** TID-A1.

**Objetivo:** Establecer los fundamentos conceptuales del proyecto mediante el levantamiento de requerimientos y la construcción del modelo entidad-relación preliminar.

| Código | Actividad | Resultado obtenido |
|---|---|---|
| ACT-01 | Análisis del contexto y la problemática empresarial. | Identificación de los procesos y necesidades de información. |
| ACT-02 | Identificación de actores. | Caracterización preliminar de 10 actores. |
| ACT-03 | Levantamiento de requerimientos. | Definición de 15 requerimientos funcionales y 10 no funcionales. |
| ACT-04 | Identificación de entidades y atributos. | Catálogo preliminar de 18 entidades. |
| ACT-05 | Definición de reglas de negocio. | Formulación de 18 reglas de negocio. |
| ACT-06 | Identificación de relaciones y cardinalidades. | Definición de 19 relaciones directas. |
| ACT-07 | Creación del repositorio GitHub. | Organización de la documentación y control de versiones. |
| ACT-08 | Elaboración del modelo entidad-relación. | Construcción del MER preliminar mediante Mermaid. |
| ACT-09 | Verificación de la visualización del modelo. | Visualización del diagrama preliminar en GitHub. |
| ACT-10 | Actualización de la bitácora. | Consolidación documental de los avances iniciales. |

**Resultado de la jornada:**

Se establecieron los fundamentos conceptuales para el diseño de una solución de gestión de datos integrada, orientada a las necesidades empresariales de Lácteos del Valle S.A.S.

### 3.2. Jornada del 7 de diciembre de 2026 – Correcciones de TID-A1

**Actividad académica:** Correcciones de TID-A1 y preparación de TID-A2.

**Objetivo:** Revisar y corregir la documentación del proyecto a partir de la retroalimentación docente, garantizando la coherencia entre los requerimientos, las reglas del negocio y el modelo entidad-relación.

| Código | Actividad | Resultado obtenido | Estado |
|---|---|---|---|
| ACT-11 | Revisión de la retroalimentación docente. | Identificación de las observaciones realizadas durante la socialización del grupo 5. | Completada |
| ACT-12 | Revisión del documento de requerimientos. | Identificación de ajustes necesarios en entidades, atributos y procesos. | Completada |
| ACT-13 | Actualización de requerimientos. | Consolidación de 18 requerimientos funcionales y 12 no funcionales. | Completada |
| ACT-14 | Actualización de reglas del negocio. | Documentación de 106 reglas del negocio y restricciones propuestas. | Completada |
| ACT-15 | Estandarización de la nomenclatura. | Adopción de snake_case para entidades y atributos. | Completada |
| ACT-16 | Corrección de la relación entre productores y fincas. | Incorporación de finca_productor y del atributo es_administrador. | Completada |
| ACT-17 | Corrección del almacenamiento de leche. | Incorporación de almacenamiento para distribuir una recepción entre varios tanques. | Completada |
| ACT-18 | Corrección de las pruebas de calidad. | Incorporación de tipo_prueba y clasificación de evaluaciones. | Completada |
| ACT-19 | Actualización del proceso de rechazo. | Incorporación del atributo motivo_rechazo. | Completada |
| ACT-20 | Corrección de la trazabilidad de producción. | Relación entre los registros de almacenamiento y los lotes de producción. | Completada |
| ACT-21 | Revisión de las rutas. | Diferenciación de rutas de recolección y distribución. | Completada |
| ACT-22 | Incorporación del proceso de facturación. | Creación conceptual de factura y detalle_factura. | Completada |
| ACT-23 | Actualización del modelo entidad-relación. | Consolidación de 23 entidades y 26 relaciones. | Completada |
| ACT-24 | Actualización del README.md. | Presentación de los resultados y planificación de TID-A2. | Completada |
| ACT-25 | Organización de los entregables de TID-A2. | Definición de los documentos previstos para el diseño relacional. | Completada |
| ACT-26 | Actualización de la bitácora. | Registro de las correcciones, decisiones y avances de la jornada. | Completada |

**Resultado de la jornada:**

Se actualizaron los documentos principales del proyecto, incorporando las observaciones docentes y fortaleciendo la representación de los procesos empresariales.

El modelo corregido constituyó la base para realizar la transformación al esquema relacional y el análisis de normalización correspondiente a TID-A2.

La validación definitiva de las reglas operativas y la verificación final de la visualización del modelo corregido permanecen pendientes.

### 3.3. Jornada del 7 de diciembre de 2026 – Desarrollo de TID-A2

**Actividad académica:** Transformación y normalización del modelo relacional.

**Objetivo:** Construir el esquema relacional a partir del modelo entidad-relación corregido, identificar las dependencias funcionales, analizar las anomalías y establecer criterios de normalización, integridad y calidad.

| Código | Actividad | Resultado obtenido | Estado |
|---|---|---|---|
| ACT-27 | Transformación del MER al esquema relacional. | Documentación de 23 relaciones con sus respectivos atributos. | Completada |
| ACT-28 | Definición de claves primarias y candidatas. | Identificación de 23 claves primarias y consolidación de 30 claves candidatas propuestas. | Completada |
| ACT-29 | Definición de claves foráneas. | Identificación de 26 restricciones de clave foránea. | Completada |
| ACT-30 | Análisis de dependencias funcionales. | Identificación de determinantes, dependencias simples, compuestas y posibles dependencias transitivas. | Completada |
| ACT-31 | Análisis de anomalías de inserción. | Documentación de ejemplos ilustrativos en los procesos empresariales. | Completada |
| ACT-32 | Análisis de anomalías de actualización. | Identificación de posibles inconsistencias derivadas de la redundancia. | Completada |
| ACT-33 | Análisis de anomalías de eliminación. | Identificación de posibles pérdidas involuntarias de información. | Completada |
| ACT-34 | Aplicación de primera forma normal. | Evaluación de la atomicidad de los atributos de las 23 relaciones. | Completada documentalmente |
| ACT-35 | Aplicación de segunda forma normal. | Evaluación de las dependencias parciales respecto de las claves candidatas. | Completada bajo las dependencias identificadas |
| ACT-36 | Evaluación de tercera forma normal. | Identificación de relaciones compatibles y condiciones pendientes de validación. | Completada bajo condiciones documentadas |
| ACT-37 | Definición de criterios de integridad. | Documentación de restricciones y 25 pruebas propuestas de integridad. | Completada |
| ACT-38 | Definición de criterios de calidad. | Definición de siete dimensiones, ocho indicadores y diez pruebas propuestas de calidad. | Completada |
| ACT-39 | Elaboración de la justificación técnica. | Fundamentación de las decisiones adoptadas durante el diseño relacional. | Completada |

**Resultado de la jornada:**

Se desarrollaron los documentos correspondientes al esquema relacional, las dependencias funcionales, el análisis de anomalías, la normalización, los criterios de integridad y calidad y la justificación técnica.

Durante el análisis de tercera forma normal se identificó la necesidad de establecer una restricción adicional de unicidad en detalle_factura.

Esta modificación permitió consolidar una propuesta de siete claves candidatas alternativas y actualizar las cardinalidades relacionadas con la facturación.

### 3.4. Jornada del 7 de diciembre de 2026 – Consolidación documental

**Objetivo:** Mantener la correspondencia entre los documentos desarrollados durante TID-A1 y TID-A2.

| Código | Actividad | Resultado obtenido | Estado |
|---|---|---|---|
| ACT-40 | Revisión integral de los entregables. | Revisión progresiva de los documentos y actualización de restricciones. | En proceso de verificación final |
| ACT-41 | Actualización final del README y la bitácora. | Consolidación de los resultados, actividades y decisiones de TID-A2. | Completada al guardar esta versión |
| ACT-42 | Actualización del esquema relacional. | Incorporación de la restricción propuesta de unicidad en detalle_factura.id_detalle. | Completada |
| ACT-43 | Actualización de dependencias funcionales. | Consolidación de las siete claves candidatas alternativas y las condiciones de normalización. | Completada |
| ACT-44 | Actualización de las reglas del negocio. | Ampliación de 106 a 118 reglas documentadas. | Completada |
| ACT-45 | Actualización del modelo entidad-relación. | Actualización de la cardinalidad entre detalle_pedido y detalle_factura. | Completada |
| ACT-46 | Actualización del README a versión 1.2. | Consolidación de los resultados y enlaces a los entregables. | Completada |
| ACT-47 | Actualización de la bitácora a versión 1.2. | Registro consolidado de actividades, decisiones y resultados. | Completada al guardar esta versión |
| ACT-48 | Verificación de enlaces y diagramas Mermaid. | Comprobación de la navegación y visualización de los documentos. | Pendiente |
| ACT-49 | Verificación de coherencia entre los entregables. | Confirmación de la correspondencia de atributos, claves, cardinalidades y restricciones. | Pendiente |
| ACT-50 | Entrega académica de TID-A2. | Presentación de los entregables solicitados. | Pendiente |

**Resultado de la consolidación:**

Se actualizaron los documentos principales del proyecto para incorporar las decisiones derivadas del análisis de normalización.

El repositorio cuenta con la documentación correspondiente a las actividades TID-A1 y TID-A2, según los avances registrados durante la jornada.

La revisión final deberá comprobar la visualización de los diagramas, la navegación entre los archivos y la correspondencia de las restricciones documentadas.

### 3.5. Flujo de actividades desarrolladas

```mermaid
flowchart TD
    A[Levantamiento de requerimientos] --> B[Reglas del negocio]
    B --> C[Modelo entidad relacion preliminar]
    C --> D[Retroalimentacion docente]
    D --> E[Correccion del modelo]
    E --> F[Esquema relacional]
    F --> G[Dependencias funcionales]
    G --> H[Analisis de anomalias]
    H --> I[Normalizacion hasta 3FN]
    I --> J[Criterios de integridad]
    J --> K[Criterios de calidad]
    K --> L[Justificacion tecnica]
    L --> M[Consolidacion documental]
    M --> N[Verificacion final]
    N --> O[Entrega academica]
```

*Figura 1. Secuencia de actividades del proyecto integrador. Elaboración propia.*

## 4. Retroalimentación docente

La revisión de las observaciones se fundamenta en la socialización del grupo 5, correspondiente al intervalo comprendido entre los minutos 00:41:26 y 01:03:58 de la sesión de clase.

| Código | Observación identificada | Acción correctiva | Estado |
|---|---|---|---|
| RD-01 | Estandarizar los nombres de las entidades y atributos. | Adopción de la convención snake_case. | Aplicada |
| RD-02 | Diferenciar los productores de los responsables de administrar las fincas. | Incorporación de finca_productor y es_administrador. | Aplicada |
| RD-03 | Identificar adecuadamente el origen de la leche. | Asociación de la recepción con la finca y el productor. | Aplicada |
| RD-04 | Permitir que una recepción de leche se distribuya entre varios tanques. | Incorporación de la entidad almacenamiento. | Aplicada |
| RD-05 | Clasificar las pruebas de calidad. | Incorporación de tipo_prueba. | Aplicada |
| RD-06 | Diferenciar las pruebas fisicoquímicas y microbiológicas. | Incorporación del atributo categoria en tipo_prueba. | Aplicada |
| RD-07 | Registrar las causas del rechazo de la materia prima. | Incorporación de motivo_rechazo. | Aplicada |
| RD-08 | Representar la posibilidad de generar varios lotes a partir de una recepción. | Actualización de detalle_lote y su relación con almacenamiento. | Aplicada |
| RD-09 | Diferenciar las rutas de recolección y distribución. | Documentación de los tipos de ruta y sus restricciones. | Aplicada |
| RD-10 | Incorporar el proceso de facturación. | Creación conceptual de factura y detalle_factura. | Aplicada |
| RD-11 | Mejorar los verbos utilizados en las relaciones. | Actualización de los nombres de las relaciones del MER. | Aplicada |
| RD-12 | Justificar las reglas y decisiones de diseño. | Ampliación de los documentos de requerimientos, reglas de negocio y modelo entidad-relación. | Aplicada |

El estado Aplicada indica que la observación fue incorporada documentalmente. No implica que la docente haya aprobado formalmente la solución propuesta.

### 4.1. Seguimiento de las correcciones durante TID-A2

| Componente | Corrección conservada | Aplicación en el esquema relacional |
|---|---|---|
| Productores y fincas | Entidad finca_productor. | Clave primaria compuesta y relación de origen. |
| Recepción | Identificación de finca y productor. | Clave foránea compuesta hacia finca_productor. |
| Almacenamiento | Distribución entre varios tanques. | Relación independiente con claves foráneas hacia recepción y tanque. |
| Calidad | Separación de tipos y resultados. | Relaciones tipo_prueba y prueba_calidad. |
| Rechazo | Registro del motivo de rechazo. | Restricción de obligatoriedad condicionada al estado. |
| Producción | Trazabilidad mediante almacenamiento. | Clave primaria compuesta de detalle_lote. |
| Rutas | Diferenciación entre recolección y distribución. | Restricciones de dominio y validaciones semánticas. |
| Facturación | Incorporación de factura y detalle_factura. | Claves foráneas, restricciones de unicidad y cardinalidades propuestas. |
| Nomenclatura | Convención snake_case. | Correspondencia entre los nombres del MER y del esquema relacional. |

### 4.2. Ajustes derivados del análisis de TID-A2

Las siguientes modificaciones corresponden al análisis realizado durante la actividad TID-A2 y no constituyen nuevas observaciones directas de la docente.

| Código | Ajuste identificado | Acción realizada |
|---|---|---|
| AJ-01 | Necesidad de identificar todas las claves candidatas. | Consolidación de claves primarias y alternativas. |
| AJ-02 | Posible dependencia funcional en detalle_factura. | Propuesta de unicidad sobre id_detalle. |
| AJ-03 | Necesidad de actualizar las cardinalidades de facturación. | Modificación de la relación entre detalle_pedido y detalle_factura. |
| AJ-04 | Necesidad de documentar restricciones compuestas. | Identificación de claves primarias y foráneas compuestas. |
| AJ-05 | Posibles dependencias semánticas adicionales. | Registro de condiciones pendientes de validación. |
| AJ-06 | Necesidad de prevenir inconsistencias operativas. | Definición de restricciones de integridad y controles transaccionales. |
| AJ-07 | Necesidad de establecer criterios medibles de calidad. | Definición de dimensiones, indicadores y metas propuestas. |
| AJ-08 | Necesidad de fundamentar las decisiones de diseño. | Elaboración de la justificación técnica. |
| AJ-09 | Necesidad de mantener la coherencia documental. | Actualización del MER, esquema relacional, reglas, README y bitácora. |

## 5. Control de cambios

### 5.1. Comparación entre etapas

| Elemento | Diseño inicial | Corrección TID-A1 | Consolidación TID-A2 |
|---|---:|---:|---:|
| Requerimientos funcionales | 15 | 18 | 18 |
| Requerimientos no funcionales | 10 | 12 | 12 |
| Entidades | 18 | 23 | 23 |
| Relaciones directas | 19 | 26 | 26 |
| Reglas del negocio | 18 | 106 | 118 |
| Claves primarias | No consolidado | Identificadas | 23 |
| Claves foráneas | No consolidado | Identificadas | 26 |
| Claves candidatas alternativas propuestas | No consolidado | No consolidado | 7 |
| Total de claves candidatas propuestas | No consolidado | No consolidado | 30 |
| Formas normales analizadas | No desarrollado | Pendiente | 3 |
| Dimensiones de calidad | No desarrollado | Pendiente | 7 |
| Indicadores de calidad | No desarrollado | Pendiente | 8 |
| Pruebas de integridad y calidad propuestas | No desarrollado | Pendiente | 35 |

### 5.2. Entidades incorporadas

| Entidad | Finalidad |
|---|---|
| finca_productor | Representar la asociación entre productores y fincas e identificar al administrador. |
| almacenamiento | Registrar la distribución de las recepciones de leche entre tanques. |
| tipo_prueba | Clasificar las pruebas de calidad y sus unidades de medida. |
| factura | Registrar la información general de facturación. |
| detalle_factura | Registrar las cantidades, precios e impuestos facturados. |

Las cinco entidades incorporadas durante las correcciones de TID-A1 se conservan en el esquema relacional de TID-A2.

### 5.3. Documentos actualizados durante las correcciones de TID-A1

| Documento | Versión | Descripción del cambio |
|---|---|---|
| requerimientos.md | 1.1 | Actualización de requerimientos, entidades y atributos. |
| reglas-de-negocio.md | 1.1 | Ampliación de reglas, restricciones y cardinalidades. |
| modelo-entidad-relacion.md | 1.1 | Corrección del MER mediante Mermaid. |
| README.md | 1.1 | Actualización de la presentación y planificación de TID-A2. |
| bitacora.md | 1.1 | Registro de actividades, retroalimentación y decisiones. |

### 5.4. Documentos desarrollados durante TID-A2

| Documento | Versión | Descripción del cambio |
|---|---|---|
| esquema-relacional.md | 1.1 | Transformación del MER y actualización de las restricciones de unicidad. |
| dependencias-funcionales.md | 1.1 | Análisis de dependencias funcionales y claves candidatas. |
| normalizacion.md | 1.1 | Análisis de anomalías y evaluación de las tres primeras formas normales. |
| integridad-calidad.md | 1.1 | Definición de restricciones, dimensiones, indicadores y pruebas propuestas. |
| justificacion-tecnica.md | 1.0 | Fundamentación de las decisiones del diseño relacional. |

### 5.5. Documentos actualizados durante la consolidación

| Documento | Versión anterior | Versión actual | Modificación principal |
|---|---|---|---|
| reglas-de-negocio.md | 1.1 | 1.2 | Ampliación de 106 a 118 reglas del negocio. |
| modelo-entidad-relacion.md | 1.1 | 1.2 | Actualización de cardinalidades y claves candidatas. |
| README.md | 1.1 | 1.2 | Consolidación de resultados y navegación documental. |
| bitacora.md | 1.1 | 1.2 | Registro consolidado de actividades y decisiones. |

### 5.6. Cambios derivados de la normalización

| Elemento | Propuesta anterior | Propuesta actual |
|---|---|---|
| Entidades | 23 | 23 |
| Relaciones directas | 26 | 26 |
| Asociaciones de muchos a muchos | 7 | 6 |
| Relaciones directas de uno a muchos | 25 | 24 |
| Relaciones directas de uno a uno opcionales | 1 | 2 |
| Claves candidatas alternativas | 6 | 7 |
| Total de claves candidatas | 29 | 30 |
| detalle_factura.id_detalle | Clave foránea | Clave foránea obligatoria con unicidad propuesta |
| detalle_pedido y detalle_factura | 1:N | 1:0..1 |

La actualización conserva las entidades y modifica las restricciones necesarias para mantener la correspondencia con el análisis de tercera forma normal.

La restricción de unicidad sobre detalle_factura.id_detalle permanece pendiente de validación de las reglas comerciales.

### 5.7. Historial de versiones de la bitácora

| Versión | Fecha | Descripción |
|---|---|---|
| 1.0 | 30 de noviembre de 2026 | Registro inicial de las actividades de levantamiento de requerimientos y modelado preliminar. |
| 1.1 | 7 de diciembre de 2026 | Registro de la retroalimentación docente, correcciones del modelo y planificación de TID-A2. |
| 1.2 | 7 de diciembre de 2026 | Consolidación de las actividades de transformación relacional, dependencias funcionales, normalización, integridad, calidad y justificación técnica. |

## 6. Control de tiempos

### 6.1. Actividad TID-A1

| Actividad | Tiempo estimado | Tiempo real |
|---|---:|---|
| Análisis del contexto empresarial | 30 minutos | Pendiente de registrar |
| Identificación de actores y necesidades | 30 minutos | Pendiente de registrar |
| Levantamiento de requerimientos | 40 minutos | Pendiente de registrar |
| Identificación de entidades y atributos | 40 minutos | Pendiente de registrar |
| Definición de relaciones y reglas de negocio | 30 minutos | Pendiente de registrar |
| Elaboración del MER y actualización de bitácora | 40 minutos | Pendiente de registrar |
| Total | 210 minutos | Pendiente de consolidar |

### 6.2. Jornada de correcciones del 7 de diciembre de 2026

| Actividad | Tiempo real |
|---|---|
| Revisión de la retroalimentación docente | Pendiente de registrar |
| Actualización de requerimientos | Pendiente de registrar |
| Actualización de reglas del negocio | Pendiente de registrar |
| Corrección del modelo entidad-relación | Pendiente de registrar |
| Actualización del README | Pendiente de registrar |
| Actualización de la bitácora | Pendiente de registrar |
| Total | Pendiente de consolidar |

### 6.3. Actividad TID-A2

| Actividad | Fecha registrada | Tiempo real |
|---|---|---|
| Transformación al esquema relacional | 7 de diciembre de 2026 | Pendiente de registrar |
| Identificación de claves | 7 de diciembre de 2026 | Pendiente de registrar |
| Análisis de dependencias funcionales | 7 de diciembre de 2026 | Pendiente de registrar |
| Análisis de anomalías | 7 de diciembre de 2026 | Pendiente de registrar |
| Evaluación de primera forma normal | 7 de diciembre de 2026 | Pendiente de registrar |
| Evaluación de segunda forma normal | 7 de diciembre de 2026 | Pendiente de registrar |
| Evaluación de tercera forma normal | 7 de diciembre de 2026 | Pendiente de registrar |
| Definición de criterios de integridad | 7 de diciembre de 2026 | Pendiente de registrar |
| Definición de criterios de calidad | 7 de diciembre de 2026 | Pendiente de registrar |
| Elaboración de la justificación técnica | 7 de diciembre de 2026 | Pendiente de registrar |
| Consolidación documental | 7 de diciembre de 2026 | Pendiente de registrar |
| Verificación final | Pendiente | Pendiente |
| Total | | Pendiente de consolidar |

### 6.4. Consideraciones sobre el registro de tiempos

Los tiempos estimados corresponden a la planificación inicial de TID-A1.

Los tiempos reales deberán registrarse a partir de la información proporcionada por los integrantes del grupo.

Las fechas de actualización documental permiten identificar las jornadas de trabajo, pero no constituyen evidencia suficiente para determinar la duración efectiva de cada actividad.

No se asignan tiempos reales sin contar con evidencias suficientes.

## 7. Decisiones de diseño

### 7.1. Decisiones iniciales

| Código | Decisión | Justificación |
|---|---|---|
| DD-01 | Utilizar GitHub como repositorio del proyecto. | Facilitar la organización, documentación y control de versiones. |
| DD-02 | Utilizar Markdown para la documentación. | Facilitar la lectura, actualización y consulta de los documentos. |
| DD-03 | Utilizar Mermaid para el modelo entidad-relación. | Representar gráficamente las entidades y sus relaciones mediante código editable. |
| DD-04 | Incorporar entidades asociativas. | Representar las relaciones de muchos a muchos. |
| DD-05 | Identificar llaves primarias y foráneas. | Establecer los fundamentos de la integridad de los datos. |
| DD-06 | Conservar la relación entre lote, tanque y fecha de recepción. | Facilitar la trazabilidad y la futura integración con datos de monitoreo. |
| DD-07 | Diferenciar los hechos de los supuestos. | Evitar establecer como definitivas reglas que requieren validación. |

### 7.2. Decisiones incorporadas durante las correcciones de TID-A1

| Código | Decisión | Justificación | Estado |
|---|---|---|---|
| DD-08 | Adoptar la convención snake_case. | Mantener una nomenclatura uniforme. | Adoptada |
| DD-09 | Incorporar finca_productor. | Diferenciar la asociación de productores y la administración de fincas. | Incorporada al modelo |
| DD-10 | Utilizar una llave foránea compuesta para identificar el origen de la leche. | Garantizar que el productor esté asociado a la finca registrada. | Incorporada al modelo |
| DD-11 | Separar la recepción del almacenamiento. | Permitir distribuir la leche entre varios tanques. | Incorporada al modelo |
| DD-12 | Registrar fechas de ingreso y salida del almacenamiento. | Facilitar la trazabilidad temporal y la integración con sensores. | Incorporada al modelo |
| DD-13 | Separar los tipos de prueba de sus resultados. | Evitar la repetición de categorías y unidades de medida. | Incorporada al modelo |
| DD-14 | Registrar el motivo de rechazo. | Conservar evidencia de las causas de rechazo de la materia prima. | Incorporada al modelo |
| DD-15 | Relacionar detalle_lote con almacenamiento. | Identificar la procedencia de la leche utilizada en producción. | Incorporada al modelo |
| DD-16 | Diferenciar las rutas mediante tipo_ruta. | Evitar asociaciones incorrectas entre procesos de transporte. | Incorporada al modelo |
| DD-17 | Incorporar factura y detalle_factura. | Representar el proceso de facturación de los pedidos. | Incorporada al modelo |
| DD-18 | Permitir varios productores por finca y varias fincas por productor. | Representar diferentes asociaciones productivas. | Pendiente de validación |
| DD-19 | Establecer un único administrador por finca. | Identificar al responsable administrativo. | Pendiente de validación |
| DD-20 | Permitir que un lote utilice leche de varios registros de almacenamiento. | Representar diferentes orígenes de materia prima. | Pendiente de validación |
| DD-21 | Permitir varias ubicaciones de inventario por lote. | Representar existencias distribuidas. | Pendiente de validación |
| DD-22 | Permitir entregas parciales de pedidos. | Representar entregas realizadas en diferentes momentos. | Pendiente de validación |
| DD-23 | Establecer como máximo una factura por pedido. | Simplificar inicialmente el proceso de facturación. | Pendiente de validación |
| DD-24 | Calcular los valores totales de facturación a partir de sus detalles. | Evitar redundancias y posibles inconsistencias. | Propuesta de diseño |
| DD-25 | Normalizar el esquema relacional hasta tercera forma normal. | Reducir redundancias y prevenir anomalías de los datos. | Desarrollada bajo condiciones documentadas |

### 7.3. Decisiones incorporadas durante TID-A2

| Código | Decisión | Justificación | Estado |
|---|---|---|---|
| DD-26 | Transformar las 23 entidades en relaciones. | Establecer la estructura lógica de la base de datos. | Documentada |
| DD-27 | Utilizar claves primarias simples y compuestas. | Garantizar la identificación única de los registros. | Documentada |
| DD-28 | Identificar claves candidatas alternativas. | Reconocer atributos o combinaciones que garantizan unicidad. | Documentada |
| DD-29 | Establecer dominios y tipos de datos. | Facilitar la validación y consistencia de los atributos. | Propuesta de diseño |
| DD-30 | Utilizar tipos NUMERIC para cantidades y valores monetarios. | Evitar errores de representación asociados a valores aproximados. | Propuesta de diseño |
| DD-31 | Analizar dependencias funcionales. | Identificar posibles redundancias y dependencias parciales o transitivas. | Documentada |
| DD-32 | Evaluar las tres primeras formas normales. | Fundamentar la organización de las relaciones. | Documentada bajo condiciones |
| DD-33 | Establecer unicidad sobre detalle_factura.id_detalle. | Convertir el atributo en una clave candidata alternativa. | Pendiente de validación comercial |
| DD-34 | Establecer unicidad sobre inventario.id_lote y ubicacion. | Evitar registros duplicados de existencias por lote y ubicación. | Propuesta de diseño |
| DD-35 | Conservar el estado de aprobación como resultado histórico. | Representar las decisiones de calidad registradas en cada evaluación. | Pendiente de validación semántica |
| DD-36 | Conservar la fecha de vencimiento por lote. | Representar las características particulares de cada lote. | Pendiente de validación semántica |
| DD-37 | Conservar el precio unitario facturado como información histórica. | Representar las condiciones comerciales registradas al facturar. | Pendiente de validación comercial |
| DD-38 | Definir restricciones de integridad de entidad, referencial y de dominio. | Prevenir registros inválidos e inconsistencias. | Documentada |
| DD-39 | Definir controles semánticos y transaccionales. | Garantizar el cumplimiento de reglas que involucran varias relaciones. | Pendiente de implementación |
| DD-40 | Establecer siete dimensiones de calidad. | Definir criterios para evaluar la información empresarial. | Documentada |
| DD-41 | Establecer ocho indicadores de calidad. | Facilitar la medición futura del cumplimiento de los criterios. | Propuesta de diseño |
| DD-42 | Diseñar 35 pruebas de integridad y calidad. | Preparar la validación futura del esquema. | Pendiente de ejecución |
| DD-43 | Proponer PostgreSQL como gestor relacional. | Aprovechar sus mecanismos de integridad y gestión transaccional. | Propuesta tecnológica |
| DD-44 | Proponer MongoDB para información de monitoreo. | Facilitar el almacenamiento de datos no relacionales. | Propuesta tecnológica |
| DD-45 | Mantener la implementación física como etapa posterior. | Completar previamente la validación del diseño lógico. | Planificación |
| DD-46 | Mantener la correspondencia entre los documentos del repositorio. | Facilitar la revisión y trazabilidad de las decisiones. | En verificación final |

### 7.4. Decisión técnica relacionada con la facturación

Durante el análisis de dependencias funcionales se identificó la siguiente dependencia:

```text
id_detalle → id_factura
```

Esta dependencia se presenta bajo las siguientes condiciones:

- Cada detalle pertenece a un único pedido.
- Cada pedido puede generar como máximo una factura.
- Los detalles facturados corresponden al pedido asociado a la factura.

Para resolver la posible inconsistencia de tercera forma normal se propone incorporar la siguiente restricción:

```sql
UNIQUE (id_detalle)
```

El atributo id_detalle deberá conservar su condición de obligatoriedad y de clave foránea.

La nueva cardinalidad propuesta es:

```text
detalle_pedido 1:0..1 detalle_factura
```

Esta modificación convierte id_detalle en una clave candidata alternativa de detalle_factura.

La propuesta se encuentra documentada en la regla RN-107.

Su aprobación definitiva dependerá de la validación de los procesos comerciales y de facturación.

### 7.5. Trazabilidad de la decisión

| Documento | Modificación relacionada |
|---|---|
| dependencias-funcionales.md | Identificación de la dependencia funcional y clave candidata alternativa. |
| normalizacion.md | Justificación de la modificación para tercera forma normal. |
| esquema-relacional.md | Incorporación de la restricción de unicidad propuesta. |
| reglas-de-negocio.md | Incorporación de la regla RN-107. |
| modelo-entidad-relacion.md | Actualización de la cardinalidad y representación de UK. |
| integridad-calidad.md | Definición de restricciones y pruebas relacionadas. |
| justificacion-tecnica.md | Fundamentación de la decisión de diseño. |
| README.md | Consolidación de los resultados del análisis. |
| bitacora.md | Registro de la decisión y su estado de validación. |

## 8. Dificultades identificadas

### 8.1. Dificultades iniciales y correcciones de TID-A1

| Código | Dificultad | Acción realizada | Estado |
|---|---|---|---|
| DI-01 | Información limitada sobre las reglas operativas de la empresa. | Documentación de supuestos y preguntas de validación. | Pendiente de validación |
| DI-02 | Ausencia de métricas específicas de rendimiento y disponibilidad. | Identificación de requerimientos no funcionales preliminares. | Pendiente de definición |
| DI-03 | Complejidad de las relaciones entre recepciones, lotes y pedidos. | Incorporación y actualización de entidades asociativas. | Abordada documentalmente |
| DI-04 | Demora inicial en la visualización del diagrama Mermaid. | Verificación de la carga del diagrama preliminar en GitHub. | Resuelta en la versión inicial |
| DI-05 | Limitación del modelo inicial para distribuir leche entre varios tanques. | Incorporación de almacenamiento. | Corregida en el modelo |
| DI-06 | Ausencia del proceso de facturación. | Incorporación de factura y detalle_factura. | Corregida en el modelo |
| DI-07 | Repetición de información en las pruebas de calidad. | Incorporación de tipo_prueba. | Abordada en el diseño |
| DI-08 | Dificultad para diferenciar productores y administradores. | Incorporación de finca_productor. | Abordada en el diseño |
| DI-09 | Restricciones que no pueden representarse completamente mediante Mermaid. | Documentación de reglas complementarias de integridad. | Pendiente de implementación |
| DI-10 | Falta de definición sobre movimientos, pérdidas y salidas parciales de leche. | Registro de aspectos pendientes de validación. | Pendiente |
| DI-11 | Necesidad de comprobar la normalización de las relaciones. | Desarrollo del análisis de dependencias funcionales y formas normales. | Abordada bajo condiciones documentadas |
| DI-12 | Necesidad de verificar el diagrama corregido. | Programación de una revisión final de la visualización en GitHub. | Pendiente |

### 8.2. Dificultades identificadas durante TID-A2

| Código | Dificultad | Acción realizada | Estado |
|---|---|---|---|
| DI-13 | Identificación de claves candidatas adicionales. | Análisis de restricciones de unicidad y obligatoriedad. | Abordada documentalmente |
| DI-14 | Posible dependencia transitiva en detalle_factura. | Propuesta de unicidad sobre id_detalle. | Pendiente de validación comercial |
| DI-15 | Posible dependencia entre tipo de prueba, resultado y aprobación. | Conservación provisional del resultado histórico y registro de la condición pendiente. | Pendiente de validación |
| DI-16 | Posible dependencia de la fecha de vencimiento respecto del producto y la fecha de producción. | Conservación provisional de la fecha de vencimiento por lote. | Pendiente de validación |
| DI-17 | Incertidumbre sobre la capacidad total de los centros de acopio. | Documentación de la posibilidad de que sea un límite independiente o un valor derivado. | Pendiente de validación |
| DI-18 | Necesidad de controlar cantidades distribuidas, utilizadas y entregadas. | Definición de restricciones semánticas y controles transaccionales. | Pendiente de implementación |
| DI-19 | Ausencia de una base de datos física para ejecutar pruebas. | Elaboración de pruebas y consultas ilustrativas. | Pendiente de implementación |
| DI-20 | Ausencia de datos reales para medir indicadores de calidad. | Definición de metas y ejemplos simulados. | Pendiente de medición |
| DI-21 | Necesidad de sincronizar las restricciones entre varios documentos. | Actualización del esquema, dependencias, reglas, MER y README. | Pendiente de verificación final |
| DI-22 | Necesidad de comprobar la navegación y visualización de los documentos. | Incorporación de enlaces relativos y planificación de revisión en GitHub. | Pendiente |

### 8.3. Riesgos asociados al diseño

| Código | Riesgo | Posible consecuencia | Acción propuesta |
|---|---|---|---|
| RG-01 | Reglas comerciales sin validación definitiva. | Restricciones incompatibles con los procesos reales. | Revisar los supuestos con el grupo y la docente. |
| RG-02 | Dependencias funcionales incompletas. | Necesidad de ajustes adicionales de normalización. | Validar las dependencias semánticas pendientes. |
| RG-03 | Falta de controles transaccionales. | Inconsistencias en inventarios y cantidades. | Implementar restricciones y transacciones. |
| RG-04 | Diferencias entre documentos. | Interpretaciones incorrectas del diseño. | Realizar una revisión integral del repositorio. |
| RG-05 | Diagramas que no se visualicen correctamente. | Dificultad para consultar el modelo. | Verificar la sintaxis Mermaid en GitHub. |
| RG-06 | Ausencia de pruebas ejecutadas. | Imposibilidad de comprobar el funcionamiento efectivo. | Ejecutar las pruebas durante la implementación. |
| RG-07 | Ausencia de datos de referencia. | Imposibilidad de medir la exactitud real. | Definir fuentes y procedimientos de validación. |

## 9. Evidencias y entregables

### 9.1. Documentos del repositorio

| Entregable | Ubicación | Versión |
|---|---|---|
| Presentación del proyecto | [README.md](README.md) | 1.2 |
| Documento de requerimientos | [requerimientos.md](documentacion/requerimientos.md) | 1.1 |
| Reglas de negocio y cardinalidades | [reglas-de-negocio.md](documentacion/reglas-de-negocio.md) | 1.2 |
| Modelo entidad-relación corregido | [modelo-entidad-relacion.md](modelado/modelo-entidad-relacion.md) | 1.2 |
| Esquema relacional | [esquema-relacional.md](modelado/esquema-relacional.md) | 1.1 |
| Dependencias funcionales | [dependencias-funcionales.md](modelado/dependencias-funcionales.md) | 1.1 |
| Anomalías y normalización | [normalizacion.md](modelado/normalizacion.md) | 1.1 |
| Integridad y calidad | [integridad-calidad.md](documentacion/integridad-calidad.md) | 1.1 |
| Justificación técnica | [justificacion-tecnica.md](documentacion/justificacion-tecnica.md) | 1.0 |
| Bitácora de trabajo | [bitacora.md](bitacora.md) | 1.2 |

### 9.2. Evidencias del control de versiones

El repositorio de GitHub conserva el historial de modificaciones realizadas sobre los documentos del proyecto.

Las actualizaciones efectuadas durante la jornada del 7 de diciembre de 2026 corresponden a:

- Corrección del documento de requerimientos.
- Actualización de las reglas del negocio y cardinalidades.
- Corrección del modelo entidad-relación.
- Actualización del README y planificación de TID-A2.
- Transformación al esquema relacional.
- Elaboración del análisis de dependencias funcionales.
- Elaboración del análisis de anomalías.
- Documentación de la normalización hasta tercera forma normal.
- Definición de criterios de integridad.
- Definición de criterios de calidad.
- Elaboración de la justificación técnica.
- Actualización de las restricciones de unicidad propuestas.
- Consolidación del README y la bitácora.

Los identificadores de los commits deberán consultarse directamente en el historial del repositorio.

No se incorporan identificadores de commits que no hayan sido verificados.

### 9.3. Repositorio del proyecto

**Plataforma:** GitHub.

**Repositorio:** Lacteos_Del_Valle.

**Rama principal:** main.

**Dirección:**

https://github.com/Estefania0107/Lacteos_Del_Valle

### 9.4. Evidencias adicionales pendientes de verificación

| Código | Evidencia | Estado |
|---|---|---|
| EV-01 | Visualización de la estructura del repositorio. | Pendiente de revisión final |
| EV-02 | Historial de commits de los documentos. | Pendiente de verificación |
| EV-03 | Visualización del modelo entidad-relación actualizado. | Pendiente de verificación |
| EV-04 | Visualización de los diagramas de trazabilidad. | Pendiente de verificación |
| EV-05 | Navegación mediante enlaces relativos. | Pendiente de verificación |
| EV-06 | Correspondencia entre versiones documentales. | Pendiente de verificación final |
| EV-07 | Evidencia de entrega académica. | Pendiente |
| EV-08 | Resultados de pruebas sobre la base de datos física. | Etapa posterior |

## 10. Seguimiento de la actividad TID-A2

**Fecha de entrega:** 11 de diciembre de 2026.

**Objetivo:** Transformar el modelo entidad-relación corregido en un esquema relacional normalizado, analizando las dependencias funcionales, las anomalías de los datos y los criterios de integridad y calidad.

### 10.1. Seguimiento de las actividades planificadas

| Código | Actividad prevista | Resultado obtenido | Estado |
|---|---|---|---|
| ACT-27 | Transformación del MER al esquema relacional. | 23 relaciones documentadas. | Completada |
| ACT-28 | Definición de claves primarias y candidatas. | 23 claves primarias y 30 claves candidatas propuestas. | Completada |
| ACT-29 | Definición de claves foráneas. | 26 restricciones de clave foránea. | Completada |
| ACT-30 | Análisis de dependencias funcionales. | Análisis de las 23 relaciones. | Completada |
| ACT-31 | Análisis de anomalías de inserción. | Ejemplos documentados. | Completada |
| ACT-32 | Análisis de anomalías de actualización. | Ejemplos documentados. | Completada |
| ACT-33 | Análisis de anomalías de eliminación. | Ejemplos documentados. | Completada |
| ACT-34 | Aplicación de primera forma normal. | Evaluación de la atomicidad de los atributos. | Completada documentalmente |
| ACT-35 | Aplicación de segunda forma normal. | Evaluación de dependencias parciales. | Completada bajo las dependencias identificadas |
| ACT-36 | Evaluación de tercera forma normal. | Identificación de condiciones de cumplimiento y validaciones pendientes. | Completada bajo condiciones |
| ACT-37 | Definición de criterios de integridad. | Restricciones y 25 pruebas propuestas. | Completada |
| ACT-38 | Definición de criterios de calidad. | Siete dimensiones, ocho indicadores y diez pruebas propuestas. | Completada |
| ACT-39 | Elaboración de la justificación técnica. | Documento técnico desarrollado. | Completada |
| ACT-40 | Revisión integral de los entregables. | Actualización progresiva de los documentos. | En verificación final |
| ACT-41 | Actualización final del README y la bitácora. | Consolidación de los resultados. | Completada al guardar esta versión |

### 10.2. Matriz de cumplimiento académico

| Requerimiento de TID-A2 | Evidencia | Estado |
|---|---|---|
| Transformar el modelo entidad-relación al esquema relacional. | esquema-relacional.md | Desarrollado |
| Identificar claves primarias y foráneas. | esquema-relacional.md | Desarrollado |
| Identificar claves candidatas. | dependencias-funcionales.md | Desarrollado |
| Analizar dependencias funcionales. | dependencias-funcionales.md | Desarrollado |
| Identificar anomalías de los datos. | normalizacion.md | Desarrollado |
| Aplicar primera forma normal. | normalizacion.md | Desarrollado |
| Aplicar segunda forma normal. | normalizacion.md | Desarrollado |
| Evaluar tercera forma normal. | normalizacion.md | Desarrollado bajo condiciones |
| Establecer criterios de integridad. | integridad-calidad.md | Desarrollado |
| Establecer criterios de calidad. | integridad-calidad.md | Desarrollado |
| Elaborar la justificación técnica. | justificacion-tecnica.md | Desarrollado |
| Documentar las actividades realizadas. | bitacora.md | Desarrollado al guardar esta versión |
| Consolidar la presentación del proyecto. | README.md | Desarrollado |
| Verificar los entregables. | Repositorio GitHub | Pendiente |
| Realizar la entrega académica. | Evidencia de entrega | Pendiente |

### 10.3. Lista de seguimiento

- [x] Levantamiento de requerimientos.
- [x] Definición de reglas del negocio.
- [x] Corrección del modelo entidad-relación.
- [x] Transformación al esquema relacional.
- [x] Identificación de claves.
- [x] Análisis de dependencias funcionales.
- [x] Análisis de anomalías.
- [x] Evaluación de primera forma normal.
- [x] Evaluación de segunda forma normal.
- [x] Evaluación de tercera forma normal bajo condiciones documentadas.
- [x] Definición de criterios de integridad.
- [x] Definición de criterios de calidad.
- [x] Elaboración de la justificación técnica.
- [x] Actualización del esquema relacional.
- [x] Actualización de dependencias funcionales.
- [x] Actualización de reglas del negocio.
- [x] Actualización del modelo entidad-relación.
- [x] Actualización del README.
- [x] Consolidación de la bitácora al guardar esta versión.
- [ ] Verificación final de los documentos.
- [ ] Validación definitiva de las reglas pendientes.
- [ ] Entrega académica de TID-A2.

## 11. Documentos desarrollados para TID-A2

| Archivo | Propósito | Estado |
|---|---|---|
| modelado/esquema-relacional.md | Documentar las relaciones, atributos y claves. | Desarrollado |
| modelado/dependencias-funcionales.md | Analizar las dependencias funcionales y claves candidatas. | Desarrollado |
| modelado/normalizacion.md | Documentar las anomalías y la aplicación de las formas normales. | Desarrollado |
| documentacion/integridad-calidad.md | Establecer restricciones y criterios de calidad de los datos. | Desarrollado |
| documentacion/justificacion-tecnica.md | Fundamentar las decisiones adoptadas durante el diseño. | Desarrollado |

### 11.1. Correspondencia entre los entregables

```mermaid
flowchart TD
    A[Requerimientos] --> B[Reglas del negocio]
    B --> C[Modelo entidad relacion]
    C --> D[Esquema relacional]
    D --> E[Dependencias funcionales]
    E --> F[Normalizacion]
    F --> G[Integridad y calidad]
    F --> H[Justificacion tecnica]
    G --> H
    H --> I[README]
    I --> J[Bitacora]
```

*Figura 2. Correspondencia conceptual entre los entregables. Elaboración propia.*

### 11.2. Estructura documental del repositorio

```text
Lacteos_Del_Valle/
├── README.md
├── bitacora.md
├── documentacion/
│   ├── requerimientos.md
│   ├── reglas-de-negocio.md
│   ├── integridad-calidad.md
│   └── justificacion-tecnica.md
└── modelado/
    ├── modelo-entidad-relacion.md
    ├── esquema-relacional.md
    ├── dependencias-funcionales.md
    └── normalizacion.md
```

La estructura representa los diez documentos desarrollados durante las actividades TID-A1 y TID-A2.

### 11.3. Organización de los documentos por etapa

| Etapa | Documentos |
|---|---|
| TID-A1 | requerimientos.md, reglas-de-negocio.md y modelo-entidad-relacion.md |
| TID-A2 | esquema-relacional.md, dependencias-funcionales.md, normalizacion.md, integridad-calidad.md y justificacion-tecnica.md |
| Seguimiento general | README.md y bitacora.md |

## 12. Aspectos pendientes de validación

### 12.1. Decisiones operativas y comerciales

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

Estas decisiones corresponden a propuestas de diseño que requieren revisión antes de la implementación definitiva.

Adicionalmente, deberán confirmarse las capacidades operativas de los tanques y los procedimientos de control de almacenamiento.

### 12.2. Validaciones relacionadas con tercera forma normal

| Relación | Condición pendiente | Posible acción posterior |
|---|---|---|
| prueba_calidad | Determinar si el tipo de prueba y el resultado determinan completamente el estado de aprobación. | Revisar la necesidad de separar reglas de evaluación o conservar el resultado histórico. |
| lote_produccion | Determinar si el producto y la fecha de producción determinan completamente la fecha de vencimiento. | Revisar si el vencimiento debe conservarse por lote o calcularse mediante reglas específicas. |
| detalle_factura | Confirmar una factura por pedido y una línea de facturación por detalle de pedido. | Validar la restricción de unicidad propuesta o rediseñar las relaciones comerciales. |

### 12.3. Validaciones documentales pendientes

- Verificar la existencia de los diez documentos del repositorio.
- Comprobar los enlaces relativos.
- Verificar la visualización de los diagramas Mermaid.
- Confirmar la correspondencia de los nombres de entidades y atributos.
- Confirmar los tipos de datos y sus precisiones.
- Confirmar la correspondencia de las claves primarias.
- Confirmar la correspondencia de las claves foráneas.
- Verificar las siete claves candidatas alternativas propuestas.
- Confirmar la correspondencia de las cardinalidades.
- Verificar la numeración y contenido de las 118 reglas del negocio.
- Confirmar la correspondencia de las versiones documentales.
- Verificar la pertinencia de las referencias bibliográficas.
- Revisar los requisitos de presentación de la entrega académica.

### 12.4. Actividades correspondientes a etapas posteriores

| Actividad | Estado |
|---|---|
| Selección definitiva del gestor de base de datos. | Pendiente |
| Construcción de scripts SQL de creación de tablas. | Etapa posterior |
| Implementación de claves y restricciones. | Etapa posterior |
| Implementación de controles semánticos y transaccionales. | Etapa posterior |
| Generación de datos de prueba. | Etapa posterior |
| Ejecución de pruebas de integridad. | Etapa posterior |
| Ejecución de pruebas de calidad. | Etapa posterior |
| Medición real de indicadores. | Etapa posterior |
| Implementación del componente no relacional. | Etapa posterior |
| Integración con datos de monitoreo. | Etapa posterior |
| Integración con servicios en la nube. | Etapa posterior |

## 13. Resultados obtenidos

### 13.1. Resultados de TID-A1

Durante el desarrollo de TID-A1 se establecieron los fundamentos conceptuales para el diseño de una solución de gestión de datos integrada, orientada a las necesidades empresariales de Lácteos del Valle S.A.S.

La identificación de entidades, atributos, relaciones y requerimientos permitió construir una representación preliminar de los procesos de la cadena láctea.

Posteriormente, la revisión de la retroalimentación docente permitió ampliar y corregir el modelo, pasando de 18 a 23 entidades y de 19 a 26 relaciones directas.

Asimismo, se actualizaron los requerimientos funcionales y no funcionales, las reglas del negocio y la documentación general del repositorio.

El uso de GitHub permitió centralizar la documentación y conservar un historial de los cambios realizados durante el desarrollo del proyecto.

### 13.2. Resultados de TID-A2

Durante TID-A2 se realizó la transformación del modelo entidad-relación al esquema relacional.

Se identificaron las claves primarias, claves foráneas, claves candidatas y dependencias funcionales correspondientes a las relaciones propuestas.

El análisis de anomalías permitió identificar situaciones que podrían generar redundancias, inconsistencias o pérdidas involuntarias de información.

La evaluación de las tres primeras formas normales permitió fundamentar la organización de las relaciones y establecer condiciones pendientes de validación.

Se definieron restricciones de integridad, dimensiones de calidad, indicadores y pruebas propuestas.

Finalmente, se elaboró la justificación técnica y se actualizaron los documentos relacionados con las decisiones de normalización.

### 13.3. Resultados cuantitativos consolidados

| Elemento | Cantidad |
|---|---:|
| Requerimientos funcionales | 18 |
| Requerimientos no funcionales | 12 |
| Entidades | 23 |
| Relaciones o tablas propuestas | 23 |
| Relaciones directas del MER | 26 |
| Reglas del negocio | 118 |
| Claves primarias simples | 20 |
| Claves primarias compuestas | 3 |
| Total de claves primarias | 23 |
| Claves foráneas simples | 25 |
| Claves foráneas compuestas | 1 |
| Total de restricciones de clave foránea | 26 |
| Claves candidatas alternativas propuestas | 7 |
| Total de claves candidatas propuestas | 30 |
| Asociaciones de muchos a muchos resueltas | 6 |
| Relaciones directas de uno a muchos | 24 |
| Relaciones directas de uno a uno opcionales | 2 |
| Formas normales analizadas | 3 |
| Dimensiones de calidad | 7 |
| Indicadores de calidad propuestos | 8 |
| Pruebas de integridad propuestas | 25 |
| Pruebas de calidad propuestas | 10 |
| Total de pruebas propuestas | 35 |
| Consultas ilustrativas de calidad | 12 |
| Documentos del repositorio | 10 |
| Actividades registradas, incluidas las pendientes | 50 |
| Observaciones docentes registradas | 12 |
| Decisiones de diseño registradas | 46 |
| Dificultades registradas | 22 |
| Decisiones pendientes de validación | 25 |

Los resultados corresponden al desarrollo documental del diseño conceptual y lógico.

No representan resultados obtenidos mediante una base de datos física implementada.

### 13.4. Resultados de normalización

| Forma normal | Resultado documental |
|---|---|
| Primera forma normal | 23 relaciones estructuralmente compatibles con los criterios de atomicidad. |
| Segunda forma normal | 23 relaciones compatibles bajo las dependencias funcionales identificadas. |
| Tercera forma normal | 20 relaciones compatibles bajo las condiciones documentadas y 3 sujetas a validación específica. |

La conformidad definitiva con tercera forma normal dependerá de la validación de las reglas operativas, comerciales y semánticas pendientes.

### 13.5. Resultados de integridad

Se documentaron los siguientes componentes:

- Integridad de entidad.
- Integridad referencial.
- Integridad de dominio.
- Integridad semántica.
- Integridad transaccional.
- Restricciones de unicidad.
- Obligatoriedad de atributos.
- Restricciones temporales.
- Validaciones de cantidades y capacidades.
- Controles de consistencia entre relaciones.

La aplicación efectiva de estas restricciones deberá verificarse durante la implementación.

### 13.6. Resultados de calidad

| Dimensión | Finalidad |
|---|---|
| Exactitud | Garantizar la correspondencia de los datos con los valores reales o de referencia. |
| Completitud | Garantizar la presencia de la información obligatoria. |
| Consistencia | Prevenir contradicciones entre registros relacionados. |
| Unicidad | Evitar registros duplicados. |
| Validez | Garantizar el cumplimiento de dominios, formatos y restricciones. |
| Oportunidad | Facilitar la disponibilidad y actualización oportuna de la información. |
| Trazabilidad | Identificar el origen y recorrido de los datos. |

### 13.7. Indicadores de calidad propuestos

| Indicador | Meta propuesta | Resultado real |
|---|---:|---|
| Exactitud de los datos | Mayor o igual al 99 % | No medido |
| Completitud de campos obligatorios | 100 % | No medido |
| Consistencia de registros | 100 % | No medido |
| Unicidad de registros | 100 % | No medido |
| Validez de los datos | 100 % | No medido |
| Oportunidad de actualización | Mayor o igual al 95 % | No medido |
| Trazabilidad de registros | 100 % | No medido |
| Concordancia de inventarios | Mayor o igual al 99 % | No medido |

Las metas corresponden a propuestas para la evaluación futura de la calidad de los datos.

### 13.8. Estado de las pruebas

| Componente | Pruebas propuestas | Pruebas ejecutadas | Pruebas pendientes |
|---|---:|---:|---:|
| Integridad | 25 | 0 | 25 |
| Calidad | 10 | 0 | 10 |
| Total | 35 | 0 | 35 |

Las pruebas deberán ejecutarse cuando se disponga de una base de datos implementada y de datos adecuados para su validación.

### 13.9. Estado general del proyecto

```mermaid
flowchart LR
    A[TID-A1 documentada] --> B[TID-A2 documentada]
    B --> C[Verificacion final]
    C --> D[Entrega academica]
    D --> E[Implementacion fisica]
    E --> F[Integracion tecnologica]

    classDef desarrollado fill:#d4edda,stroke:#198754,color:#155724
    classDef revision fill:#fff3cd,stroke:#ffc107,color:#664d03
    classDef pendiente fill:#e9ecef,stroke:#6c757d,color:#343a40

    class A,B desarrollado
    class C revision
    class D,E,F pendiente
```

*Figura 3. Estado general de las etapas del proyecto. Elaboración propia.*

## 14. Reflexión académica

El desarrollo de la actividad TID-A1 permitió comprender la importancia del levantamiento de requerimientos como fundamento del diseño de bases de datos.

La revisión de la retroalimentación docente evidenció que el diseño de una base de datos requiere un proceso iterativo, en el cual las entidades, relaciones y reglas deben ajustarse de acuerdo con las necesidades identificadas.

La incorporación de nuevas entidades permitió comprender la importancia de representar correctamente las relaciones de muchos a muchos, separar responsabilidades y conservar la trazabilidad de los procesos empresariales.

También se identificó la necesidad de diferenciar las reglas confirmadas de las decisiones propuestas, evitando incorporar restricciones sin una justificación suficiente.

Durante el desarrollo de TID-A2 se fortalecieron los conocimientos relacionados con la transformación de modelos conceptuales al esquema relacional.

El análisis de dependencias funcionales permitió comprender que la identificación de una clave primaria no es suficiente para garantizar que una relación se encuentre correctamente normalizada.

La evaluación de las formas normales permitió reconocer la importancia de identificar todas las claves candidatas y analizar las dependencias entre los atributos.

El estudio de las anomalías de inserción, actualización y eliminación permitió relacionar los conceptos teóricos con situaciones que podrían presentarse durante la gestión de la información empresarial.

Asimismo, la definición de criterios de integridad permitió comprender que algunas restricciones pueden representarse mediante claves y dominios, mientras que otras requieren controles adicionales que involucren varias relaciones.

La definición de criterios de calidad evidenció la necesidad de establecer indicadores medibles que permitan evaluar posteriormente la confiabilidad de los datos.

Como grupo, reconocemos que la construcción de una base de datos requiere comprender los procesos empresariales antes de implementar las estructuras tecnológicas.

El uso de GitHub, Markdown y Mermaid facilitó la organización documental, la representación gráfica y el seguimiento de las modificaciones realizadas.

El desarrollo de estas actividades constituye una oportunidad para fortalecer nuestras competencias en modelado, normalización, integridad y gestión de datos.

### 14.1. Aprendizajes obtenidos

| Aprendizaje | Aplicación en el proyecto |
|---|---|
| Levantamiento de requerimientos | Identificación de necesidades y procesos empresariales. |
| Modelado conceptual | Representación de entidades, atributos y relaciones. |
| Cardinalidades | Identificación de participaciones obligatorias y opcionales. |
| Modelo relacional | Transformación de entidades en relaciones. |
| Claves primarias | Identificación única de los registros. |
| Claves foráneas | Representación de relaciones y restricciones referenciales. |
| Claves candidatas | Identificación de atributos o combinaciones que garantizan unicidad. |
| Dependencias funcionales | Análisis de determinantes y atributos dependientes. |
| Normalización | Prevención de redundancias y anomalías. |
| Integridad | Definición de restricciones para conservar la consistencia. |
| Calidad | Definición de criterios e indicadores de evaluación. |
| Trazabilidad | Seguimiento de la información desde el origen hasta el cliente final. |
| Control de versiones | Conservación del historial de modificaciones y decisiones. |

### 14.2. Oportunidades de mejora

- Fortalecer la validación de las reglas operativas.
- Revisar las dependencias funcionales sujetas a condiciones semánticas.
- Confirmar las restricciones comerciales propuestas.
- Mejorar la documentación de las unidades de medida.
- Definir los procedimientos de control de inventarios y almacenamiento.
- Consolidar los tiempos reales de ejecución de las actividades.
- Verificar la visualización de los diagramas.
- Mantener actualizada la documentación durante la implementación.
- Ejecutar las pruebas de integridad y calidad.
- Medir los indicadores mediante datos de referencia.

## 15. Conclusiones

La bitácora permite conservar un registro organizado de las actividades, dificultades, decisiones y avances del proyecto integrador.

Las correcciones realizadas durante TID-A1 fortalecieron la representación de los procesos de Lácteos del Valle S.A.S. y establecieron una base documental para el desarrollo de TID-A2.

La transformación del modelo entidad-relación permitió consolidar un esquema lógico compuesto por 23 relaciones, 23 claves primarias y 26 restricciones de clave foránea.

El análisis de dependencias funcionales permitió identificar las claves candidatas y las condiciones necesarias para evaluar la normalización de las relaciones.

El estudio de las anomalías permitió justificar la separación de entidades y la incorporación de restricciones destinadas a prevenir inconsistencias y redundancias.

Durante el análisis de tercera forma normal se propuso incorporar una restricción de unicidad sobre detalle_factura.id_detalle, cuya aprobación definitiva dependerá de la validación de los procesos comerciales.

La actualización de esta restricción permitió consolidar una propuesta de 30 claves candidatas, correspondientes a 23 claves primarias y siete alternativas.

La documentación de 118 reglas del negocio contribuye a establecer la correspondencia entre los requerimientos, el modelo entidad-relación y el esquema relacional.

Asimismo, la definición de siete dimensiones de calidad, ocho indicadores y 35 pruebas propuestas establece una base para evaluar posteriormente la confiabilidad de la información.

La justificación técnica permite fundamentar las decisiones adoptadas y comprender las condiciones que deberán verificarse antes de la implementación definitiva.

Como grupo, consideramos que el desarrollo de TID-A1 y TID-A2 fortalece nuestras competencias académicas y proporciona una estructura organizada para continuar con las siguientes etapas del proyecto.

La utilización de GitHub permite conservar la trazabilidad de las modificaciones y facilita la organización de los entregables académicos.

La consolidación documental no implica que todas las reglas propuestas hayan sido aprobadas ni que la base de datos se encuentre implementada.

La verificación final del repositorio permitirá comprobar la correspondencia entre los documentos, la visualización de los diagramas y la disponibilidad de los entregables.

Posteriormente, la implementación física, la ejecución de pruebas y la medición de indicadores permitirán comprobar la efectividad de las restricciones y criterios establecidos.

## 16. Referencias

Bedoya Toro, P. A. (2026). [Retroalimentación del modelo entidad-relación del grupo 5 durante la sesión de clase, intervalo 00:41:26–01:03:58]. Institución Universitaria Antonio José Camacho.

Grupo 5. (2026). *Documento de requerimientos – TID-A1, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Reglas de negocio – TID-A1 y TID-A2, versión 1.2*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Modelo entidad-relación corregido – TID-A1 y TID-A2, versión 1.2*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Esquema relacional – TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Análisis de dependencias funcionales – TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Análisis de anomalías y normalización – TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Criterios de integridad y calidad de los datos – TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Justificación técnica del esquema relacional normalizado – TID-A2, versión 1.0*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Presentación general del proyecto integrador, versión 1.2*. Proyecto integrador Lácteos del Valle S.A.S.

GitHub. (s. f.). *GitHub documentation*. https://docs.github.com/

Mermaid. (s. f.). *Mermaid documentation*. https://mermaid.js.org/

PostgreSQL Global Development Group. (s. f.). *PostgreSQL documentation*. https://www.postgresql.org/docs/

---


## 17. Desarrollo de TID-A3 – Implementación física

### 17.1. Información general

- **Fecha de ejecución:** 14 de diciembre de 2026.
- **Fecha de entrega:** 18 de diciembre de 2026.
- **Base de datos:** lacteos_del_valle.
- **Gestor de base de datos:** PostgreSQL 18.
- **Herramienta de administración:** pgAdmin 4.
- **Control de versiones:** GitHub.
- **Tiempo estimado:** 3,5 horas.
- **Tiempo real:** Pendiente de consolidar.

### 17.2. Objetivo

Implementar la estructura física de la base de datos relacional del proyecto Lácteos del Valle S.A.S., tomando como referencia el esquema relacional desarrollado durante TID-A2 y aplicando tipos de datos, claves, restricciones, índices y vistas.

### 17.3. Registro de actividades

| Código | Actividad | Estado |
|---|---|---|
| ACT-51 | Creación de la base de datos lacteos_del_valle. | Completada |
| ACT-52 | Implementación de las 23 tablas del esquema relacional. | Completada |
| ACT-53 | Definición de tipos de datos y obligatoriedad de atributos. | Completada |
| ACT-54 | Implementación de claves primarias y foráneas. | Completada |
| ACT-55 | Implementación de restricciones de integridad. | Completada |
| ACT-56 | Definición de acciones referenciales. | Completada |
| ACT-57 | Creación de índices para facilitar las consultas. | Completada |
| ACT-58 | Creación de vistas SQL. | Completada |
| ACT-59 | Incorporación de datos de ejemplo. | Completada |
| ACT-60 | Verificación de la estructura física. | Completada |
| ACT-61 | Validación de restricciones de integridad seleccionadas. | Realizada parcialmente |
| ACT-62 | Consulta de planes de ejecución mediante EXPLAIN ANALYZE. | Ejecutada, sin resultados cuantitativos documentados |
| ACT-63 | Generación del diccionario de datos. | Completada |
| ACT-64 | Exportación de restricciones de integridad. | Completada |
| ACT-65 | Exportación de scripts SQL desde pgAdmin. | Completada |
| ACT-66 | Publicación de los archivos en GitHub. | Completada |
| ACT-67 | Actualización de la bitácora a versión 1.3. | Completada al guardar esta versión |
| ACT-68 | Actualización del README. | Pendiente |
| ACT-69 | Entrega académica de TID-A3. | Pendiente |

### 17.4. Resultados de la implementación física

| Componente | Cantidad |
|---|---:|
| Bases de datos del proyecto | 1 |
| Tablas implementadas | 23 |
| Claves primarias | 23 |
| Claves foráneas | 26 |
| Vistas SQL | 5 |
| Scripts SQL publicados | 2 |
| Archivos CSV publicados | 2 |

### 17.5. Restricciones de integridad

Durante la implementación física se utilizaron los siguientes mecanismos de PostgreSQL:

- PRIMARY KEY: identificación única de los registros.
- FOREIGN KEY: integridad referencial entre tablas.
- NOT NULL: obligatoriedad de atributos.
- UNIQUE: prevención de valores duplicados.
- CHECK: validación de condiciones y dominios.
- DEFAULT: asignación de valores predeterminados.
- GENERATED BY DEFAULT AS IDENTITY: generación de identificadores.

Se incorporaron restricciones relacionadas con cantidades, precios, capacidades, fechas y porcentajes de impuestos.

Las acciones referenciales utilizadas fueron:

- ON UPDATE CASCADE: propagación de cambios en las claves referenciadas.
- ON DELETE RESTRICT: prevención de eliminaciones que afecten registros relacionados.

### 17.6. Tipos de datos utilizados

| Tipo de dato | Aplicación |
|---|---|
| INTEGER | Identificadores y claves. |
| VARCHAR | Nombres, documentos, códigos y estados. |
| TEXT | Descripciones y observaciones. |
| NUMERIC | Cantidades, capacidades, temperaturas y valores monetarios. |
| BOOLEAN | Identificación de condiciones verdaderas o falsas. |
| DATE | Fechas de producción y vencimiento. |
| TIMESTAMP | Registro de fechas y horas de los procesos. |

### 17.7. Índices

Se incorporaron índices sobre atributos utilizados en relaciones, búsquedas y consultas frecuentes.

También se incorporó un índice único parcial para impedir que una finca tenga más de un productor registrado como administrador.

La existencia de los índices no implica por sí sola una mejora de rendimiento demostrada. No se establecen porcentajes de optimización sin mediciones documentadas.

### 17.8. Vistas implementadas

| Vista | Finalidad |
|---|---|
| vw_recepcion_leche | Consultar información relacionada con la recepción de leche. |
| vw_control_calidad | Consultar los resultados de las pruebas de calidad. |
| vw_inventario_productos | Consultar las existencias de productos por lote y ubicación. |
| vw_resumen_pedidos | Consultar los valores asociados a los pedidos. |
| vw_resumen_facturacion | Consultar subtotales, impuestos y valores totales facturados. |

### 17.9. Datos de ejemplo

Se incorporaron registros simulados correspondientes a productores, fincas, centros de acopio, tanques, rutas, recepciones de leche, pruebas de calidad, almacenamiento, productos, lotes, insumos, inventarios, clientes, pedidos, entregas y facturación.

Estos registros tienen una finalidad exclusivamente académica y no corresponden a información empresarial real.

### 17.10. Decisiones de implementación

| Código | Decisión | Justificación |
|---|---|---|
| DD-47 | Utilizar PostgreSQL 18. | Implementar el modelo relacional mediante un gestor de bases de datos. |
| DD-48 | Utilizar pgAdmin 4. | Facilitar la administración y ejecución de instrucciones SQL. |
| DD-49 | Utilizar identificadores autogenerados. | Facilitar la identificación de registros. |
| DD-50 | Incorporar restricciones de integridad. | Prevenir registros inválidos e inconsistencias. |
| DD-51 | Utilizar acciones referenciales CASCADE y RESTRICT. | Conservar la integridad entre registros relacionados. |
| DD-52 | Incorporar índices. | Facilitar el acceso a los datos. |
| DD-53 | Implementar vistas SQL. | Simplificar las consultas de información empresarial. |
| DD-54 | Utilizar datos simulados. | Representar los procesos del proyecto con fines académicos. |
| DD-55 | Exportar la estructura y los datos en archivos separados. | Facilitar la organización de los entregables. |
| DD-56 | Publicar los archivos en GitHub. | Conservar la trazabilidad y disponibilidad de la implementación. |

### 17.11. Dificultades identificadas

| Código | Dificultad | Solución aplicada |
|---|---|---|
| DI-23 | Necesidad de respetar el orden de creación de tablas relacionadas. | Organización de las instrucciones DDL según sus dependencias. |
| DI-24 | Incompatibilidad de tipos durante la inserción de fechas y horas. | Ajuste de las instrucciones de inserción. |
| DI-25 | Dificultad para localizar los archivos SQL exportados. | Identificación de la ubicación de almacenamiento en Windows. |
| DI-26 | Dificultad inicial para publicar los archivos en GitHub. | Carga de los cuatro archivos y confirmación del commit. |

### 17.12. Entregables de TID-A3

| Archivo | Descripción | Estado |
|---|---|---|
| [01_estructura.sql](01_estructura.sql) | Script DDL de la estructura física de la base de datos. | Publicado |
| [02_datos_prueba.sql](02_datos_prueba.sql) | Script de datos de ejemplo. | Publicado |
| [diccionario_datos.csv](diccionario_datos.csv) | Diccionario de datos de la estructura implementada. | Publicado |
| [restricciones_integridad.csv](restricciones_integridad.csv) | Registro de restricciones de integridad. | Publicado |
| [bitacora.md](bitacora.md) | Registro de actividades, decisiones y resultados. | Actualizado al guardar esta versión |

### 17.13. Estructura actualizada del repositorio

```text
Lacteos_Del_Valle/
├── README.md
├── bitacora.md
├── 01_estructura.sql
├── 02_datos_prueba.sql
├── diccionario_datos.csv
├── restricciones_integridad.csv
├── documentacion/
│   ├── requerimientos.md
│   ├── reglas-de-negocio.md
│   ├── integridad-calidad.md
│   └── justificacion-tecnica.md
└── modelado/
    ├── modelo-entidad-relacion.md
    ├── esquema-relacional.md
    ├── dependencias-funcionales.md
    └── normalizacion.md
```

### 17.14. Control de versiones

- **Versión de la bitácora:** 1.3.
- **Fecha:** 14 de diciembre de 2026.
- **Rama:** main.
- **Commit de implementación:** ab765ec.
- **Descripción:** Implementación física de la base de datos - TID-A3.

### 17.15. Alcance y limitaciones

La implementación corresponde a una base de datos académica desarrollada a partir del modelo relacional del proyecto.

La existencia de las tablas y restricciones no implica que las 118 reglas del negocio estén completamente automatizadas.

Las decisiones comerciales y operativas pendientes de validación conservan su carácter provisional.

No se certifica la ejecución de la totalidad de las 35 pruebas propuestas durante TID-A2 ni se presentan indicadores de rendimiento sin resultados documentados.

Los scripts exportados representan la estructura física implementada. Su correspondencia detallada con todos los atributos y restricciones del diseño lógico permanece sujeta a revisión documental.

### 17.16. Reflexión académica

El desarrollo de TID-A3 permitió aplicar los conocimientos adquiridos durante las etapas de modelado conceptual, transformación relacional y normalización.

La utilización de PostgreSQL y pgAdmin facilitó la comprensión de los mecanismos de creación de tablas, definición de claves, restricciones de integridad, índices y vistas.

Asimismo, la generación del diccionario de datos permitió documentar las características de la estructura implementada.

El uso de GitHub permitió conservar los scripts y documentos correspondientes a esta etapa del proyecto.

### 17.17. Conclusiones de TID-A3

Se implementó la estructura física de la base de datos relacional del proyecto Lácteos del Valle S.A.S., compuesta por 23 tablas, 23 claves primarias y 26 claves foráneas.

Se incorporaron restricciones de integridad, índices y cinco vistas SQL orientadas a facilitar la gestión y consulta de la información.

Se generaron los scripts SQL, el diccionario de datos y el registro de restricciones de integridad, los cuales fueron publicados en GitHub.

La implementación constituye un avance académico en la construcción de una solución integrada para la gestión y trazabilidad de la cadena láctea.

Las actividades pendientes registradas en las secciones anteriores corresponden al estado histórico de TID-A1 y TID-A2. La presente sección actualiza el estado del proyecto con los avances realizados durante TID-A3.

---

## Navegación del proyecto

- [Volver al inicio del proyecto](README.md).
- [Requerimientos](documentacion/requerimientos.md).
- [Reglas de negocio](documentacion/reglas-de-negocio.md).
- [Modelo entidad-relación](modelado/modelo-entidad-relacion.md).
- [Esquema relacional](modelado/esquema-relacional.md).
- [Dependencias funcionales](modelado/dependencias-funcionales.md).
- [Anomalías y normalización](modelado/normalizacion.md).
- [Integridad y calidad](documentacion/integridad-calidad.md).
- [Justificación técnica](documentacion/justificacion-tecnica.md).

---

**Institución Universitaria Antonio José Camacho**

**Especialización en Gestión de Bases de Datos**

**Proyecto integrador – Grupo 5**

**Lácteos del Valle S.A.S.**

Santiago de Cali, Colombia – 2026
