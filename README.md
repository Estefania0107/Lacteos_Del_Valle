
# Plataforma de gestión y trazabilidad de la cadena láctea

## Lácteos del Valle S.A.S.

### Proyecto integrador – Grupo 5

**Institución:** Institución Universitaria Antonio José Camacho  
**Programa:** Especialización en Gestión de Bases de Datos  
**Asignatura:** Modelado y Construcción de Bases de Datos Relacionales  
**Docente:** Paola Andrea Bedoya Toro  
**Periodo:** 2026-2027  
**Ciudad:** Santiago de Cali, Colombia  
**Versión:** 1.1  
**Última actualización:** 7 de diciembre de 2026  

### Integrantes

- Estefanía Garcés Mejía.
- María Catalina Dinas Mina.
- Handryk Ferney Riascos Mosquera.

---

## 1. Introducción

El presente proyecto integrador tiene como propósito diseñar y desarrollar una solución tecnológica orientada a la transformación digital de Lácteos del Valle S.A.S., mediante una arquitectura de datos integrada, segura y escalable.

La solución busca fortalecer la gestión de la información, garantizar la trazabilidad de la cadena láctea y facilitar la toma de decisiones empresariales mediante la integración de bases de datos relacionales, no relacionales y servicios de computación en la nube.

El proyecto se desarrolla progresivamente mediante actividades académicas que comprenden el levantamiento de requerimientos, el modelado conceptual, la normalización de datos, la definición de restricciones de integridad y la posterior implementación de los componentes tecnológicos.

## 2. Contextualización del problema

Lácteos del Valle S.A.S. es una empresa ficticia del sector agroindustrial del Valle del Cauca, dedicada al acopio, procesamiento, transformación y comercialización de leche y sus derivados, entre ellos yogur, queso y mantequilla.

La organización cuenta con productores de leche, fincas, centros de acopio, una planta de procesamiento y una red de distribución hacia supermercados, tiendas y clientes institucionales.

Durante sus operaciones se genera información relacionada con la recepción de materia prima, el almacenamiento en tanques, las pruebas de calidad, los lotes de producción, los inventarios, los pedidos, las entregas y la facturación.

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
- Aplicar la primera, segunda y tercera forma normal.
- Establecer criterios de integridad, consistencia y calidad de los datos.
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

## 8. Actividad TID-A1 – Levantamiento de requerimientos y modelado preliminar

**Periodo:** 28 de noviembre al 4 de diciembre de 2026.  
**Fecha de entrega sugerida:** 4 de diciembre de 2026.  
**Tiempo estimado:** 3,5 horas.  
**Fecha de actualización:** 7 de diciembre de 2026.  
**Estado:** Documentación corregida, pendiente de validación final.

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
- [ ] Actualización de la bitácora con las correcciones realizadas.
- [ ] Validación final del modelo corregido.

### 8.3. Documentación

| Documento | Descripción |
|---|---|
| [Documento de requerimientos](documentacion/requerimientos.md) | Contexto empresarial, actores, necesidades, requerimientos, entidades y atributos. |
| [Reglas de negocio y cardinalidades](documentacion/reglas-de-negocio.md) | Reglas, relaciones, cardinalidades y restricciones de integridad. |
| [Modelo entidad-relación corregido](modelado/modelo-entidad-relacion.md) | Representación gráfica del modelo actualizado mediante Mermaid. |
| [Bitácora de trabajo](bitacora.md) | Registro de actividades, decisiones, dificultades y avances del proyecto. |

### 8.4. Resultados de la actividad

| Elemento | Versión inicial | Versión corregida |
|---|---:|---:|
| Entidades | 18 | 23 |
| Relaciones | 19 | 26 |
| Reglas del negocio | 18 | 106 |
| Nomenclatura | Preliminar | snake_case |
| Facturación | No incluida | Incluida |
| Distribución de recepciones entre tanques | No representada | Representada |
| Asociación entre productores y fincas | Directa | Entidad asociativa |
| Clasificación de pruebas de calidad | Atributo | Entidad independiente |
| Trazabilidad | Preliminar | Ampliada |

Las cifras de la versión corregida corresponden a la propuesta documental actual y están sujetas a la validación final del grupo.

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

### 8.6. Entidades del modelo corregido

| Componente | Entidades |
|---|---|
| Origen de la materia prima | productor, finca, finca_productor |
| Acopio y almacenamiento | centro_acopio, tanque, recepcion_leche, almacenamiento |
| Control de calidad | tipo_prueba, prueba_calidad |
| Producción | producto, lote_produccion, detalle_lote, insumo, consumo_insumo |
| Inventarios | inventario |
| Comercialización | cliente, pedido, detalle_pedido |
| Distribución | ruta, entrega, detalle_entrega |
| Facturación | factura, detalle_factura |

**Total de entidades propuestas: 23.**

## 9. Actividad TID-A2 – Transformación y normalización del modelo relacional

**Fecha de entrega:** 11 de diciembre de 2026.  
**Estado:** En desarrollo.  
**Entregable principal:** Esquema relacional normalizado y justificación técnica.

### 9.1. Objetivo de la actividad

Transformar el modelo entidad-relación corregido en un esquema relacional normalizado, analizando las dependencias funcionales, las anomalías de los datos y las formas normales, para establecer criterios de integridad y calidad de la información.

### 9.2. Actividades por desarrollar

- Transformar las entidades del modelo conceptual en relaciones o tablas.
- Definir las claves primarias y candidatas.
- Establecer las claves foráneas simples y compuestas.
- Resolver las relaciones de muchos a muchos.
- Definir los atributos y dominios de cada relación.
- Identificar las dependencias funcionales.
- Analizar las anomalías de inserción, actualización y eliminación.
- Aplicar la primera forma normal (1FN).
- Aplicar la segunda forma normal (2FN).
- Aplicar la tercera forma normal (3FN).
- Establecer criterios de integridad de entidad, referencial y de dominio.
- Establecer criterios de calidad de los datos.
- Elaborar la justificación técnica del esquema relacional.
- Documentar las decisiones adoptadas durante la normalización.

### 9.3. Entregables

- [ ] Esquema relacional.
- [ ] Identificación de claves primarias, candidatas y foráneas.
- [ ] Análisis de dependencias funcionales.
- [ ] Análisis de anomalías de los datos.
- [ ] Aplicación y justificación de la primera forma normal.
- [ ] Aplicación y justificación de la segunda forma normal.
- [ ] Aplicación y justificación de la tercera forma normal.
- [ ] Definición de criterios de integridad.
- [ ] Definición de criterios de calidad.
- [ ] Justificación técnica.
- [ ] Actualización de la bitácora.
- [ ] Revisión final de los entregables.

### 9.4. Documentación prevista

| Archivo previsto | Descripción | Estado |
|---|---|---|
| modelado/esquema-relacional.md | Transformación del modelo entidad-relación al esquema relacional. | Pendiente |
| modelado/dependencias-funcionales.md | Identificación y análisis de las dependencias funcionales y claves candidatas. | Pendiente |
| modelado/normalizacion.md | Análisis de anomalías y aplicación de las tres primeras formas normales. | Pendiente |
| documentacion/integridad-calidad.md | Restricciones de integridad y criterios de calidad de los datos. | Pendiente |
| documentacion/justificacion-tecnica.md | Fundamentación de las decisiones adoptadas durante el diseño relacional. | Pendiente |

Los enlaces a estos documentos se incorporarán cuando los archivos sean creados y revisados.

## 10. Trazabilidad de la cadena láctea

La solución propuesta busca conservar la relación entre la materia prima, los procesos de transformación y los productos comercializados.

```mermaid
flowchart TD
    A[Productores y fincas] --> B[Recepcion de leche]
    B --> C[Almacenamiento en tanques]
    B --> D[Pruebas de calidad]
    D --> E{Materia prima aprobada}
    E -->|No| F[Registro de rechazo]
    E -->|Si| G[Produccion autorizada]
    C --> G
    G --> H[Lotes de produccion]
    H --> I[Inventarios]
    I --> J[Pedidos]
    J --> K[Entregas]
    J --> L[Facturacion]
    K --> M[Clientes]
```

El esquema representa de manera simplificada el flujo de información y la autorización de la materia prima para producción.

### 10.1. Trazabilidad hacia atrás

Permite identificar el productor, la finca, la recepción y el tanque de origen de la materia prima utilizada en un producto terminado.

### 10.2. Trazabilidad hacia adelante

Permite identificar los lotes de producción, productos, pedidos, entregas y clientes asociados a una recepción de leche determinada.

## 11. Criterios generales de diseño

### 11.1. Nomenclatura

Se adopta la convención snake_case para los nombres de entidades y atributos.

Ejemplos:

- productor
- centro_acopio
- recepcion_leche
- lote_produccion
- fecha_hora_recepcion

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

### 11.3. Calidad de los datos

Se tendrán en cuenta las siguientes dimensiones:

- Exactitud.
- Completitud.
- Consistencia.
- Unicidad.
- Validez.
- Actualidad.

### 11.4. Normalización

El esquema relacional será analizado mediante las tres primeras formas normales, con el propósito de reducir redundancias innecesarias y prevenir anomalías de inserción, actualización y eliminación.

El cumplimiento de estas formas normales deberá demostrarse mediante el análisis de las dependencias funcionales y las claves candidatas de cada relación.

## 12. Estructura del repositorio

### 12.1. Estructura actual

```text
Lacteos_Del_Valle/
├── README.md
├── bitacora.md
├── documentacion/
│   ├── requerimientos.md
│   └── reglas-de-negocio.md
└── modelado/
    └── modelo-entidad-relacion.md
```

### 12.2. Estructura prevista para la entrega TID-A2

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

La estructura prevista se completará progresivamente durante el desarrollo de la actividad TID-A2.

## 13. Estado general del proyecto

| Actividad | Estado |
|---|---|
| Contextualización del problema | Completada |
| Levantamiento de requerimientos | Completada |
| Identificación de actores y necesidades | Completada |
| Documentación de reglas del negocio | Completada |
| Modelo entidad-relación preliminar | Completada |
| Corrección documental del modelo entidad-relación | Completada |
| Validación final del modelo corregido | Pendiente |
| Transformación al esquema relacional | Pendiente |
| Análisis de dependencias funcionales | Pendiente |
| Análisis de anomalías | Pendiente |
| Normalización hasta tercera forma normal | Pendiente |
| Criterios de integridad y calidad | Pendiente |
| Justificación técnica | Pendiente |
| Implementación física de la base de datos | Etapa posterior |
| Integración con bases de datos no relacionales | Etapa posterior |
| Integración con servicios en la nube | Etapa posterior |

Actualmente, el proyecto se encuentra en la transición entre el modelado conceptual y el diseño lógico de la base de datos relacional.

## 14. Decisiones pendientes de validación

Durante el proceso de diseño se identificaron decisiones que deberán revisarse con los integrantes del grupo:

- Asociación de productores con múltiples fincas.
- Asignación de un único administrador por finca.
- Utilización de diferentes registros de almacenamiento en un mismo lote.
- Gestión de inventarios en múltiples ubicaciones.
- Manejo de entregas parciales.
- Restricción de una factura por pedido.
- Parámetros de aceptación de las pruebas de calidad.
- Disposición de la leche rechazada.
- Control de salidas parciales, pérdidas y movimientos entre tanques.
- Identificación de recorridos individuales de las rutas.

Estas decisiones corresponden a propuestas de diseño y no representan hechos confirmados de la organización.

## 15. Herramientas de trabajo

| Herramienta | Propósito |
|---|---|
| GitHub | Gestión del repositorio y control de versiones. |
| Markdown | Elaboración y organización de la documentación. |
| Mermaid | Representación gráfica de modelos y diagramas. |
| SQL | Implementación y consulta de la base de datos relacional en etapas posteriores. |
| JSON | Representación de documentos para el componente no relacional. |

## 16. Conclusiones

El proyecto integrador de Lácteos del Valle S.A.S. permite aplicar los conocimientos relacionados con el diseño, la organización y la gestión de bases de datos en un contexto empresarial.

La actividad TID-A1 permitió identificar las necesidades de información, establecer los requerimientos, documentar las reglas del negocio y construir un modelo entidad-relación.

Las correcciones realizadas fortalecen la representación de los procesos de recepción, almacenamiento, calidad, producción, distribución y facturación.

La actividad TID-A2 permitirá transformar el modelo corregido en un esquema relacional normalizado, estableciendo las condiciones necesarias para garantizar la integridad, consistencia y calidad de la información.

El desarrollo progresivo del proyecto facilitará la futura integración de bases de datos relacionales, no relacionales y servicios en la nube.

## 17. Referencias

Bedoya Toro, P. A. (2026). *Proyecto integrador y Saber 1: Modelado y normalización de datos relacionales*. Institución Universitaria Antonio José Camacho.

Bedoya Toro, P. A. (2026). *Plataforma de gestión y trazabilidad para la cadena láctea*. Institución Universitaria Antonio José Camacho.

Bedoya Toro, P. A. (2026). *Retroalimentación del modelo entidad-relación del grupo 5* [Sesión de clase, intervalo 00:41:26–01:03:58]. Institución Universitaria Antonio José Camacho.

Grupo 5. (2026). *Documento de requerimientos – TID-A1, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Reglas de negocio – TID-A1 y TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

Grupo 5. (2026). *Modelo entidad-relación corregido – TID-A1 y TID-A2, versión 1.1*. Proyecto integrador Lácteos del Valle S.A.S.

---

**Institución Universitaria Antonio José Camacho**

**Proyecto integrador – Grupo 5**

Santiago de Cali, Colombia – 2026
