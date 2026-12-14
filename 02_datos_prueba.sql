--
-- PostgreSQL database dump
--

\restrict SZwflgzywErVkeW5x6hTsc6LQgi0sVswQCNlO7CJko2vrVdgZVCseeuI0mYUDb3

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

-- Started on 2026-12-14 14:18:02

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 5253 (class 0 OID 16903)
-- Dependencies: 225
-- Data for Name: centro_acopio; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.centro_acopio (id_centro, nombre, municipio, direccion, capacidad_almacenamiento) FROM stdin;
1	Centro de Acopio Palmira	Palmira	Zona Industrial	10000.000
2	Centro de Acopio Buga	Buga	Zona Industrial	15000.000
3	Centro de Acopio Tulua	Tuluá	Zona Industrial	12000.000
\.


--
-- TOC entry 5250 (class 0 OID 16871)
-- Dependencies: 222
-- Data for Name: finca; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.finca (id_finca, nombre, municipio, direccion, capacidad_produccion) FROM stdin;
1	Finca La Esperanza	Palmira	Vereda La Esperanza	1500.000
2	Finca El Paraíso	Buga	Vereda El Paraíso	2000.000
3	Finca Los Alpes	Tuluá	Vereda Los Alpes	1800.000
\.


--
-- TOC entry 5248 (class 0 OID 16859)
-- Dependencies: 220
-- Data for Name: productor; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.productor (id_productor, documento, nombre, telefono, correo, estado) FROM stdin;
1	1000000001	Carlos Rodríguez	3000000001	carlos@example.com	Activo
2	1000000002	María González	3000000002	maria@example.com	Activo
3	1000000003	Andrés Martínez	3000000003	andres@example.com	Activo
\.


--
-- TOC entry 5251 (class 0 OID 16883)
-- Dependencies: 223
-- Data for Name: finca_productor; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.finca_productor (id_finca, id_productor, es_administrador) FROM stdin;
1	1	t
2	2	t
3	3	t
\.


--
-- TOC entry 5257 (class 0 OID 16938)
-- Dependencies: 229
-- Data for Name: ruta; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ruta (id_ruta, origen, destino, tipo_ruta, descripcion) FROM stdin;
1	Finca La Esperanza	Centro de Acopio Palmira	Recolección	Ruta de recolección de leche en Palmira
2	Finca El Paraíso	Centro de Acopio Buga	Recolección	Ruta de recolección de leche en Buga
3	Finca Los Alpes	Centro de Acopio Tulua	Recolección	Ruta de recolección de leche en Tuluá
4	Planta de Producción	Cali	Distribución	Ruta de distribución de productos lácteos
\.


--
-- TOC entry 5259 (class 0 OID 16951)
-- Dependencies: 231
-- Data for Name: recepcion_leche; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.recepcion_leche (id_recepcion, id_finca, id_productor, id_centro, id_ruta, numero_acta, fecha_hora_recepcion, cantidad_litros, temperatura_recepcion, estado, motivo_rechazo) FROM stdin;
1	1	1	1	1	ACT-001	2026-12-14 07:00:00	800.000	4.00	Aceptada	\N
2	2	2	2	2	ACT-002	2026-12-14 08:00:00	1200.000	3.80	Aceptada	\N
\.


--
-- TOC entry 5255 (class 0 OID 16919)
-- Dependencies: 227
-- Data for Name: tanque; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tanque (id_tanque, id_centro, codigo_tanque, capacidad_litros, estado) FROM stdin;
1	1	TQ-001	5000.000	Activo
2	2	TQ-002	7500.000	Activo
3	3	TQ-003	6000.000	Activo
\.


--
-- TOC entry 5261 (class 0 OID 16985)
-- Dependencies: 233
-- Data for Name: almacenamiento; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.almacenamiento (id_almacenamiento, id_recepcion, id_tanque, cantidad_litros, fecha_hora_ingreso, fecha_hora_salida) FROM stdin;
1	1	1	800.000	2026-12-14 07:30:00	\N
2	2	2	1200.000	2026-12-14 08:30:00	\N
\.


--
-- TOC entry 5278 (class 0 OID 17149)
-- Dependencies: 250
-- Data for Name: cliente; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cliente (id_cliente, identificacion, nombre, tipo_cliente, direccion, telefono, correo) FROM stdin;
1	900000001	Supermercado El Valle	Empresa	Cali	3000000011	supermercado@example.com
2	900000002	Distribuidora La Esperanza	Empresa	Palmira	3000000012	distribuidora@example.com
\.


--
-- TOC entry 5272 (class 0 OID 17097)
-- Dependencies: 244
-- Data for Name: insumo; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.insumo (id_insumo, nombre, descripcion, unidad_medida) FROM stdin;
1	Envase plástico	Envase para productos líquidos	Unidad
2	Cultivo láctico	Cultivo para elaboración de yogur	Gramo
3	Etiqueta	Etiqueta de identificación del producto	Unidad
\.


--
-- TOC entry 5267 (class 0 OID 17042)
-- Dependencies: 239
-- Data for Name: producto; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.producto (id_producto, nombre, descripcion, categoria, unidad_medida, precio_referencia) FROM stdin;
1	Leche pasteurizada	Leche entera pasteurizada	Lácteos	Litro	4500.00
2	Yogur natural	Yogur elaborado con leche fresca	Lácteos	Litro	8500.00
3	Queso campesino	Queso fresco tradicional	Lácteos	Kilogramo	18000.00
\.


--
-- TOC entry 5269 (class 0 OID 17056)
-- Dependencies: 241
-- Data for Name: lote_produccion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.lote_produccion (id_lote, id_producto, codigo_lote, fecha_produccion, fecha_vencimiento, cantidad_producida, estado) FROM stdin;
1	1	LOTE-001	2026-12-14	2026-12-24	500.000	Disponible
2	2	LOTE-002	2026-12-14	2026-12-29	300.000	Disponible
\.


--
-- TOC entry 5274 (class 0 OID 17108)
-- Dependencies: 246
-- Data for Name: consumo_insumo; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.consumo_insumo (id_consumo, id_lote, id_insumo, cantidad_utilizada) FROM stdin;
1	1	1	500.000
2	2	2	50.000
\.


--
-- TOC entry 5280 (class 0 OID 17162)
-- Dependencies: 252
-- Data for Name: pedido; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pedido (id_pedido, id_cliente, fecha_pedido, estado) FROM stdin;
1	1	2026-12-14 10:00:00	Entregado
2	2	2026-12-14 10:00:00	Entregado
\.


--
-- TOC entry 5282 (class 0 OID 17177)
-- Dependencies: 254
-- Data for Name: detalle_pedido; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.detalle_pedido (id_detalle, id_pedido, id_lote, cantidad, precio_unitario) FROM stdin;
1	1	1	100.000	4500.00
2	2	2	50.000	8500.00
\.


--
-- TOC entry 5284 (class 0 OID 17200)
-- Dependencies: 256
-- Data for Name: entrega; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.entrega (id_entrega, id_pedido, id_ruta, fecha_entrega, estado) FROM stdin;
1	1	4	2026-12-14 13:00:00	Entregada
2	2	4	2026-12-14 13:00:00	Entregada
\.


--
-- TOC entry 5285 (class 0 OID 17218)
-- Dependencies: 257
-- Data for Name: detalle_entrega; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.detalle_entrega (id_entrega, id_detalle, cantidad_entregada) FROM stdin;
1	1	100.000
2	2	50.000
\.


--
-- TOC entry 5287 (class 0 OID 17238)
-- Dependencies: 259
-- Data for Name: factura; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.factura (id_factura, id_pedido, numero_factura, fecha_emision, estado) FROM stdin;
1	1	FAC-001	2026-12-14 13:30:00	Emitida
2	2	FAC-002	2026-12-14 13:30:00	Emitida
\.


--
-- TOC entry 5289 (class 0 OID 17258)
-- Dependencies: 261
-- Data for Name: detalle_factura; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.detalle_factura (id_detalle_factura, id_factura, id_detalle, cantidad_facturada, precio_unitario, tasa_impuesto) FROM stdin;
1	1	1	100.000	4500.00	0.000000
2	2	2	50.000	8500.00	0.000000
\.


--
-- TOC entry 5270 (class 0 OID 17077)
-- Dependencies: 242
-- Data for Name: detalle_lote; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.detalle_lote (id_lote, id_almacenamiento, cantidad_litros_utilizados) FROM stdin;
1	1	500.000
2	2	300.000
\.


--
-- TOC entry 5276 (class 0 OID 17129)
-- Dependencies: 248
-- Data for Name: inventario; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.inventario (id_inventario, id_lote, ubicacion, cantidad_disponible, fecha_actualizacion) FROM stdin;
2	2	Bodega refrigerada A	250.000	2026-12-14 14:07:22.805976
1	1	Bodega refrigerada A	400.000	2026-12-14 14:07:22.805976
\.


--
-- TOC entry 5263 (class 0 OID 17008)
-- Dependencies: 235
-- Data for Name: tipo_prueba; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tipo_prueba (id_tipo_prueba, nombre, categoria, unidad_medida) FROM stdin;
1	Acidez	Fisicoquímica	pH
2	Temperatura	Fisicoquímica	°C
3	Recuento bacteriano	Microbiológica	UFC/mL
\.


--
-- TOC entry 5265 (class 0 OID 17018)
-- Dependencies: 237
-- Data for Name: prueba_calidad; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.prueba_calidad (id_prueba, id_recepcion, id_tipo_prueba, fecha_hora, resultado, estado_aprobacion, observaciones) FROM stdin;
1	1	1	2026-12-14 07:10:00	6.7	Aprobada	Resultado satisfactorio de prueba simulada
2	1	2	2026-12-14 07:10:00	4.00	Aprobada	Resultado satisfactorio de prueba simulada
3	1	3	2026-12-14 07:10:00	15000	Aprobada	Resultado satisfactorio de prueba simulada
4	2	1	2026-12-14 08:10:00	6.7	Aprobada	Resultado satisfactorio de prueba simulada
5	2	2	2026-12-14 08:10:00	3.80	Aprobada	Resultado satisfactorio de prueba simulada
6	2	3	2026-12-14 08:10:00	15000	Aprobada	Resultado satisfactorio de prueba simulada
\.


--
-- TOC entry 5295 (class 0 OID 0)
-- Dependencies: 232
-- Name: almacenamiento_id_almacenamiento_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.almacenamiento_id_almacenamiento_seq', 2, true);


--
-- TOC entry 5296 (class 0 OID 0)
-- Dependencies: 224
-- Name: centro_acopio_id_centro_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.centro_acopio_id_centro_seq', 3, true);


--
-- TOC entry 5297 (class 0 OID 0)
-- Dependencies: 249
-- Name: cliente_id_cliente_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cliente_id_cliente_seq', 2, true);


--
-- TOC entry 5298 (class 0 OID 0)
-- Dependencies: 245
-- Name: consumo_insumo_id_consumo_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.consumo_insumo_id_consumo_seq', 2, true);


--
-- TOC entry 5299 (class 0 OID 0)
-- Dependencies: 260
-- Name: detalle_factura_id_detalle_factura_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.detalle_factura_id_detalle_factura_seq', 2, true);


--
-- TOC entry 5300 (class 0 OID 0)
-- Dependencies: 253
-- Name: detalle_pedido_id_detalle_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.detalle_pedido_id_detalle_seq', 2, true);


--
-- TOC entry 5301 (class 0 OID 0)
-- Dependencies: 255
-- Name: entrega_id_entrega_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.entrega_id_entrega_seq', 2, true);


--
-- TOC entry 5302 (class 0 OID 0)
-- Dependencies: 258
-- Name: factura_id_factura_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.factura_id_factura_seq', 2, true);


--
-- TOC entry 5303 (class 0 OID 0)
-- Dependencies: 221
-- Name: finca_id_finca_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.finca_id_finca_seq', 3, true);


--
-- TOC entry 5304 (class 0 OID 0)
-- Dependencies: 243
-- Name: insumo_id_insumo_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.insumo_id_insumo_seq', 3, true);


--
-- TOC entry 5305 (class 0 OID 0)
-- Dependencies: 247
-- Name: inventario_id_inventario_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.inventario_id_inventario_seq', 2, true);


--
-- TOC entry 5306 (class 0 OID 0)
-- Dependencies: 240
-- Name: lote_produccion_id_lote_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.lote_produccion_id_lote_seq', 2, true);


--
-- TOC entry 5307 (class 0 OID 0)
-- Dependencies: 251
-- Name: pedido_id_pedido_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pedido_id_pedido_seq', 2, true);


--
-- TOC entry 5308 (class 0 OID 0)
-- Dependencies: 238
-- Name: producto_id_producto_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.producto_id_producto_seq', 4, true);


--
-- TOC entry 5309 (class 0 OID 0)
-- Dependencies: 219
-- Name: productor_id_productor_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.productor_id_productor_seq', 5, true);


--
-- TOC entry 5310 (class 0 OID 0)
-- Dependencies: 236
-- Name: prueba_calidad_id_prueba_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.prueba_calidad_id_prueba_seq', 6, true);


--
-- TOC entry 5311 (class 0 OID 0)
-- Dependencies: 230
-- Name: recepcion_leche_id_recepcion_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.recepcion_leche_id_recepcion_seq', 2, true);


--
-- TOC entry 5312 (class 0 OID 0)
-- Dependencies: 228
-- Name: ruta_id_ruta_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ruta_id_ruta_seq', 4, true);


--
-- TOC entry 5313 (class 0 OID 0)
-- Dependencies: 226
-- Name: tanque_id_tanque_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tanque_id_tanque_seq', 4, true);


--
-- TOC entry 5314 (class 0 OID 0)
-- Dependencies: 234
-- Name: tipo_prueba_id_tipo_prueba_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tipo_prueba_id_tipo_prueba_seq', 3, true);


-- Completed on 2026-12-14 14:18:02

--
-- PostgreSQL database dump complete
--

\unrestrict SZwflgzywErVkeW5x6hTsc6LQgi0sVswQCNlO7CJko2vrVdgZVCseeuI0mYUDb3

