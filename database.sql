--
-- PostgreSQL database dump
--

\restrict AoI2pYdh5n8cSHN1bHR2uzdt30hY6awtvmxyOGEsuKVJds5nIrL6gJM2pAcFKdj

-- Dumped from database version 18.0
-- Dumped by pg_dump version 18.0

-- Started on 2026-12-06 14:37:11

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 219 (class 1259 OID 16429)
-- Name: designer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.designer (
    designer_id integer NOT NULL,
    first_name character varying(255),
    last_name character varying(255),
    birth_year integer,
    year_started integer,
    year_active integer
);



--
-- TOC entry 222 (class 1259 OID 16453)
-- Name: looks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.looks (
    looks_id integer NOT NULL,
    designer_id integer,
    year integer,
    season character(2),
    picture_link character varying(255),
    type_top_id integer,
    type_bottom_id integer
);



--
-- TOC entry 225 (class 1259 OID 24660)
-- Name: looks_image_backup; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.looks_image_backup (
    looks_id integer,
    picture_link character varying(255)
);



--
-- TOC entry 221 (class 1259 OID 16445)
-- Name: type_bottom; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.type_bottom (
    type_bottom_id integer NOT NULL,
    color character varying(50),
    description character varying(255)
);



--
-- TOC entry 220 (class 1259 OID 16437)
-- Name: type_top; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.type_top (
    type_top_id integer NOT NULL,
    color character varying(50),
    description character varying(255)
);



--
-- TOC entry 224 (class 1259 OID 24644)
-- Name: user_looks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_looks (
    user_looks_id integer NOT NULL,
    user_id integer,
    looks_id integer
);



--
-- TOC entry 223 (class 1259 OID 24617)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(255)
);



--
-- TOC entry 5043 (class 0 OID 16429)
-- Dependencies: 219
-- Data for Name: designer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.designer (designer_id, first_name, last_name, birth_year, year_started, year_active) FROM stdin;
1	Ann	Demeulemeester	1959	1985	28
2	Stephano	Gallici	1996	2023	3
\.


--
-- TOC entry 5046 (class 0 OID 16453)
-- Dependencies: 222
-- Data for Name: looks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.looks (looks_id, designer_id, year, season, picture_link, type_top_id, type_bottom_id) FROM stdin;
1	1	2012	ss	images/look1.webp	1	1
10	1	2012	ss	images/look10.webp	10	10
35	2	2026	ss	images/look35.webp	35	33
37	2	2026	ss	images/look37.webp	37	36
38	2	2026	ss	images/look38.webp	64	37
39	2	2026	ss	images/look39.webp	37	38
36	2	2026	ss	images/look36.webp	36	35
21	1	2012	ss	images/look21.webp	21	21
11	1	2012	ss	images/look11.webp	11	11
12	1	2012	ss	images/look12.webp	12	12
13	1	2012	ss	images/look13.webp	13	13
14	1	2012	ss	images/look14.webp	14	14
15	1	2012	ss	images/look15.webp	15	15
16	1	2012	ss	images/look16.webp	16	16
17	1	2012	ss	images/look17.webp	17	17
18	1	2012	ss	images/look18.webp	18	18
19	1	2012	ss	images/look19.webp	19	19
2	1	2012	ss	images/look2.webp	2	2
20	1	2012	ss	images/look20.webp	20	20
22	1	2012	ss	images/look22.webp	22	22
23	1	2012	ss	images/look23.webp	23	23
24	1	2012	ss	images/look24.webp	24	24
25	1	2012	ss	images/look25.webp	25	25
26	1	2012	ss	images/look26.webp	26	26
27	1	2012	ss	images/look27.webp	27	27
28	1	2012	ss	images/look28.webp	28	28
29	1	2012	ss	images/look29.webp	29	29
3	1	2012	ss	images/look3.webp	3	3
30	2	2026	ss	images/look30.webp	30	30
31	2	2026	ss	images/look31.webp	31	31
32	2	2026	ss	images/look32.webp	32	32
33	2	2026	ss	images/look33.webp	33	33
34	2	2026	ss	images/look34.webp	34	34
4	1	2012	ss	images/look4.webp	4	4
40	2	2026	ss	images/look40.webp	38	36
41	2	2026	ss	images/look41.webp	39	37
42	2	2026	ss	images/look42.webp	40	65
43	2	2026	ss	images/look43.webp	41	36
44	2	2026	ss	images/look44.webp	42	12
45	2	2026	ss	images/look45.webp	43	37
46	2	2026	ss	images/look46.webp	44	39
47	2	2026	ss	images/look47.webp	45	40
48	2	2026	ss	images/look48.webp	46	40
49	2	2026	ss	images/look49.webp	47	39
5	1	2012	ss	images/look5.webp	5	5
50	2	2026	ss	images/look50.webp	48	40
51	2	2026	ss	images/look51.webp	36	41
52	2	2026	ss	images/look52.webp	49	42
53	2	2026	ss	images/look53.webp	50	43
54	2	2026	ss	images/look54.webp	51	42
55	2	2026	ss	images/look55.webp	52	44
56	2	2026	ss	images/look56.webp	53	41
57	2	2026	ss	images/look57.webp	54	45
58	2	2026	ss	images/look58.webp	55	44
59	2	2026	ss	images/look59.webp	56	45
6	1	2012	ss	images/look6.webp	6	6
60	2	2026	ss	images/look60.webp	57	46
61	2	2026	ss	images/look61.webp	58	47
62	2	2026	ss	images/look62.webp	59	12
63	2	2026	ss	images/look63.webp	60	42
64	2	2026	ss	images/look64.webp	61	49
65	2	2026	ss	images/look65.webp	62	50
66	2	2026	ss	images/look66.webp	63	46
7	1	2012	ss	images/look7.webp	7	7
8	1	2012	ss	images/look8.webp	8	8
9	1	2012	ss	images/look9.webp	9	9
\.


--
-- TOC entry 5049 (class 0 OID 24660)
-- Dependencies: 225
-- Data for Name: looks_image_backup; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.looks_image_backup (looks_id, picture_link) FROM stdin;
1	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0001.jpg
39	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-010.jpg
2	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0002.jpg
40	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-011.jpg
3	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0003.jpg
4	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0004.jpg
5	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0005.jpg
6	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0006.jpg
8	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0008.jpg
9	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0009.jpg
10	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0010.jpg
12	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0012.jpg
13	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0013.jpg
14	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0014.jpg
16	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0016.jpg
17	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0017.jpg
18	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0018.jpg
20	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0020.jpg
21	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0021.jpg
22	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0022.jpg
24	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0024.jpg
25	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0025.jpg
26	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0026.jpg
28	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0029.jpg
29	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0030.jpg
30	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-001.jpg
32	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-003.jpg
33	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-004.jpg
34	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-005.jpg
36	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-007.jpg
37	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-008.jpg
41	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-012.jpg
42	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-013.jpg
44	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-015.jpg
45	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-016.jpg
47	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-018.jpg
48	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-019.jpg
49	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-020.jpg
7	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0007.jpg
11	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0011.jpg
15	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0015.jpg
19	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0019.jpg
23	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0023.jpg
27	https://media.nowfashion.com/wp-content/uploads/2021/12/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2012-Paris-Fashion-Week-Runway-0027.jpg
31	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-002.jpg
35	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-006.jpg
38	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-009.jpg
43	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-014.jpg
46	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-017.jpg
50	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-021.jpg
51	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-022.jpg
52	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-023.jpg
53	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-024.jpg
54	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-025.jpg
55	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-026.jpg
56	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-027.jpg
57	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-028.jpg
58	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-029.jpg
59	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-030.jpg
60	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-031.jpg
61	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-032.jpg
62	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-033.jpg
63	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-034.jpg
64	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-035.jpg
65	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-036.jpg
66	https://media.nowfashion.com/wp-content/uploads/2025/10/Ann-Demeulemeester-Ready-To-Wear-Spring-Summer-2026-Paris-Fashion-Week-Runway-037.jpg
\.


--
-- TOC entry 5045 (class 0 OID 16445)
-- Dependencies: 221
-- Data for Name: type_bottom; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.type_bottom (type_bottom_id, color, description) FROM stdin;
1	black	trousers
2	black	mesh skirt
3	black	trousers
4	black	mesh skirt
5	black	mesh skirt
6	black	silk skirt over trousers
7	white	skirt with tulle accents
8	white	trousers
9	black	mesh layered skirts
10	black	mesh skirt over shorts
11	white	white trousers
12	n/a	n/a
13	n/a	n/a
14	black	shorts
15	light brown	tulle trousers
16	white	mesh trousers
17	black	flowy trousers
18	black	trousers
19	n/a	n/a
20	black	shorts
21	n/a	n/a
22	black	shorts
23	black	mesh skirt over shorts
24	black	trousers
25	white	gradient skirt
26	white	gradient skirt
27	black	mesh skirt over shorts
28	black	mesh skirt over shorts
29	white	gradient skirt
30	grey	shorts
31	black	trousers
32	black	patterned midi skirt
33	pink	patterned trousers
34	pink	patterned skirt
35	black	patterned trousers
36	white	shorts
37	grey	lace midi skirt
38	black	worn leather pants
39	white	ruffled mini skirt
40	blue	jeans
41	black	jersey shorts
42	black	midi skirt
43	blue	flare jeans
44	black	pinstriped flared trousers
45	black	pinstriped widelegged trousers
46	black	pants with side stripes
47	black	mini skirt with feather accents
48	black	mini skirt
49	black	flared trousers
50	black	sheer midi skirt
65	red	sports pants
\.


--
-- TOC entry 5044 (class 0 OID 16437)
-- Dependencies: 220
-- Data for Name: type_top; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.type_top (type_top_id, color, description) FROM stdin;
1	black	mesh top with vest
2	black	trenchcoat
3	black	mesh top with blazer
4	black	peacoat
5	black	button down dress
6	black	asymmetrical top
7	black	knit asymmetrical cardigan
8	black	mesh top with blazer
9	cream	pinstriped blazer
10	black	knit asymmetrical button down top
11	white	blazer
12	cream	mesh dress with silk cardigan
13	cream	blazer with silk dress
14	black	mesh blazer with mesh dress
15	cream	tassle top
16	white	asymmestrical top
17	black	sleeveless tassle cardigan with mesh dress
18	black	off the shoulder mesh dress
19	white	off the shoulder mesh dress
20	black	tassle vest with collared mesh dress
21	black	tassle vest with dotted mesh dress
22	black	textured coat
23	black	mesh blazer with coat
24	black	ruched flowy dress
25	black	mesh long sleeve top
26	white	wrap around button down
27	black	sleeveless cardigan with tassles
28	black	textured cardigan
29	white	opaque dress
30	black	long blazer
31	pink	long blazer
32	black	tshirt
33	brown	leather jacket
34	pink	lace tailcoat
35	brown	long leather trenchcoat
36	black	military jacket
37	white	cropped military jacket
38	white	sheer dress with feather vest
39	white	corset vest
40	white	henley top with mesh long sleeve
41	white	sheer lace dress with woven cardigan
42	white	sheer mini dress with accent feathers
43	red	military jacket
44	white	sleeveless dress with feather vest
45	red	military jacket
46	white	cropped lace turtleneck with sheer balloon sleeved cardigan
47	white	patterned collared top
48	blue	silk blazer over jean jacket
49	black	trenchcoat
50	black	military jackey
51	black	cropped cardigan
52	black	leather jacket
53	black	sleeveless jersey
54	black	feather vest over pinstriped blazer
55	black	pinstriped tailcoat over turtleneck
56	black	silk robe over pinstriped blazer
57	black	woven cardigan
58	black	woven top
59	black	dress with sheer long sleeves
60	black	lace dress
61	black	leather vest over sheer top
62	black	corset vest
63	black	dress
64	white	tupe top over long sleeve
\.


--
-- TOC entry 5048 (class 0 OID 24644)
-- Dependencies: 224
-- Data for Name: user_looks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_looks (user_looks_id, user_id, looks_id) FROM stdin;
\.


--
-- TOC entry 5047 (class 0 OID 24617)
-- Dependencies: 223
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (user_id, username) FROM stdin;
\.


--
-- TOC entry 4880 (class 2606 OID 16436)
-- Name: designer designer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.designer
    ADD CONSTRAINT designer_pkey PRIMARY KEY (designer_id);


--
-- TOC entry 4886 (class 2606 OID 16458)
-- Name: looks looks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.looks
    ADD CONSTRAINT looks_pkey PRIMARY KEY (looks_id);


--
-- TOC entry 4884 (class 2606 OID 16452)
-- Name: type_bottom type_bottom_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.type_bottom
    ADD CONSTRAINT type_bottom_pkey PRIMARY KEY (type_bottom_id);


--
-- TOC entry 4882 (class 2606 OID 16444)
-- Name: type_top type_top_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.type_top
    ADD CONSTRAINT type_top_pkey PRIMARY KEY (type_top_id);


--
-- TOC entry 4890 (class 2606 OID 24649)
-- Name: user_looks user_looks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_looks
    ADD CONSTRAINT user_looks_pkey PRIMARY KEY (user_looks_id);


--
-- TOC entry 4888 (class 2606 OID 24622)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- TOC entry 4891 (class 2606 OID 16459)
-- Name: looks looks_designer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.looks
    ADD CONSTRAINT looks_designer_id_fkey FOREIGN KEY (designer_id) REFERENCES public.designer(designer_id);


--
-- TOC entry 4892 (class 2606 OID 16469)
-- Name: looks looks_type_bottom_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.looks
    ADD CONSTRAINT looks_type_bottom_id_fkey FOREIGN KEY (type_bottom_id) REFERENCES public.type_bottom(type_bottom_id);


--
-- TOC entry 4893 (class 2606 OID 16464)
-- Name: looks looks_type_top_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.looks
    ADD CONSTRAINT looks_type_top_id_fkey FOREIGN KEY (type_top_id) REFERENCES public.type_top(type_top_id);


--
-- TOC entry 4894 (class 2606 OID 24655)
-- Name: user_looks user_looks_looks_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_looks
    ADD CONSTRAINT user_looks_looks_id_fkey FOREIGN KEY (looks_id) REFERENCES public.looks(looks_id);


--
-- TOC entry 4895 (class 2606 OID 24650)
-- Name: user_looks user_looks_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_looks
    ADD CONSTRAINT user_looks_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


-- Completed on 2026-12-06 14:37:12

--
-- PostgreSQL database dump complete
--

\unrestrict AoI2pYdh5n8cSHN1bHR2uzdt30hY6awtvmxyOGEsuKVJds5nIrL6gJM2pAcFKdj

