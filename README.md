
# Plataforma de gestión y trazabilidad de la cadena láctea

## Lácteos del Valle S.A.S.

### Proyecto integrador – Grupo 5

**Institución:** Institución Universitaria Antonio José Camacho  
**Programa:** Especialización en Gestión de Bases de Datos  
**Asignatura:** Modelado y Construcción de Bases de Datos Relacionales  
**Docente:** Paola Andrea Bedoya Toro  
**Periodo:** 2026-2027  
**Ciudad:** Santiago de Cali, Colombia  
**Versión:** 1.3  
**Última actualización:** 14 de diciembre de 2026  
**Estado:** Diseño conceptual y lógico documentado e implementación física realizada en PostgreSQL. Entregables de TID-A3 publicados en GitHub, pendientes de entrega académica.

### Integrantes

- Estefanía Garcés Mejía.
- María Catalina Dinas Mina.
- Handryk Ferney Riascos Mosquera.

---

## 1. Introducción

El presente proyecto integrador tiene como propósito diseñar y desarrollar una solución tecnológica orientada a la transformación digital de Lácteos del Valle S.A.S., mediante una arquitectura de datos integrada, segura y escalable.

La solución busca fortalecer la gestión de la información, garantizar la trazabilidad de la cadena láctea y facilitar la toma de decisiones empresariales mediante la integración de bases de datos relacionales, no relacionales y servicios de computación en la nube.

El proyecto se desarrolla progresivamente mediante actividades académicas que comprenden el levantamiento de requerimientos, el modelado conceptual, la normalización de datos, la definición de restricciones de integridad y la posterior implementación de los componentes tecnológicos.

Durante las actividades TID-A1 y TID-A2 se desarrolló la documentación correspondiente al levantamiento de requerimientos, la definición de reglas del negocio, el diseño del modelo entidad-relación, la transformación al esquema relacional, el análisis de dependencias funcionales, la identificación de anomalías y la evaluación de las tres primeras formas normales.

Asimismo, se establecieron criterios de integridad y calidad de los datos y se elaboró la justificación técnica de las decisiones adoptadas durante el diseño.

El presente repositorio constituye el espacio central de documentación, seguimiento y control de versiones del proyecto integrador.

### 1.1. Navegación rápida

| Documento | Acceso |
|---|---|
| Requerimientos | [Consultar documento](documentacion/requerimientos.md) |
| Reglas del negocio | [Consultar documento](documentacion/reglas-de-negocio.md) |
| Modelo entidad-relación | [Consultar modelo](modelado/modelo-entidad-relacion.md) |
| Esquema relacional | [Consultar esquema](modelado/esquema-relacional.md) |
| Dependencias funcionales | [Consultar análisis](modelado/dependencias-funcionales.md) |
| Anomalías y normalización | [Consultar análisis](modelado/normalizacion.md) |
| Integridad y calidad | [Consultar criterios](documentacion/integridad-calidad.md) |
| Justificación técnica | [Consultar documento](documentacion/justificacion-tecnica.md) |
| Bitácora de trabajo | [Consultar seguimiento](bitacora.md) |

## 2. Contextualización del problema

Lácteos del Valle S.A.S. es una empresa ficticia del sector agroindustrial del Valle del Cauca, dedicada al acopio, procesamiento, transformación y comercialización de leche y sus derivados, entre ellos yogur, queso y mantequilla.

La organización cuenta con productores de leche, fincas, centros de acopio, una planta de procesamiento y una red de distribución hacia supermercados, tiendas y clientes institucionales.

Durante sus operaciones se genera información relacionada con la recepción de materia prima, el almacenamiento en tanques, las pruebas de calidad, los lotes de producción, los inventarios, los pedidos, las entregas y la facturación.

La adecuada gestión de esta información resulta fundamental para garantizar la trazabilidad de los productos, mantener la consistencia de los registros y facilitar el seguimiento de los procesos empresariales.

## 3. Definición general del problema

La empresa Lácteos del Valle S.A.S. presenta dificultades para gestionar de manera integrada la información generada a lo largo de su cadena de producción y comercialización, debido a la fragmentación de sus fuentes de datos, la falta de interoperabilidad entre sus sistemas y las limitaciones de su infraestructura tecnológica actual.

Esta situación dificulta la trazabilidad de la leche desde su recepción en los centros de acopio hasta la comercialización de los productos terminados, limita el análisis de la calidad y eficiencia de los procesos productivos, y reduce la capacidad de la organización para tomar decisiones basadas en información confiable y oportuna.

Ante este escenario, la empresa requiere una propuesta tecnológica que permita diseñar e implementar una solución de gestión de datos integrada, que combine diferentes modelos de bases de datos y aproveche las capacidades de la computación en la nube, para facilitar el almacenamiento, procesamiento, consulta e integración de la información empresarial.

El desarrollo de esta solución deberá abordarse mediante un proyecto de ingeniería que contemple la planificación, organización, seguimiento y control de las actividades, garantizando la articulación de los componentes tecnológicos con las necesidades y objetivos estratégicos de la organización.

## 4. Objetivo general

Diseñar y desarrollar una solución tecnológica basada en una arquitectura de datos integrada y escalable que permita gestionar la información de los procesos de acopio, almacenamiento, calidad, producción, inventarios, distribución, comercialización y facturación, facilitando la trazabilidad y la toma de decisiones empresariales.

## 5. Objetivos específicos

- Identificar los actores y las necesidades de información de la organización.
- Establecer los requerimientos funcionales y no funcionales.
- Documentar las reglas del negocio y las restricciones asociadas.
- Diseñar un modelo entidad-relación que represente los procesos empresariales.
- Transformar el modelo entidad-relación en un esquema relacional.
- Identificar las dependencias funcionales y las posibles anomalías de los datos.
- Aplicar y justificar la primera, segunda y tercera forma normal.
- Establecer criterios de integridad, consistencia y calidad de los datos.
- Fundamentar técnicamente las decisiones adoptadas durante el diseño.
- Integrar posteriormente bases de datos relacionales y no relacionales mediante servicios en la nube.
- Facilitar la trazabilidad de la leche desde su origen hasta el cliente final.
- Documentar las decisiones y avances mediante el control de versiones en GitHub.

## 6. Articulación académica

| Asignatura | Componente |
|---|---|
| Modelado y Construcción de Bases de Datos Relacionales | Modelado, dependencias funcionales, normalización, integridad y consultas SQL. |
| Diseño y Desarrollo de Bases de Datos No Relacionales | Gestión de sensores, telemetría, documentos JSON y eventos operativos. |
| Arquitecturas de Bases de Datos en la Nube | Integración, seguridad, disponibilidad y escalabilidad. |
| Gestión de Proyectos | Planificación, seguimiento, recursos y riesgos. |

### 6.1. Integración conceptual de los componentes

```mermaid
flowchart TD
    A[Proyecto integrador] --> B[Bases de datos relacionales]
    A --> C[Bases de datos no relacionales]
    A --> D[Arquitectura en la nube]
    A --> E[Gestion de proyectos]

    B --> F[Informacion empresarial]
    C --> G[Sensores y telemetria]

    F --> H[Integracion de datos]
    G --> H
    D --> H

    E --> I[Planificacion y seguimiento]
    I --> H

    H --> J[Consultas y reportes]
    J --> K[Trazabilidad y toma de decisiones]
```

*Figura 1. Articulación conceptual de los componentes académicos. Elaboración propia.*

La integración tecnológica corresponde a una propuesta que será desarrollada progresivamente durante las siguientes etapas académicas.

## 7. Alcance del componente relacional

El componente relacional contempla los siguientes procesos:

- Gestión de productores y fincas.
- Administración de fincas.
- Gestión de centros de acopio y tanques.
- Recepción y almacenamiento de leche.
- Control de calidad.
- Aprobación y rechazo de materia prima.
- Producción y trazabilidad de lotes.
- Gestión de productos e insumos.
- Control de inventarios.
- Gestión de clientes y pedidos.
- Rutas de recolección y distribución.
- Entrega de productos.
- Facturación.

La información continua generada por sensores y dispositivos de monitoreo se abordará mediante el componente no relacional.

### 7.1. Alcance de las actividades TID-A1 y TID-A2

Las actividades desarrolladas comprenden el diseño conceptual y lógico de la base de datos, incluyendo:

- Levantamiento de requerimientos.
- Definición de entidades, atributos y relaciones.
- Documentación de reglas del negocio.
- Transformación al esquema relacional.
- Identificación de claves primarias, foráneas y candidatas.
- Análisis de dependencias funcionales.
- Identificación de anomalías.
- Evaluación de las tres primeras formas normales.
- Definición de criterios de integridad y calidad.
- Elaboración de la justificación técnica.

La implementación física, la ejecución de pruebas sobre una base de datos operativa, la integración con sistemas no relacionales y el despliegue en la nube corresponden a etapas posteriores.

## 8. Actividad TID-A1 – Levantamiento de requerimientos y modelado preliminar

**Periodo:** 28 de noviembre al 4 de diciembre de 2026.  
**Fecha de entrega sugerida:** 4 de diciembre de 2026.  
**Tiempo estimado:** 3,5 horas.  
**Fecha de actualización:** 7 de diciembre de 2026.  
**Estado:** Documentación desarrollada y corregida, pendiente de validación definitiva.

### 8.1. Objetivo de la actividad

Identificar las necesidades de información de Lácteos del Valle S.A.S. y construir un modelo entidad-relación que represente los procesos empresariales, estableciendo sus entidades, atributos, relaciones y cardinalidades.

### 8.2. Entregables

- [x] Documento de requerimientos.
- [x] Identificación de actores y necesidades.
- [x] Identificación de entidades y atributos.
- [x] Definición de reglas del negocio.
- [x] Definición de relaciones y cardinalidades.
- [x] Modelo entidad-relación en Mermaid.
- [x] Corrección documental según retroalimentación docente.
- [x] Registro preliminar de las correcciones en la bitácora.
- [ ] Consolidación definitiva de la bitácora.
- [ ] Validación final del modelo corregido.

### 8.3. Documentación

| Documento | Descripción |
|---|---|
| [Documento de requerimientos](documentacion/requerimientos.md) | Contexto empresarial, actores, necesidades, requerimientos, entidades y atributos. |
| [Reglas de negocio y cardinalidades](documentacion/reglas-de-negocio.md) | Reglas, relaciones, cardinalidades y restricciones de integridad. |
| [Modelo entidad-relación corregido](modelado/modelo-entidad-relacion.md) | Representación gráfica del modelo actualizado mediante Mermaid. |
| [Bitácora de trabajo](bitacora.md) | Registro de actividades, decisiones, dificultades y avances del proyecto. |

### 8.4. Resultados de la actividad

| Elemento | Versión inicial | Corrección TID-A1 | Actualización TID-A2 |
|---|---:|---:|---:|
| Entidades | 18 | 23 | 23 |
| Relaciones directas | 19 | 26 | 26 |
| Reglas del negocio | 18 | 106 | 118 |
| Nomenclatura | Preliminar | snake_case | snake_case |
| Facturación | No incluida | Incluida | Actualizada |
| Distribución de recepciones entre tanques | No representada | Representada | Conservada |
| Asociación entre productores y fincas | Directa | Entidad asociativa | Conservada |
| Clasificación de pruebas de calidad | Atributo | Entidad independiente | Conservada |
| Trazabilidad | Preliminar | Ampliada | Consolidada documentalmente |

Las cifras correspondientes a las versiones corregidas representan los resultados documentales del diseño y están sujetas a la validación definitiva de las reglas operativas.

### 8.5. Correcciones realizadas

A partir de la retroalimentación docente durante la socialización del grupo 5, se incorporaron las siguientes modificaciones:

- Estandarización de los nombres de entidades y atributos mediante snake_case.
- Incorporación de la entidad finca_productor.
- Identificación del responsable de administrar cada finca.
- Identificación del productor y finca de origen de la leche.
- Incorporación de la entidad almacenamiento.
- Distribución de una recepción entre varios tanques.
- Incorporación de la entidad tipo_prueba.
- Clasificación de pruebas fisicoquímicas y microbiológicas.
- Registro del motivo de rechazo de la leche.
- Actualización de la relación entre almacenamiento y lotes de producción.
- Diferenciación de las rutas de recolección y distribución.
- Incorporación de factura y detalle_factura.
- Corrección de relaciones, verbos y cardinalidades.
- Documentación de las decisiones pendientes de validación.

Las correcciones se complementaron posteriormente con los resultados del análisis de dependencias funcionales y normalización desarrollado en TID-A2.

### 8.6. Entidades del modelo corregido

| Componente | Entidades | Cantidad |
|---|---|---:|
| Origen de la materia prima | productor, finca, finca_productor | 3 |
| Acopio y almacenamiento | centro_acopio, tanque, recepcion_leche, almacenamiento | 4 |
| Control de calidad | tipo_prueba, prueba_calidad | 2 |
| Producción | producto, lote_produccion, detalle_lote, insumo, consumo_insumo | 5 |
| Inventarios | inventario | 1 |
| Comercialización | cliente, pedido, detalle_pedido | 3 |
| Distribución | ruta, entrega, detalle_entrega | 3 |
| Facturación | factura, detalle_factura | 2 |
| Total | | 23 |

**Total de entidades propuestas: 23.**

## 9. Actividad TID-A2 – Transformación y normalización del modelo relacional

**Fecha de entrega:** 11 de diciembre de 2026.  
**Fecha de actualización:** 7 de diciembre de 2026.  
**Estado:** Desarrollo documental realizado, pendiente de revisión final y entrega.  
**Entregable principal:** Esquema relacional normalizado y justificación técnica.

### 9.1. Objetivo de la actividad

Transformar el modelo entidad-relación corregido en un esquema relacional normalizado, analizando las dependencias funcionales, las anomalías de los datos y las formas normales, para establecer criterios de integridad y calidad de la información.

### 9.2. Actividades desarrolladas

- Transformación de las entidades del modelo conceptual en relaciones o tablas.
- Definición de las claves primarias y candidatas.
- Establecimiento de las claves foráneas simples y compuestas.
- Resolución de las relaciones de muchos a muchos.
- Definición de los atributos y dominios de cada relación.
- Identificación de las dependencias funcionales.
- Análisis de las anomalías de inserción, actualización y eliminación.
- Aplicación y justificación de la primera forma normal (1FN).
- Aplicación y justificación de la segunda forma normal (2FN).
- Evaluación y justificación de la tercera forma normal (3FN).
- Definición de criterios de integridad de entidad, referencial y de dominio.
- Definición de restricciones de integridad semántica y transaccional.
- Definición de criterios e indicadores de calidad de los datos.
- Elaboración de la justificación técnica del esquema relacional.
- Documentación de las decisiones adoptadas durante la normalización.
- Actualización del modelo entidad-relación y las reglas del negocio.

### 9.3. Entregables

- [x] Esquema relacional.
- [x] Identificación de claves primarias, candidatas y foráneas.
- [x] Análisis de dependencias funcionales.
- [x] Análisis de anomalías de los datos.
- [x] Aplicación y justificación de la primera forma normal.
- [x] Aplicación y justificación de la segunda forma normal.
- [x] Evaluación y justificación de la tercera forma normal.
- [x] Definición de criterios de integridad.
- [x] Definición de criterios de calidad.
- [x] Justificación técnica.
- [x] Actualización de las reglas del negocio.
- [x] Actualización del modelo entidad-relación.
- [x] Actualización del README.
- [ ] Actualización definitiva de la bitácora.
- [ ] Revisión final de los entregables.
- [ ] Entrega académica de la actividad.

Los elementos marcados como completados corresponden a documentos desarrollados y no implican que las reglas hayan sido aprobadas definitivamente ni implementadas en una base de datos operativa.

### 9.4. Documentación desarrollada

| Documento | Descripción | Estado |
|---|---|---|
| [Esquema relacional](modelado/esquema-relacional.md) | Transformación del modelo entidad-relación, definición de atributos, dominios y claves. | Desarrollado |
| [Dependencias funcionales](modelado/dependencias-funcionales.md) | Identificación de determinantes, dependencias y claves candidatas. | Desarrollado |
| [Anomalías y normalización](modelado/normalizacion.md) | Análisis de anomalías y evaluación de las tres primeras formas normales. | Desarrollado |
| [Integridad y calidad](documentacion/integridad-calidad.md) | Restricciones, dimensiones, indicadores y pruebas propuestas. | Desarrollado |
| [Justificación técnica](documentacion/justificacion-tecnica.md) | Fundamentación de las decisiones adoptadas durante el diseño relacional. | Desarrollado |
| [Reglas del negocio](documentacion/reglas-de-negocio.md) | Actualización de las restricciones derivadas de la normalización. | Actualizado |
| [Modelo entidad-relación](modelado/modelo-entidad-relacion.md) | Actualización de cardinalidades y restricciones de unicidad. | Actualizado |
| [Bitácora](bitacora.md) | Registro consolidado de las actividades y decisiones. | Pendiente de actualización definitiva |

### 9.5. Metodología aplicada

```mermaid
flowchart TD
    A[Requerimientos] --> B[Reglas del negocio]
    B --> C[Modelo entidad relacion]
    C --> D[Esquema relacional]
    D --> E[Dependencias funcionales]
    E --> F[Analisis de anomalias]
    F --> G[Primera forma normal]
    G --> H[Segunda forma normal]
    H --> I[Tercera forma normal]
    I --> J[Criterios de integridad]
    J --> K[Criterios de calidad]
    K --> L[Justificacion tecnica]
    L --> M[Revision documental]
    M --> N[Entrega academica]
```

*Figura 2. Metodología de desarrollo de las actividades TID-A1 y TID-A2. Elaboración propia.*

### 9.6. Resultados consolidados del diseño relacional

| Elemento | Cantidad |
|---|---:|
| Entidades | 23 |
| Relaciones o tablas propuestas | 23 |
| Relaciones directas del modelo entidad-relación | 26 |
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
| Relaciones directas de uno a uno con participación opcional | 2 |
| Formas normales analizadas | 3 |
| Dimensiones de calidad definidas | 7 |
| Indicadores de calidad propuestos | 8 |
| Pruebas de integridad propuestas | 25 |
| Pruebas de calidad propuestas | 10 |
| Total de pruebas propuestas | 35 |
| Consultas ilustrativas de calidad | 12 |

Los resultados corresponden al diseño lógico documentado. Las pruebas y consultas propuestas no han sido ejecutadas sobre una base de datos implementada.

### 9.7. Análisis de dependencias funcionales

Las dependencias funcionales permiten establecer la relación de determinación entre los atributos de una tabla.

Su análisis facilita la identificación de claves candidatas y posibles dependencias parciales o transitivas.

Ejemplo de dependencia funcional simple:

```text
id_productor → documento, nombre, telefono, correo, estado
```

Ejemplo de dependencia funcional compuesta:

```text
(id_finca, id_productor) → es_administrador
```

Ejemplo de dependencia funcional asociada a una clave candidata alternativa:

```text
codigo_lote → id_lote
```

El análisis completo de las 23 relaciones se encuentra disponible en:

[Análisis de dependencias funcionales](modelado/dependencias-funcionales.md).

### 9.8. Análisis de anomalías

Durante el diseño se analizaron las siguientes anomalías:

| Anomalía | Descripción |
|---|---|
| Inserción | Imposibilidad de registrar información de manera independiente o necesidad de introducir datos innecesarios. |
| Actualización | Generación de inconsistencias cuando un mismo dato se encuentra repetido en diferentes registros. |
| Eliminación | Pérdida involuntaria de información al eliminar un registro relacionado con otros datos. |

Se desarrollaron ejemplos ilustrativos asociados a los procesos de origen, acopio, almacenamiento, calidad, producción, consumo de insumos, inventarios, comercialización, distribución y facturación.

Los ejemplos permiten justificar la separación de entidades y la definición de restricciones de integridad.

[Consultar análisis de anomalías y normalización](modelado/normalizacion.md).

### 9.9. Resultados de normalización

| Forma normal | Criterio aplicado | Resultado documental |
|---|---|---|
| Primera forma normal (1FN) | Atributos individuales y eliminación de grupos repetitivos. | 23 relaciones estructuralmente compatibles. |
| Segunda forma normal (2FN) | Dependencia completa de los atributos no primos respecto de las claves candidatas. | 23 relaciones compatibles bajo las dependencias identificadas. |
| Tercera forma normal (3FN) | Toda dependencia funcional no trivial debe tener como determinante una superclave o como dependiente un atributo primo. | 20 relaciones compatibles bajo las condiciones documentadas y 3 sujetas a validación específica. |

Las relaciones que requieren validaciones adicionales son:

| Relación | Condición pendiente |
|---|---|
| prueba_calidad | Confirmar si el estado de aprobación depende exclusivamente del tipo de prueba y del resultado. |
| lote_produccion | Confirmar si la fecha de vencimiento depende exclusivamente del producto y la fecha de producción. |
| detalle_factura | Validar las restricciones comerciales propuestas para garantizar la unicidad de las líneas facturadas. |

La evaluación de tercera forma normal se fundamenta en las dependencias funcionales identificadas y en las reglas del negocio propuestas.

No constituye una certificación definitiva del esquema ni una prueba de funcionamiento de la base de datos.

### 9.10. Ajuste de normalización en facturación

Durante el análisis de dependencias funcionales se identificó una posible dependencia entre el detalle del pedido y la factura correspondiente:

```text
id_detalle → id_factura
```

Esta dependencia se presenta bajo las condiciones de que cada detalle pertenezca a un único pedido, cada pedido genere como máximo una factura y los detalles facturados correspondan al pedido asociado a dicha factura.

Para resolver la posible inconsistencia de tercera forma normal se propone establecer una restricción de unicidad sobre el atributo id_detalle de detalle_factura.

```sql
UNIQUE (id_detalle)
```

El atributo deberá ser obligatorio y conservar su condición de clave foránea.

La cardinalidad propuesta es:

```text
detalle_pedido 1:0..1 detalle_factura
```

Esta modificación convierte id_detalle en una clave candidata alternativa de detalle_factura.

La restricción se encuentra documentada en la regla RN-107 y deberá validarse con el grupo antes de su implementación definitiva.

### 9.11. Claves candidatas alternativas

| Código | Relación | Atributo o combinación |
|---|---|---|
| UQ-01 | productor | documento |
| UQ-02 | tanque | codigo_tanque |
| UQ-03 | lote_produccion | codigo_lote |
| UQ-04 | inventario | id_lote, ubicacion |
| UQ-05 | factura | numero_factura |
| UQ-06 | factura | id_pedido |
| UQ-07 | detalle_factura | id_detalle |

Las restricciones UQ-06 y UQ-07 corresponden a propuestas pendientes de validación de las reglas comerciales.

Los atributos que conforman las claves candidatas deberán ser obligatorios.

### 9.12. Justificación técnica

El diseño relacional propuesto permite organizar la información empresarial mediante relaciones independientes y restricciones que garantizan la correspondencia entre los registros.

La justificación técnica comprende:

- Selección del modelo relacional.
- Organización de las entidades por componentes.
- Definición de relaciones y cardinalidades.
- Identificación de claves.
- Análisis de dependencias funcionales.
- Prevención de anomalías.
- Evaluación de las formas normales.
- Selección de tipos de datos.
- Definición de restricciones de integridad.
- Establecimiento de criterios de calidad.
- Trazabilidad de los procesos empresariales.
- Selección preliminar de tecnologías.
- Identificación de limitaciones y decisiones pendientes.

[Consultar justificación técnica completa](documentacion/justificacion-tecnica.md).

## 10. Trazabilidad de la cadena láctea

La solución propuesta busca conservar la relación entre la materia prima, los procesos de transformación y los productos comercializados.

```mermaid
flowchart TD
    A[Productores y fincas] --> B[Recepcion de leche]

    B --> C[Almacenamiento en tanques]
    B --> D[Pruebas de calidad]

    D --> E{Estado de calidad}

    E -->|Rechazada| F[Registro del motivo de rechazo]
    E -->|Pendiente| P[Evaluacion pendiente]
    P --> D
    E -->|Aceptada| G[Materia prima autorizada]

    C --> Q[Validacion de disponibilidad]
    G --> Q

    Q --> H[Detalle del lote]
    H --> I[Lotes de produccion]

    I --> J[Inventarios]
    I --> K[Detalle del pedido]

    L[Clientes] --> M[Pedidos]
    M --> K

    M --> N[Entregas]
    K --> R[Detalle de entrega]
    N --> R

    M --> O[Facturacion]
    O --> S[Detalle de factura]
    K --> S

    R --> T[Cliente receptor]
```

*Figura 3. Trazabilidad conceptual de la cadena láctea. Elaboración propia.*

El esquema representa de manera simplificada el flujo de información y las condiciones de autorización de la materia prima para producción.

La leche rechazada o pendiente de aprobación no podrá utilizarse en los procesos productivos.

### 10.1. Trazabilidad hacia atrás

Permite identificar el productor, la finca, la recepción y el tanque de origen de la materia prima utilizada en un producto terminado.

El recorrido conceptual comprende:

1. Cliente.
2. Pedido.
3. Detalle del pedido.
4. Lote de producción.
5. Detalle del lote.
6. Almacenamiento.
7. Recepción de leche.
8. Asociación entre finca y productor.
9. Productor y finca de origen.

### 10.2. Trazabilidad hacia adelante

Permite identificar los lotes de producción, productos, pedidos, entregas y clientes asociados a una recepción de leche determinada.

El recorrido conceptual comprende:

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

### 10.3. Trazabilidad comercial

La trazabilidad comercial permite relacionar las cantidades solicitadas, entregadas y facturadas.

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

*Figura 4. Trazabilidad comercial del modelo relacional. Elaboración propia.*

Esta estructura facilita la identificación de los clientes que recibieron productos de un lote determinado y permite establecer controles sobre las cantidades solicitadas, entregadas y facturadas.

## 11. Criterios generales de diseño

### 11.1. Nomenclatura

Se adopta la convención snake_case para los nombres de entidades y atributos.

Ejemplos:

- productor
- centro_acopio
- recepcion_leche
- lote_produccion
- fecha_hora_recepcion

Los identificadores se representan mediante el prefijo id_, manteniendo la correspondencia entre el modelo entidad-relación y el esquema relacional.

### 11.2. Integridad de los datos

El diseño contempla la definición de:

- Claves primarias.
- Claves foráneas.
- Restricciones de unicidad.
- Campos obligatorios.
- Dominios y valores permitidos.
- Restricciones temporales.
- Validaciones de cantidades y capacidades.
- Controles de consistencia entre procesos relacionados.
- Restricciones semánticas.
- Controles transaccionales.

| Tipo de integridad | Aplicación |
|---|---|
| Integridad de entidad | Identificación única de cada registro mediante claves primarias. |
| Integridad referencial | Correspondencia entre registros relacionados mediante claves foráneas. |
| Integridad de dominio | Validación de tipos de datos, formatos y valores permitidos. |
| Integridad semántica | Cumplimiento de las reglas del negocio. |
| Integridad transaccional | Conservación de la consistencia durante operaciones relacionadas. |

### 11.3. Calidad de los datos

Se establecen siete dimensiones de calidad:

| Dimensión | Descripción |
|---|---|
| Exactitud | Correspondencia de los datos con los valores reales o de referencia. |
| Completitud | Presencia de la información obligatoria. |
| Consistencia | Ausencia de contradicciones entre registros relacionados. |
| Unicidad | Prevención de registros duplicados. |
| Validez | Cumplimiento de formatos, dominios y restricciones. |
| Oportunidad | Disponibilidad y actualización de la información en el momento requerido. |
| Trazabilidad | Capacidad de identificar el origen y recorrido de la información. |

### 11.4. Indicadores de calidad propuestos

| Indicador | Meta propuesta |
|---|---:|
| Exactitud de los datos | Mayor o igual al 99 % |
| Completitud de campos obligatorios | 100 % |
| Consistencia de registros | 100 % |
| Unicidad de registros | 100 % |
| Validez de los datos | 100 % |
| Oportunidad de actualización | Mayor o igual al 95 % |
| Trazabilidad de registros | 100 % |
| Concordancia de inventarios | Mayor o igual al 99 % |

Las metas corresponden a criterios propuestos para evaluar la calidad de los datos durante la futura implementación.

No representan resultados reales obtenidos mediante mediciones.

### 11.5. Normalización

El esquema relacional fue analizado mediante las tres primeras formas normales, con el propósito de reducir redundancias innecesarias y prevenir anomalías de inserción, actualización y eliminación.

El análisis se fundamenta en las dependencias funcionales y las claves candidatas identificadas para cada relación.

La conformidad definitiva con tercera forma normal requiere validar las dependencias semánticas y las restricciones comerciales pendientes.

### 11.6. Restricciones principales

| Proceso | Restricción |
|---|---|
| Productores y fincas | La recepción debe corresponder a una asociación existente entre productor y finca. |
| Administración | Se propone un único administrador por finca. |
| Recepción | La cantidad de leche recibida debe ser positiva. |
| Almacenamiento | No superar la cantidad recibida ni la capacidad disponible del tanque. |
| Centro de acopio | El tanque debe pertenecer al centro asociado a la recepción. |
| Calidad | La leche rechazada o pendiente no puede utilizarse en producción. |
| Rechazo | Registrar obligatoriamente el motivo cuando la leche sea rechazada. |
| Producción | No utilizar cantidades superiores a la materia prima disponible. |
| Vencimiento | La fecha de vencimiento debe ser posterior a la fecha de producción. |
| Inventarios | Las cantidades disponibles no pueden ser negativas. |
| Distribución | El tipo de ruta debe corresponder al proceso asociado. |
| Entregas | Las cantidades entregadas no pueden superar las solicitadas. |
| Facturación | Los detalles facturados deben pertenecer al pedido asociado a la factura. |
| Cantidades facturadas | No superar las cantidades solicitadas. |
| Impuestos | La tasa de impuesto debe encontrarse entre cero y uno. |
| Factura por pedido | Se propone permitir como máximo una factura por pedido. |
| Detalle de factura | Se propone permitir como máximo una línea de facturación por detalle de pedido. |
| Productos vencidos | No se permite el despacho de productos vencidos. |

### 11.7. Plan de pruebas

| Componente | Pruebas propuestas | Estado |
|---|---:|---|
| Integridad de los datos | 25 | Pendientes de ejecución |
| Calidad de los datos | 10 | Pendientes de ejecución |
| Total | 35 | Pendientes de ejecución |

Adicionalmente, se documentaron 12 consultas SQL ilustrativas para verificar diferentes condiciones de calidad e integridad.

Las consultas y pruebas deberán ejecutarse cuando se disponga de una base de datos implementada y de datos de prueba.

[Consultar documento de integridad y calidad](documentacion/integridad-calidad.md).

## 12. Estructura del repositorio

### 12.1. Estructura documental desarrollada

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

La estructura corresponde a los documentos desarrollados durante las actividades TID-A1 y TID-A2.

### 12.2. Descripción de los archivos

| Archivo | Finalidad |
|---|---|
| README.md | Presentación general, objetivos, resultados y navegación del proyecto. |
| bitacora.md | Seguimiento de actividades, decisiones, dificultades y avances. |
| requerimientos.md | Levantamiento de requerimientos y necesidades empresariales. |
| reglas-de-negocio.md | Definición de las reglas, restricciones y cardinalidades. |
| modelo-entidad-relacion.md | Representación gráfica de las entidades y relaciones. |
| esquema-relacional.md | Transformación al modelo lógico relacional. |
| dependencias-funcionales.md | Identificación de dependencias y claves candidatas. |
| normalizacion.md | Análisis de anomalías y formas normales. |
| integridad-calidad.md | Definición de restricciones, indicadores y pruebas propuestas. |
| justificacion-tecnica.md | Fundamentación de las decisiones de diseño. |

### 12.3. Control de versiones

GitHub se utiliza como herramienta central para:

- Almacenar la documentación del proyecto.
- Registrar las modificaciones realizadas.
- Mantener el historial de cambios.
- Facilitar el trabajo colaborativo.
- Identificar las versiones de los documentos.
- Conservar la trazabilidad de las decisiones.
- Organizar los entregables académicos.

Cada modificación debe contar con un mensaje de commit descriptivo que permita identificar la actividad realizada.

### 12.4. Versiones documentales

| Documento | Versión |
|---|---|
| README.md | 1.2 |
| requerimientos.md | 1.1 |
| reglas-de-negocio.md | 1.2 |
| modelo-entidad-relacion.md | 1.2 |
| esquema-relacional.md | 1.1 |
| dependencias-funcionales.md | 1.1 |
| normalizacion.md | 1.1 |
| integridad-calidad.md | 1.1 |
| justificacion-tecnica.md | 1.0 |
| bitacora.md | 1.1, pendiente de actualización definitiva |

### 12.5. Historial de versiones del README

| Versión | Fecha | Descripción |
|---|---|---|
| 1.1 | 7 de diciembre de 2026 | Actualización del proyecto conforme a las correcciones de TID-A1 y planificación de TID-A2. |
| 1.2 | 7 de diciembre de 2026 | Consolidación de los resultados de TID-A2, normalización, integridad, calidad, justificación técnica y navegación documental. |

## 13. Estado general del proyecto

| Actividad | Estado |
|---|---|
| Contextualización del problema | Completada |
| Levantamiento de requerimientos | Completada |
| Identificación de actores y necesidades | Completada |
| Documentación de reglas del negocio | Completada |
| Modelo entidad-relación preliminar | Completada |
| Corrección documental del modelo entidad-relación | Completada |
| Transformación al esquema relacional | Completada |
| Análisis de dependencias funcionales | Completada |
| Análisis de anomalías | Completada |
| Evaluación de primera forma normal | Completada documentalmente |
| Evaluación de segunda forma normal | Completada documentalmente |
| Evaluación de tercera forma normal | Completada bajo condiciones documentadas |
| Criterios de integridad | Documentados |
| Criterios de calidad | Documentados |
| Justificación técnica | Completada |
| Actualización del README | Completada |
| Actualización definitiva de la bitácora | Pendiente |
| Verificación final de los documentos | Pendiente |
| Validación definitiva del modelo | Pendiente |
| Entrega académica TID-A2 | Pendiente |
| Implementación física de la base de datos | Etapa posterior |
| Ejecución de pruebas de integridad y calidad | Etapa posterior |
| Medición real de indicadores de calidad | Etapa posterior |
| Integración con bases de datos no relacionales | Etapa posterior |
| Integración con servicios en la nube | Etapa posterior |

Actualmente, el proyecto se encuentra en la etapa de consolidación y revisión final del diseño conceptual y lógico de la base de datos relacional.

### 13.1. Avance por etapas

```mermaid
flowchart LR
    A[TID-A1] --> B[TID-A2]
    B --> C[Revision final]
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

*Figura 5. Estado de las etapas del proyecto integrador. Elaboración propia.*

### 13.2. Matriz de cumplimiento de TID-A2

| Requerimiento de la actividad | Evidencia documental | Estado |
|---|---|---|
| Transformar el modelo entidad-relación | esquema-relacional.md | Desarrollado |
| Definir claves primarias y foráneas | esquema-relacional.md | Desarrollado |
| Identificar claves candidatas | dependencias-funcionales.md | Desarrollado |
| Analizar dependencias funcionales | dependencias-funcionales.md | Desarrollado |
| Identificar anomalías | normalizacion.md | Desarrollado |
| Aplicar primera forma normal | normalizacion.md | Desarrollado |
| Aplicar segunda forma normal | normalizacion.md | Desarrollado |
| Evaluar tercera forma normal | normalizacion.md | Desarrollado bajo condiciones |
| Establecer criterios de integridad | integridad-calidad.md | Desarrollado |
| Establecer criterios de calidad | integridad-calidad.md | Desarrollado |
| Elaborar la justificación técnica | justificacion-tecnica.md | Desarrollado |
| Consolidar la documentación | README.md | Desarrollado |
| Registrar actividades y decisiones | bitacora.md | Pendiente de consolidación final |
| Verificar los entregables | Repositorio GitHub | Pendiente |

## 14. Decisiones pendientes de validación

Durante el proceso de diseño se identificaron decisiones que deberán revisarse con los integrantes del grupo.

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

Estas decisiones corresponden a propuestas de diseño y no representan hechos confirmados de la organización.

La validación de las reglas operativas permitirá establecer si se requieren ajustes adicionales en el esquema relacional.

## 15. Herramientas de trabajo

| Herramienta | Propósito | Estado |
|---|---|---|
| GitHub | Gestión del repositorio y control de versiones. | Utilizada |
| Markdown | Elaboración y organización de la documentación. | Utilizada |
| Mermaid | Representación gráfica de modelos y diagramas. | Utilizada |
| SQL | Definición de restricciones, consultas e implementación relacional. | Ejemplos documentados |
| PostgreSQL | Sistema gestor de bases de datos relacionales. | Propuesto |
| MongoDB | Almacenamiento de información no relacional y telemetría. | Propuesto |
| JSON | Representación de documentos para el componente no relacional. | Previsto |
| Servicios de computación en la nube | Integración, disponibilidad y escalabilidad. | Etapa posterior |

### 15.1. Arquitectura tecnológica propuesta

```mermaid
flowchart TD
    A[Procesos empresariales] --> B[PostgreSQL]
    C[Sensores y dispositivos] --> D[MongoDB]

    B --> E[Integracion de datos]
    D --> E

    E --> F[Servicios en la nube]
    F --> G[Consultas y reportes]
    G --> H[Trazabilidad y toma de decisiones]
```

*Figura 6. Arquitectura tecnológica conceptual propuesta. Elaboración propia.*

La selección de PostgreSQL y MongoDB corresponde a una propuesta preliminar.

La implementación y selección definitiva de las tecnologías dependerán de los requerimientos técnicos, académicos y de infraestructura de las siguientes etapas.

## 16. Conclusiones

El proyecto integrador de Lácteos del Valle S.A.S. permite aplicar los conocimientos relacionados con el diseño, la organización y la gestión de bases de datos en un contexto empresarial.

La actividad TID-A1 permitió identificar las necesidades de información, establecer los requerimientos, documentar las reglas del negocio y construir un modelo entidad-relación.

Las correcciones realizadas a partir de la retroalimentación docente fortalecieron la representación de los procesos de recepción, almacenamiento, calidad, producción, distribución y facturación.

Durante la actividad TID-A2 se desarrolló la transformación del modelo entidad-relación al esquema relacional, identificando las claves primarias, claves foráneas, claves candidatas y dependencias funcionales de las relaciones propuestas.

El análisis de anomalías permitió identificar situaciones que podrían generar redundancias, inconsistencias o pérdidas involuntarias de información.

La evaluación de la primera, segunda y tercera forma normal permitió fundamentar las decisiones de diseño y establecer una estructura lógica organizada, sujeta a la validación de las reglas semánticas pendientes.

Como resultado del análisis de normalización, se propuso incorporar una restricción de unicidad sobre el atributo id_detalle de detalle_factura, fortaleciendo la correspondencia entre los pedidos y las líneas facturadas.

El diseño consolidado contempla 23 entidades, 26 relaciones directas, 118 reglas del negocio, 23 claves primarias, 26 restricciones de clave foránea y 30 claves candidatas propuestas.

Asimismo, se definieron siete dimensiones de calidad, ocho indicadores y 35 pruebas propuestas para evaluar posteriormente el cumplimiento de las restricciones y condiciones documentadas.

La justificación técnica permite comprender las razones que sustentan la organización del modelo, la selección de los atributos y la definición de las relaciones y restricciones.

Como grupo, consideramos que el desarrollo de las actividades TID-A1 y TID-A2 constituye una base fundamental para la futura implementación de una solución tecnológica integrada, orientada a mejorar la gestión de la información y la trazabilidad de la cadena láctea.

El uso de GitHub facilita la organización de los entregables, el trabajo colaborativo, el seguimiento de las actividades y la conservación del historial de modificaciones.

Las decisiones pendientes deberán validarse antes de considerar definitivo el diseño relacional.

La implementación física, la ejecución de pruebas y la medición real de los indicadores permitirán comprobar posteriormente la efectividad de las restricciones de integridad y calidad propuestas.

El desarrollo progresivo del proyecto facilitará la futura integración de bases de datos relacionales, no relacionales y servicios en la nube.

## 17. Referencias

Bedoya Toro, P. A. (2026). [Retroalimentación del modelo entidad-relación del grupo 5 durante la sesión de clase, intervalo 00:41:26–01:03:58]. Institución Universitaria Antonio José Camacho.

Grupo 5. (2026). *Documento de requerimientos – TID-A1, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Reglas de negocio – TID-A1 y TID-A2, versión 1.2*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Modelo entidad-relación corregido – TID-A1 y TID-A2, versión 1.2*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Esquema relacional – TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Análisis de dependencias funcionales – TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Análisis de anomalías y normalización – TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Criterios de integridad y calidad de los datos – TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Justificación técnica del esquema relacional normalizado – TID-A2, versión 1.0*. Proyecto integrador Lácteos del Valle S.A.S.

Mermaid. (s. f.). *Mermaid documentation*. https://mermaid.js.org/

PostgreSQL Global Development Group. (s. f.). *PostgreSQL documentation*. https://www.postgresql.org/docs/

MongoDB. (s. f.). *MongoDB documentation*. https://www.mongodb.com/docs/

---

## 18. Actividad TID-A3 – Implementación física de la base de datos

**Periodo:** 12 al 18 de diciembre de 2026.  
**Fecha de implementación:** 14 de diciembre de 2026.  
**Fecha de entrega:** 18 de diciembre de 2026.  
**Tiempo estimado:** 3,5 horas.  
**Estado:** Implementación física realizada y documentación publicada en GitHub.

### 18.1. Objetivo de la actividad

Implementar la estructura física de la base de datos relacional de Lácteos del Valle S.A.S. mediante PostgreSQL, aplicando los conocimientos adquiridos durante las etapas de modelado conceptual, transformación relacional, normalización e integridad de los datos.

### 18.2. Entorno tecnológico

| Componente | Tecnología |
|---|---|
| Sistema gestor de base de datos | PostgreSQL 18 |
| Herramienta de administración | pgAdmin 4 |
| Base de datos | lacteos_del_valle |
| Esquema | public |
| Lenguaje | SQL |
| Sistema operativo | Windows |
| Control de versiones | GitHub |
| Rama principal | main |

### 18.3. Actividades desarrolladas

- Creación de la base de datos lacteos_del_valle.
- Implementación de las 23 tablas del esquema relacional.
- Definición de tipos de datos.
- Implementación de claves primarias simples y compuestas.
- Implementación de claves foráneas.
- Definición de restricciones de integridad.
- Configuración de acciones referenciales.
- Creación de índices.
- Creación de vistas SQL.
- Incorporación de datos simulados.
- Verificación de la estructura física.
- Validación de restricciones seleccionadas.
- Consulta de planes de ejecución.
- Generación del diccionario de datos.
- Exportación de las restricciones de integridad.
- Generación de scripts SQL.
- Publicación de los entregables en GitHub.
- Actualización de la bitácora y del README.

### 18.4. Resultados de la implementación

| Elemento | Cantidad |
|---|---:|
| Base de datos | 1 |
| Tablas implementadas | 23 |
| Claves primarias simples | 20 |
| Claves primarias compuestas | 3 |
| Total de claves primarias | 23 |
| Claves foráneas | 26 |
| Índices explícitos contenidos en el DDL publicado | 26 |
| Vistas SQL | 5 |
| Scripts SQL publicados | 2 |
| Archivos CSV publicados | 2 |

### 18.5. Tablas implementadas

| Componente | Tablas | Cantidad |
|---|---|---:|
| Origen de la materia prima | productor, finca, finca_productor | 3 |
| Acopio y almacenamiento | centro_acopio, tanque, recepcion_leche, almacenamiento | 4 |
| Control de calidad | tipo_prueba, prueba_calidad | 2 |
| Producción | producto, lote_produccion, detalle_lote, insumo, consumo_insumo | 5 |
| Inventarios | inventario | 1 |
| Comercialización | cliente, pedido, detalle_pedido | 3 |
| Distribución | ruta, entrega, detalle_entrega | 3 |
| Facturación | factura, detalle_factura | 2 |
| Total | | 23 |

### 18.6. Tipos de datos

| Tipo de dato | Aplicación |
|---|---|
| INTEGER | Identificadores y claves. |
| VARCHAR | Nombres, documentos, códigos y estados. |
| TEXT | Descripciones y observaciones. |
| NUMERIC | Cantidades, capacidades, temperaturas y valores monetarios. |
| BOOLEAN | Condiciones lógicas. |
| DATE | Fechas de producción y vencimiento. |
| TIMESTAMP | Fechas y horas de los procesos empresariales. |

### 18.7. Restricciones de integridad

La implementación física incorpora los siguientes mecanismos:

| Restricción | Finalidad |
|---|---|
| PRIMARY KEY | Identificar de manera única cada registro. |
| FOREIGN KEY | Garantizar la integridad referencial. |
| NOT NULL | Establecer la obligatoriedad de los atributos. |
| UNIQUE | Evitar valores duplicados. |
| CHECK | Validar condiciones y valores permitidos. |
| DEFAULT | Asignar valores predeterminados. |
| GENERATED BY DEFAULT AS IDENTITY | Generar identificadores automáticamente. |

### 18.8. Acciones referenciales

| Acción | Finalidad |
|---|---|
| ON UPDATE CASCADE | Propagar los cambios de las claves referenciadas hacia los registros relacionados. |
| ON DELETE RESTRICT | Impedir la eliminación de registros que mantienen relaciones dependientes. |

Estas acciones contribuyen a conservar la consistencia de la información entre las tablas.

### 18.9. Índices

Se incorporaron índices sobre atributos utilizados en claves foráneas, búsquedas y consultas frecuentes.

Entre los atributos considerados se encuentran:

- Identificación de productores y clientes.
- Relaciones entre fincas y productores.
- Fechas de recepción de leche.
- Relaciones entre recepciones y almacenamiento.
- Relaciones entre productos y lotes.
- Fechas de vencimiento.
- Ubicaciones de inventario.
- Fechas de pedidos y facturación.
- Relaciones entre pedidos, entregas y facturas.

El archivo DDL publicado contiene 26 índices explícitos, adicionales a los índices generados automáticamente por las restricciones de clave primaria y unicidad.

No se presentan porcentajes de mejora de rendimiento debido a que no se dispone de mediciones comparativas documentadas.

### 18.10. Vistas SQL implementadas

| Vista | Descripción |
|---|---|
| vw_recepcion_leche | Consulta de recepciones de leche, productores, fincas y centros de acopio. |
| vw_control_calidad | Consulta de resultados de las pruebas de calidad. |
| vw_inventario_productos | Consulta de existencias de productos por lote y ubicación. |
| vw_resumen_pedidos | Consulta de valores asociados a los pedidos. |
| vw_resumen_facturacion | Consulta de subtotales, impuestos y valores totales facturados. |

Las vistas permiten simplificar las consultas y facilitar el acceso a la información relacionada con los procesos empresariales.

### 18.11. Datos de ejemplo

Se incorporaron datos simulados en las 23 tablas de la base de datos para representar los procesos de la cadena láctea.

Los registros comprenden:

- Productores y fincas.
- Centros de acopio y tanques.
- Rutas de recolección y distribución.
- Recepciones de leche.
- Pruebas de calidad.
- Almacenamiento.
- Productos y lotes de producción.
- Insumos y consumos.
- Inventarios.
- Clientes y pedidos.
- Entregas.
- Facturación.

La información registrada tiene una finalidad exclusivamente académica y no corresponde a datos empresariales reales.

### 18.12. Diccionario de datos

El diccionario de datos documenta las características de los atributos correspondientes a las tablas implementadas.

Este documento facilita la identificación de los nombres de las tablas, atributos, tipos de datos, obligatoriedad y demás características de la estructura física.

[Consultar diccionario de datos](diccionario_datos.csv).

### 18.13. Documentación de restricciones

Se generó un archivo CSV que permite consultar las restricciones de integridad registradas durante la implementación.

[Consultar restricciones de integridad](restricciones_integridad.csv).

### 18.14. Planes de ejecución

Durante la implementación se utilizaron instrucciones EXPLAIN ANALYZE para consultar los planes de ejecución de consultas SQL.

Esta herramienta permite identificar las operaciones realizadas por PostgreSQL y analizar aspectos relacionados con el acceso a los datos.

No se presentan tiempos específicos ni resultados comparativos de rendimiento debido a que estos no quedaron documentados.

### 18.15. Entregables de TID-A3

| Archivo | Descripción | Estado |
|---|---|---|
| [01_estructura.sql](01_estructura.sql) | Script DDL de la estructura física. | Publicado |
| [02_datos_prueba.sql](02_datos_prueba.sql) | Script de datos simulados. | Publicado |
| [diccionario_datos.csv](diccionario_datos.csv) | Diccionario de datos. | Publicado |
| [restricciones_integridad.csv](restricciones_integridad.csv) | Registro de restricciones de integridad. | Publicado |
| [bitacora.md](bitacora.md) | Registro de actividades y resultados. | Actualizado |
| [README.md](README.md) | Presentación general del proyecto. | Actualizado al guardar esta versión |

### 18.16. Estructura actualizada del repositorio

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

### 18.17. Metodología de implementación

```mermaid
flowchart TD
    A[Modelo entidad relacion] --> B[Esquema relacional]
    B --> C[Normalizacion]
    C --> D[Creacion de base de datos]
    D --> E[Creacion de tablas]
    E --> F[Claves y restricciones]
    F --> G[Indices]
    G --> H[Vistas SQL]
    H --> I[Datos simulados]
    I --> J[Diccionario de datos]
    J --> K[Exportacion de scripts]
    K --> L[Publicacion en GitHub]
    L --> M[Actualizacion documental]
```

*Figura 7. Metodología de implementación física. Elaboración propia.*

### 18.18. Matriz de cumplimiento de TID-A3

| Requerimiento | Evidencia | Estado |
|---|---|---|
| Implementar la estructura física. | PostgreSQL y pgAdmin. | Realizado |
| Crear las tablas. | 01_estructura.sql | Realizado |
| Definir tipos de datos. | 01_estructura.sql | Realizado |
| Implementar claves primarias y foráneas. | 01_estructura.sql | Realizado |
| Incorporar restricciones de integridad. | Scripts SQL y archivo CSV. | Realizado |
| Definir acciones referenciales. | 01_estructura.sql | Realizado |
| Incorporar índices. | 01_estructura.sql | Realizado |
| Crear vistas SQL. | 01_estructura.sql | Realizado |
| Incorporar datos de ejemplo. | 02_datos_prueba.sql | Realizado |
| Consultar planes de ejecución. | EXPLAIN ANALYZE | Ejecutado sin resultados cuantitativos documentados |
| Generar scripts DDL. | 01_estructura.sql | Realizado |
| Elaborar el diccionario de datos. | diccionario_datos.csv | Realizado |
| Actualizar la bitácora. | bitacora.md | Realizado |
| Publicar los entregables. | Repositorio GitHub | Realizado |
| Entrega académica. | Plataforma académica | Pendiente |

### 18.19. Estado actualizado del proyecto

| Etapa | Estado |
|---|---|
| TID-A1 – Levantamiento de requerimientos y modelado conceptual | Desarrollada |
| TID-A2 – Transformación y normalización | Desarrollada |
| TID-A3 – Implementación física | Realizada |
| Validación definitiva de las reglas del negocio | Pendiente |
| Ejecución completa del plan de pruebas | Pendiente |
| Medición real de indicadores de calidad | Pendiente |
| Integración con bases de datos no relacionales | Etapa posterior |
| Integración con servicios en la nube | Etapa posterior |

```mermaid
flowchart LR
    A[TID-A1] --> B[TID-A2]
    B --> C[TID-A3]
    C --> D[Entrega academica]
    D --> E[Integracion no relacional]
    E --> F[Integracion en la nube]

    classDef desarrollado fill:#d4edda,stroke:#198754,color:#155724
    classDef pendiente fill:#fff3cd,stroke:#ffc107,color:#664d03
    classDef posterior fill:#e9ecef,stroke:#6c757d,color:#343a40

    class A,B,C desarrollado
    class D pendiente
    class E,F posterior
```

*Figura 8. Estado actualizado del proyecto integrador. Elaboración propia.*

### 18.20. Alcance y limitaciones

La implementación física corresponde a una solución académica desarrollada a partir del diseño conceptual y lógico del proyecto.

No se considera que las 118 reglas del negocio estén completamente automatizadas ni aprobadas definitivamente.

Durante la jornada se trabajaron tres restricciones adicionales relacionadas con:

- La existencia de como máximo un administrador por finca.
- La unicidad del número de acta de recepción.
- La unicidad de la identificación de los clientes.

Estas tres restricciones no aparecen en el archivo 01_estructura.sql publicado. Por lo tanto, existe una diferencia documental entre los ajustes realizados durante la jornada y el script DDL exportado.

No se certifica la ejecución completa de las 35 pruebas propuestas durante TID-A2.

Los datos utilizados son simulados y no permiten establecer indicadores reales de calidad empresarial.

La integración con MongoDB y los servicios de computación en la nube no forma parte de la implementación física realizada durante esta actividad.

### 18.21. Control de versiones

| Versión | Fecha | Descripción |
|---|---|---|
| 1.3 | 14 de diciembre de 2026 | Incorporación de la implementación física, scripts SQL, índices, vistas, diccionario de datos y restricciones de integridad. |

### 18.22. Conclusiones de TID-A3

Durante el desarrollo de TID-A3 se implementó la estructura física de la base de datos relacional del proyecto Lácteos del Valle S.A.S. mediante PostgreSQL y pgAdmin.

La implementación permitió materializar el esquema relacional compuesto por 23 tablas, 23 claves primarias y 26 claves foráneas.

Se incorporaron tipos de datos, restricciones de integridad, acciones referenciales, índices y cinco vistas SQL.

Asimismo, se generaron los scripts SQL, el diccionario de datos y el registro de restricciones de integridad.

Los entregables fueron publicados en GitHub, facilitando la consulta de la estructura física y el seguimiento del proyecto.

Esta actividad constituye un avance en la construcción de una solución integrada para la gestión y trazabilidad de la cadena láctea.

La presente sección actualiza el estado histórico registrado durante TID-A1 y TID-A2, conservando la documentación de las etapas anteriores.

---


## Documentación del proyecto

### Actividad TID-A1

- [Documento de requerimientos](documentacion/requerimientos.md).
- [Reglas del negocio](documentacion/reglas-de-negocio.md).
- [Modelo entidad-relación](modelado/modelo-entidad-relacion.md).

### Actividad TID-A2

- [Esquema relacional](modelado/esquema-relacional.md).
- [Dependencias funcionales](modelado/dependencias-funcionales.md).
- [Anomalías y normalización](modelado/normalizacion.md).
- [Integridad y calidad](documentacion/integridad-calidad.md).
- [Justificación técnica](documentacion/justificacion-tecnica.md).

### Seguimiento

- [Bitácora de trabajo](bitacora.md).
- 
### Actividad TID-

- [Script DDL – Estructura física](01_estructura.sql).
- [Script de datos de ejemplo](02_datos_prueba.sql).
- [Diccionario de datos](diccionario_datos.csv).
- [Restricciones de integridad](restricciones_integridad.csv).
- [Bitácora de implementación](bitacora.md).
---

**Institución Universitaria Antonio José Camacho**

**Especialización en Gestión de Bases de Datos**

**Proyecto integrador – Grupo 5**

**Lácteos del Valle S.A.S.**

Santiago de Cali, Colombia – 2026
