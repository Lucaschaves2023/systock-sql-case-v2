--
-- PostgreSQL database dump
--

\restrict xipo1dTAGsXRmAYeaNPUcFP1C5NiGIT2cFdQhxWNLDMQN72hsSqbW4YXJeEBt14

-- Dumped from database version 17.12
-- Dumped by pg_dump version 17.12

-- Started on 2026-12-23 15:55:27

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
-- TOC entry 223 (class 1255 OID 16446)
-- Name: fn_gera_idfornecedor_produto(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_gera_idfornecedor_produto() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF NEW.idfornecedor IS NULL THEN
        NEW.idfornecedor := nextval('public.seq_idfornecedor');

        INSERT INTO public.fornecedor (idfornecedor, razao_social)
        VALUES (NEW.idfornecedor, 'Fornecedor Automático ' || NEW.idfornecedor)
        ON CONFLICT (idfornecedor) DO NOTHING;
    END IF;

    RETURN NEW;
END;
$$;


ALTER FUNCTION public.fn_gera_idfornecedor_produto() OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 219 (class 1259 OID 16413)
-- Name: entradas_mercadoria; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.entradas_mercadoria (
    ordem_compra double precision DEFAULT 0 NOT NULL,
    data_entrada date,
    nro_nfe character varying(255) NOT NULL,
    item double precision DEFAULT 0 NOT NULL,
    produto_id character varying(25) DEFAULT '0'::character varying NOT NULL,
    descricao_produto character varying(255),
    qtde_recebida double precision,
    filial_id integer,
    custo_unitario numeric(12,4) DEFAULT 0 NOT NULL
);


ALTER TABLE public.entradas_mercadoria OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16424)
-- Name: fornecedor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.fornecedor (
    idfornecedor integer NOT NULL,
    razao_social character varying(255) NOT NULL
);


ALTER TABLE public.fornecedor OWNER TO postgres;

--
-- TOC entry 218 (class 1259 OID 16400)
-- Name: pedido_compra; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pedido_compra (
    pedido_id double precision DEFAULT 0 NOT NULL,
    data_pedido date,
    item double precision DEFAULT 0 NOT NULL,
    produto_id character varying(25) DEFAULT '0'::character varying NOT NULL,
    descricao_produto character varying(255),
    ordem_compra double precision DEFAULT 0 NOT NULL,
    qtde_pedida double precision,
    filial_id integer,
    data_entrega date,
    qtde_entregue double precision DEFAULT 0 NOT NULL,
    qtde_pendente double precision DEFAULT 0 NOT NULL,
    preco_compra double precision DEFAULT 0,
    fornecedor_id integer DEFAULT 0
);


ALTER TABLE public.pedido_compra OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16429)
-- Name: produtos_filial; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.produtos_filial (
    filial_id integer NOT NULL,
    produto_id character varying(255) NOT NULL,
    descricao character varying(255) NOT NULL,
    estoque double precision DEFAULT 0 NOT NULL,
    preco_unitario double precision DEFAULT 0 NOT NULL,
    preco_compra double precision DEFAULT 0 NOT NULL,
    preco_venda double precision DEFAULT 0 NOT NULL,
    idfornecedor integer
);


ALTER TABLE public.produtos_filial OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 16445)
-- Name: seq_idfornecedor; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.seq_idfornecedor
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.seq_idfornecedor OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 16390)
-- Name: venda; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.venda (
    venda_id bigint NOT NULL,
    data_emissao date NOT NULL,
    horariomov character varying(8) DEFAULT '00:00:00'::character varying NOT NULL,
    produto_id character varying(25) DEFAULT ''::character varying NOT NULL,
    qtde_vendida double precision,
    valor_unitario numeric(12,4) DEFAULT 0 NOT NULL,
    filial_id bigint DEFAULT 1 NOT NULL,
    item integer DEFAULT 0 NOT NULL,
    unidade_medida character varying(3)
);


ALTER TABLE public.venda OWNER TO postgres;

--
-- TOC entry 4939 (class 0 OID 16413)
-- Dependencies: 219
-- Data for Name: entradas_mercadoria; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.entradas_mercadoria (ordem_compra, data_entrada, nro_nfe, item, produto_id, descricao_produto, qtde_recebida, filial_id, custo_unitario) FROM stdin;
1	2025-02-27	NFE1	1	P1	Produto 1	77	1	84.3500
2	2025-01-20	NFE2	1	P2	Produto 2	64	1	16.6600
3	2025-02-18	NFE3	1	P3	Produto 3	88	1	90.3600
4	2025-02-12	NFE4	1	P4	Produto 4	4	1	84.6800
5	2025-02-19	NFE5	1	P5	Produto 5	95	1	98.9900
6	2025-02-08	NFE6	1	P6	Produto 6	41	1	90.2900
7	2025-01-03	NFE7	1	P7	Produto 7	75	1	27.2200
8	2025-02-21	NFE8	1	P8	Produto 8	25	1	71.1000
9	2025-02-13	NFE9	1	P9	Produto 9	57	1	19.5500
10	2025-03-01	NFE10	1	P10	Produto 10	7	1	54.3900
11	2025-01-23	NFE11	1	P11	Produto 11	85	1	91.8900
12	2025-01-02	NFE12	1	P12	Produto 12	12	1	38.5300
13	2025-02-20	NFE13	1	P13	Produto 13	7	1	60.8600
14	2025-01-10	NFE14	1	P14	Produto 14	92	1	38.4800
15	2025-01-13	NFE15	1	P15	Produto 15	68	1	95.5800
16	2025-01-22	NFE16	1	P16	Produto 16	89	1	39.4600
17	2025-02-24	NFE17	1	P17	Produto 17	10	1	10.3200
18	2025-01-31	NFE18	1	P18	Produto 18	48	1	62.5600
19	2025-02-13	NFE19	1	P19	Produto 19	64	1	84.5400
20	2025-01-01	NFE20	1	P20	Produto 20	6	1	65.7000
\.


--
-- TOC entry 4940 (class 0 OID 16424)
-- Dependencies: 220
-- Data for Name: fornecedor; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fornecedor (idfornecedor, razao_social) FROM stdin;
1	Fornecedor 1 LTDA
2	Fornecedor 2 LTDA
3	Fornecedor 3 LTDA
4	Fornecedor 4 LTDA
5	Fornecedor 5 LTDA
6	Fornecedor 6 LTDA
7	Fornecedor 7 LTDA
8	Fornecedor 8 LTDA
9	Fornecedor 9 LTDA
10	Fornecedor 10 LTDA
11	Fornecedor 11 LTDA
12	Fornecedor 12 LTDA
13	Fornecedor 13 LTDA
14	Fornecedor 14 LTDA
15	Fornecedor 15 LTDA
16	Fornecedor 16 LTDA
17	Fornecedor 17 LTDA
18	Fornecedor 18 LTDA
19	Fornecedor 19 LTDA
20	Fornecedor 20 LTDA
\.


--
-- TOC entry 4938 (class 0 OID 16400)
-- Dependencies: 218
-- Data for Name: pedido_compra; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pedido_compra (pedido_id, data_pedido, item, produto_id, descricao_produto, ordem_compra, qtde_pedida, filial_id, data_entrega, qtde_entregue, qtde_pendente, preco_compra, fornecedor_id) FROM stdin;
1	2025-01-02	1	P1	Produto 1	1	96	1	2025-02-27	10	86	46.67	1
2	2025-01-07	1	P2	Produto 2	2	14	1	2025-01-07	7	7	77.32	2
3	2025-01-05	1	P3	Produto 3	3	12	1	2025-01-03	2	10	47.82	3
4	2025-01-22	1	P4	Produto 4	4	27	1	2025-01-28	3	24	49.57	4
5	2025-01-28	1	P5	Produto 5	5	35	1	2025-02-28	12	23	57.18	5
6	2025-02-22	1	P6	Produto 6	6	98	1	2025-01-05	55	43	59.96	6
7	2025-03-01	1	P7	Produto 7	7	34	1	2025-02-01	29	5	49.22	7
8	2025-02-02	1	P8	Produto 8	8	29	1	2025-02-14	24	5	35.88	8
9	2025-01-15	1	P9	Produto 9	9	57	1	2025-01-28	34	23	28.48	9
10	2025-01-09	1	P10	Produto 10	10	49	1	2025-02-09	4	45	42.86	10
11	2025-02-22	1	P11	Produto 11	11	24	1	2025-01-08	12	12	14.82	11
12	2025-02-25	1	P12	Produto 12	12	91	1	2025-02-20	48	43	6.92	12
13	2025-02-23	1	P13	Produto 13	13	99	1	2025-02-02	91	8	65.44	13
14	2025-01-21	1	P14	Produto 14	14	96	1	2025-01-01	27	69	21.91	14
15	2025-02-04	1	P15	Produto 15	15	45	1	2025-01-04	1	44	85.04	15
16	2025-02-27	1	P16	Produto 16	16	84	1	2025-01-14	51	33	64.17	16
17	2025-01-08	1	P17	Produto 17	17	22	1	2025-01-19	7	15	74.55	17
18	2025-02-17	1	P18	Produto 18	18	63	1	2025-01-02	17	46	24.94	18
19	2025-02-19	1	P19	Produto 19	0	20	1	2025-01-08	0	20	22.21	19
20	2025-02-10	1	P20	Produto 20	0	25	1	2025-01-15	0	25	38.51	20
21	2025-02-25	1	P12	Produto 12	0	12	1	2025-02-20	0	12	6.92	12
22	2025-02-23	1	P13	Produto 13	0	4	1	2025-02-02	0	4	65.44	13
23	2025-01-21	1	P14	Produto 14	0	6	1	2025-01-01	0	6	21.91	14
24	2025-02-04	1	P15	Produto 15	0	8	1	2025-01-04	0	8	85.04	15
25	2025-02-27	1	P16	Produto 16	0	9	1	2025-01-14	0	9	64.17	16
26	2025-01-08	1	P17	Produto 17	0	4	1	2025-01-19	0	4	74.55	17
27	2025-02-17	1	P18	Produto 18	0	3	1	2025-01-02	0	3	24.94	18
28	2025-02-19	1	P19	Produto 19	0	3	1	2025-01-08	0	3	22.21	19
29	2025-02-10	1	P20	Produto 20	0	2	1	2025-01-15	0	2	38.51	20
\.


--
-- TOC entry 4941 (class 0 OID 16429)
-- Dependencies: 221
-- Data for Name: produtos_filial; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.produtos_filial (filial_id, produto_id, descricao, estoque, preco_unitario, preco_compra, preco_venda, idfornecedor) FROM stdin;
1	P1	Produto 1	88	42.65	144.13	40.79	8
1	P2	Produto 2	28	79.52	103.56	174.18	9
1	P3	Produto 3	40	119.5	24.14	60.69	10
1	P4	Produto 4	73	89.67	7.75	226.5	11
1	P5	Produto 5	97	135.99	36.18	89.92	12
1	P6	Produto 6	38	161.31	55.37	95.6	13
1	P7	Produto 7	131	153.82	14.04	46.64	7
1	P8	Produto 8	71	140.57	149.5	95.28	17
1	P9	Produto 9	2	30.88	137	164.32	18
1	P10	Produto 10	38	115.71	27.77	87.7	19
1	P11	Produto 11	154	147.99	29.39	44.95	1
1	P12	Produto 12	78	32.47	64.63	276.58	2
1	P13	Produto 13	79	194.04	58.3	99.05	3
1	P14	Produto 14	9	199.56	56.8	80.74	4
1	P15	Produto 15	131	101.15	107.6	29.24	5
1	P16	Produto 16	177	24.64	75.94	278.88	6
1	P17	Produto 17	105	195.63	126.25	183.92	7
1	P18	Produto 18	198	162.2	134.12	105.61	18
1	P19	Produto 19	148	184.36	121.69	234.58	19
1	P20	Produto 20	196	52.04	124.87	157.93	20
\.


--
-- TOC entry 4937 (class 0 OID 16390)
-- Dependencies: 217
-- Data for Name: venda; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.venda (venda_id, data_emissao, horariomov, produto_id, qtde_vendida, valor_unitario, filial_id, item, unidade_medida) FROM stdin;
1	2025-01-11	08:00:00	P1	5	78.9300	1	1	UN
2	2025-03-02	08:00:00	P2	7	92.9600	1	1	UN
3	2025-01-28	08:00:00	P3	9	197.6100	1	1	UN
4	2025-01-10	08:00:00	P4	38.6	139.7100	1	1	UN
5	2025-01-11	08:00:00	P5	3	126.7900	1	1	UN
6	2025-01-24	08:00:00	P6	2	36.8300	1	1	UN
7	2025-02-22	08:00:00	P7	5	40.7500	1	1	UN
8	2025-01-26	08:00:00	P8	20.04	51.3700	1	1	UN
9	2025-01-17	08:00:00	P9	6	172.5500	1	1	UN
10	2025-01-03	08:00:00	P10	90	44.2200	1	1	UN
11	2025-01-08	08:00:00	P11	6	190.3700	1	1	UN
12	2025-01-21	08:00:00	P12	2.86	136.4000	1	1	UN
13	2025-01-24	08:00:00	P13	13	61.8500	1	1	UN
14	2025-02-07	08:00:00	P14	53	106.3000	1	1	UN
15	2025-02-20	08:00:00	P15	27	43.4000	1	1	UN
16	2025-02-17	08:00:00	P16	37.11	14.4100	1	1	UN
17	2025-02-22	08:00:00	P17	3	139.8000	1	1	UN
18	2025-02-18	08:00:00	P18	5	185.2300	1	1	UN
19	2025-02-20	08:00:00	P19	10	182.5100	1	1	UN
20	2025-02-28	08:00:00	P20	2	68.5400	1	1	UN
21	2025-01-24	08:00:00	P21	25	61.8500	1	1	UN
22	2025-02-07	08:00:00	P22	6	106.3000	1	1	UN
23	2025-02-20	08:00:00	P23	7	43.4000	1	1	UN
24	2025-02-17	08:00:00	P24	4	14.4100	1	1	UN
25	2025-02-22	08:00:00	P25	8	139.8000	1	1	UN
26	2025-02-18	08:00:00	P26	3.11	185.2300	1	1	UN
27	2025-02-20	08:00:00	P27	3	182.5100	2	1	UN
28	2025-03-28	08:00:00	P28	6	68.5400	3	1	UN
29	2025-03-17	08:00:00	P24	5	14.4100	1	1	UN
30	2025-03-22	08:00:00	P25	3	139.8000	1	1	UN
31	2025-03-18	08:00:00	P26	4	185.2300	1	1	UN
32	2025-03-20	08:00:00	P27	2	182.5100	2	1	UN
33	2025-03-28	08:00:00	P28	1	68.5400	3	1	UN
\.


--
-- TOC entry 4948 (class 0 OID 0)
-- Dependencies: 222
-- Name: seq_idfornecedor; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.seq_idfornecedor', 20, true);


--
-- TOC entry 4785 (class 2606 OID 16423)
-- Name: entradas_mercadoria entradas_mercadoria_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.entradas_mercadoria
    ADD CONSTRAINT entradas_mercadoria_pkey PRIMARY KEY (ordem_compra, item, produto_id, nro_nfe);


--
-- TOC entry 4787 (class 2606 OID 16428)
-- Name: fornecedor fornecedor_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fornecedor
    ADD CONSTRAINT fornecedor_pkey PRIMARY KEY (idfornecedor);


--
-- TOC entry 4783 (class 2606 OID 16412)
-- Name: pedido_compra pedido_compra_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pedido_compra
    ADD CONSTRAINT pedido_compra_pkey PRIMARY KEY (pedido_id, produto_id, item);


--
-- TOC entry 4781 (class 2606 OID 16399)
-- Name: venda pk_consumo; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.venda
    ADD CONSTRAINT pk_consumo PRIMARY KEY (filial_id, venda_id, data_emissao, produto_id, item, horariomov);


--
-- TOC entry 4789 (class 2606 OID 16439)
-- Name: produtos_filial produtos_filial_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.produtos_filial
    ADD CONSTRAINT produtos_filial_pkey PRIMARY KEY (filial_id, produto_id);


--
-- TOC entry 4791 (class 2620 OID 16447)
-- Name: produtos_filial trg_gera_idfornecedor; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trg_gera_idfornecedor BEFORE INSERT ON public.produtos_filial FOR EACH ROW EXECUTE FUNCTION public.fn_gera_idfornecedor_produto();


--
-- TOC entry 4790 (class 2606 OID 16440)
-- Name: produtos_filial fk_produtos_fornecedor; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.produtos_filial
    ADD CONSTRAINT fk_produtos_fornecedor FOREIGN KEY (idfornecedor) REFERENCES public.fornecedor(idfornecedor);


-- Completed on 2026-12-23 15:55:27

--
-- PostgreSQL database dump complete
--

\unrestrict xipo1dTAGsXRmAYeaNPUcFP1C5NiGIT2cFdQhxWNLDMQN72hsSqbW4YXJeEBt14

