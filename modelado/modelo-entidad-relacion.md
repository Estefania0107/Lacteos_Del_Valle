
# Modelo entidad-relación preliminar – TID-A1

## Lácteos del Valle S.A.S.

**Asignatura:** Modelado y Construcción de Bases de Datos Relacionales  
**Versión:** 1.0  
**Estado:** Preliminar, pendiente de validación  
**Herramienta de modelado:** Mermaid  

---

## 1. Introducción

El modelo entidad-relación preliminar representa la estructura de información necesaria para gestionar los procesos empresariales de Lácteos del Valle S.A.S.

Su construcción se fundamenta en el levantamiento de requerimientos, la identificación de entidades y atributos, las reglas de negocio y las cardinalidades previamente documentadas.

El modelo busca establecer los vínculos necesarios para garantizar la trazabilidad de la materia prima desde su origen hasta la comercialización de los productos terminados.

## 2. Objetivo

Representar gráficamente las entidades, atributos, identificadores y relaciones que intervienen en los procesos de acopio, recepción, calidad, producción, inventarios, distribución y comercialización de la cadena láctea.

## 3. Modelo entidad-relación

```mermaid
erDiagram

    PRODUCTOR {
        int id_productor PK
        string documento
        string nombre
        string telefono
        string correo
        string estado
    }

    FINCA {
        int id_finca PK
        int id_productor FK
        string nombre
        string municipio
        string direccion
        decimal capacidad_produccion
    }

    CENTRO_ACOPIO {
        int id_centro PK
        string nombre
        string municipio
        string direccion
        decimal capacidad_almacenamiento
    }

    TANQUE {
        int id_tanque PK
        int id_centro FK
        string codigo_tanque
        decimal capacidad_litros
        string estado
    }

    RECEPCION_LECHE {
        int id_recepcion PK
        int id_finca FK
        int id_tanque FK
        int id_ruta FK
        datetime fecha_hora_recepcion
        decimal cantidad_litros
        decimal temperatura_recepcion
        string estado
    }

    PRUEBA_CALIDAD {
        int id_prueba PK
        int id_recepcion FK
        datetime fecha_hora
        string tipo_prueba
        string resultado
        string unidad_medida
        string estado_aprobacion
    }

    PRODUCTO {
        int id_producto PK
        string nombre
        string descripcion
        string categoria
        string unidad_medida
        decimal precio_referencia
    }

    LOTE_PRODUCCION {
        int id_lote PK
        int id_producto FK
        string codigo_lote UK
        date fecha_produccion
        date fecha_vencimiento
        decimal cantidad_producida
        string estado
    }

    DETALLE_LOTE {
        int id_lote PK, FK
        int id_recepcion PK, FK
        decimal cantidad_litros_utilizados
    }

    INSUMO {
        int id_insumo PK
        string nombre
        string descripcion
        string unidad_medida
    }

    CONSUMO_INSUMO {
        int id_consumo PK
        int id_lote FK
        int id_insumo FK
        decimal cantidad_utilizada
    }

    INVENTARIO {
        int id_inventario PK
        int id_lote FK
        string ubicacion
        decimal cantidad_disponible
        datetime fecha_actualizacion
    }

    CLIENTE {
        int id_cliente PK
        string identificacion
        string nombre
        string tipo_cliente
        string direccion
        string telefono
        string correo
    }

    PEDIDO {
        int id_pedido PK
        int id_cliente FK
        date fecha_pedido
        string estado
    }

    DETALLE_PEDIDO {
        int id_detalle PK
        int id_pedido FK
        int id_lote FK
        decimal cantidad
        decimal precio_unitario
    }

    RUTA {
        int id_ruta PK
        string origen
        string destino
        string tipo_ruta
        string descripcion
    }

    ENTREGA {
        int id_entrega PK
        int id_pedido FK
        int id_ruta FK
        datetime fecha_entrega
        string estado
    }

    DETALLE_ENTREGA {
        int id_entrega PK, FK
        int id_detalle PK, FK
        decimal cantidad_entregada
    }

    PRODUCTOR ||..o{ FINCA : administra
    FINCA ||..o{ RECEPCION_LECHE : suministra
    CENTRO_ACOPIO ||..o{ TANQUE : contiene
    TANQUE ||..o{ RECEPCION_LECHE : almacena
    RUTA ||..o{ RECEPCION_LECHE : recolecta
    RECEPCION_LECHE ||..o{ PRUEBA_CALIDAD : recibe
    RECEPCION_LECHE ||--o{ DETALLE_LOTE : aporta
    LOTE_PRODUCCION ||--o{ DETALLE_LOTE : utiliza
    PRODUCTO ||..o{ LOTE_PRODUCCION : identifica
    LOTE_PRODUCCION ||..o{ CONSUMO_INSUMO : registra
    INSUMO ||..o{ CONSUMO_INSUMO : participa
    LOTE_PRODUCCION ||..o{ INVENTARIO : genera
    CLIENTE ||..o{ PEDIDO : realiza
    PEDIDO ||..o{ DETALLE_PEDIDO : contiene
    LOTE_PRODUCCION ||..o{ DETALLE_PEDIDO : abastece
    PEDIDO ||..o{ ENTREGA : origina
    RUTA ||..o{ ENTREGA : distribuye
    ENTREGA ||--o{ DETALLE_ENTREGA : contiene
    DETALLE_PEDIDO ||--o{ DETALLE_ENTREGA : corresponde
```

*Figura 1. Modelo entidad-relación preliminar de Lácteos del Valle S.A.S. Elaboración propia mediante Mermaid.*

## 4. Convenciones del modelo

| Convención | Significado |
|---|---|
| PK | Llave primaria. |
| FK | Llave foránea. |
| UK | Restricción de unicidad. |
| PK, FK | Atributo que forma parte de una llave primaria y referencia otra entidad. |
| Exactamente uno | Participación obligatoria de una entidad. |
| Cero o muchos | Participación opcional de múltiples registros. |
| Línea continua | Relación identificadora. |
| Línea discontinua | Relación no identificadora. |

Los tipos de datos representados son preliminares y no corresponden todavía a la implementación física de un sistema gestor de bases de datos específico.

## 5. Componentes del modelo

| Componente | Entidades |
|---|---|
| Origen de la materia prima | Productor, Finca |
| Acopio y recepción | Centro_Acopio, Tanque, Recepcion_Leche |
| Control de calidad | Prueba_Calidad |
| Producción | Producto, Lote_Produccion, Detalle_Lote, Insumo, Consumo_Insumo |
| Inventarios | Inventario |
| Comercialización | Cliente, Pedido, Detalle_Pedido |
| Distribución | Ruta, Entrega, Detalle_Entrega |

## 6. Trazabilidad de la cadena láctea

El siguiente esquema representa el recorrido conceptual de la información desde el origen de la materia prima hasta la entrega de los productos terminados.

```mermaid
flowchart TD

    A[Productor] --> B[Finca]
    B --> C[Recepcion de leche]
    D[Centro de acopio] --> E[Tanque]
    E --> C
    C --> F[Pruebas de calidad]
    C --> G[Detalle del lote]
    G --> H[Lote de produccion]
    I[Producto] --> H
    H --> J[Inventario]
    H --> K[Detalle del pedido]
    L[Cliente] --> M[Pedido]
    M --> K
    M --> N[Entrega]
    K --> O[Detalle de entrega]
    N --> O
    O --> P[Identificacion del cliente receptor]
```

*Figura 2. Recorrido conceptual de la trazabilidad de la cadena láctea. Elaboración propia.*

## 7. Justificación del diseño

La entidad Recepcion_Leche constituye un componente central del modelo, debido a que permite identificar la finca de origen, el tanque utilizado, la cantidad recibida y las condiciones iniciales de recepción.

La entidad asociativa Detalle_Lote permite representar la relación de muchos a muchos entre las recepciones de leche y los lotes de producción, conservando las cantidades utilizadas durante el proceso de transformación.

Las entidades Pedido, Detalle_Pedido, Entrega y Detalle_Entrega permiten identificar los lotes solicitados y las cantidades efectivamente entregadas a los clientes.

Esta estructura facilita la trazabilidad hacia atrás, desde el producto terminado hasta el origen de la materia prima, y hacia adelante, desde una recepción de leche hasta los clientes que recibieron productos asociados.

## 8. Integración futura con bases de datos no relacionales

El modelo conserva los identificadores del tanque, el lote de producción y la fecha de recepción como elementos de referencia para la futura integración con los registros de sensores y sistemas de monitoreo.

La información continua de temperatura, humedad y agitación deberá gestionarse posteriormente mediante el componente no relacional.

Para establecer las condiciones reales de almacenamiento será necesario validar los intervalos de permanencia de la leche en los tanques y su correspondencia con las mediciones de los sensores.

## 9. Validación preliminar

| Elemento | Resultado del diseño |
|---|---|
| Entidades identificadas | 18 |
| Relaciones directas | 19 |
| Entidades asociativas | 4 |
| Identificadores primarios | Definidos preliminarmente |
| Llaves foráneas | Identificadas |
| Cardinalidades | Representadas |
| Normalización definitiva | Pendiente |
| Implementación física | Pendiente |
| Validación de reglas operativas | Pendiente |

Las cardinalidades permiten registrar inicialmente entidades principales sin registros dependientes. Las condiciones obligatorias de los lotes finalizados, pedidos confirmados y entregas realizadas deberán implementarse posteriormente mediante reglas de integridad.

## 10. Conclusiones

El modelo entidad-relación preliminar proporciona una representación estructurada de los procesos empresariales de Lácteos del Valle S.A.S.

La identificación de entidades, atributos y relaciones establece las bases para el posterior diseño relacional, la normalización de los datos y la implementación de mecanismos de integridad.

El modelo constituye una propuesta inicial que deberá revisarse y validarse durante las siguientes etapas del proyecto integrador.

## 11. Referencias

Bedoya Toro, P. A. (2026). *Proyecto integrador y Saber 1: Modelado y normalización de datos relacionales* [Diapositivas de clase]. Institución Universitaria Antonio José Camacho.

---

[Volver al inicio](../README.md) |
[Requerimientos](../documentacion/requerimientos.md) |
[Reglas de negocio](../documentacion/reglas-de-negocio.md)
