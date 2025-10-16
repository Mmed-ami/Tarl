--
-- PostgreSQL database dump
--

\restrict B82xEeXZbgHJ6bdTCeiLP6kAHS8LaByhvjbUnGe5frfI3FVqLCkH1FeGGY6QmtP

-- Dumped from database version 15.14 (Debian 15.14-1.pgdg13+1)
-- Dumped by pg_dump version 15.14 (Debian 15.14-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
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
-- Name: placement_test_objectives; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.placement_test_objectives (
    id bigint NOT NULL,
    created_at timestamp(6) without time zone,
    description text,
    objective_number integer NOT NULL,
    passing_threshold double precision,
    questions_count integer NOT NULL,
    title character varying(255) NOT NULL,
    updated_at timestamp(6) without time zone,
    test_id bigint NOT NULL
);


ALTER TABLE public.placement_test_objectives OWNER TO postgres;

--
-- Name: placement_test_objectives_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.placement_test_objectives_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.placement_test_objectives_id_seq OWNER TO postgres;

--
-- Name: placement_test_objectives_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.placement_test_objectives_id_seq OWNED BY public.placement_test_objectives.id;


--
-- Name: placement_test_questions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.placement_test_questions (
    id bigint NOT NULL,
    correct_answer character varying(255) NOT NULL,
    created_at timestamp(6) without time zone,
    difficulty_level character varying(255),
    explanation text,
    options jsonb,
    points double precision,
    question_number integer NOT NULL,
    question_text text NOT NULL,
    question_type character varying(255) NOT NULL,
    time_limit_seconds integer,
    updated_at timestamp(6) without time zone,
    objective_id bigint NOT NULL,
    test_id bigint NOT NULL
);


ALTER TABLE public.placement_test_questions OWNER TO postgres;

--
-- Name: placement_test_questions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.placement_test_questions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.placement_test_questions_id_seq OWNER TO postgres;

--
-- Name: placement_test_questions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.placement_test_questions_id_seq OWNED BY public.placement_test_questions.id;


--
-- Name: placement_test_results; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.placement_test_results (
    id bigint NOT NULL,
    correct_answers integer NOT NULL,
    created_at timestamp(6) without time zone,
    level character varying(255) NOT NULL,
    objectives_failed integer NOT NULL,
    objectives_passed integer NOT NULL,
    passed boolean NOT NULL,
    score_percentage double precision NOT NULL,
    student_id bigint NOT NULL,
    test_date timestamp(6) without time zone,
    time_spent integer NOT NULL,
    total_questions integer NOT NULL,
    updated_at timestamp(6) without time zone,
    session_id bigint NOT NULL,
    test_id bigint NOT NULL
);


ALTER TABLE public.placement_test_results OWNER TO postgres;

--
-- Name: placement_test_results_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.placement_test_results_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.placement_test_results_id_seq OWNER TO postgres;

--
-- Name: placement_test_results_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.placement_test_results_id_seq OWNED BY public.placement_test_results.id;


--
-- Name: placement_test_sessions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.placement_test_sessions (
    id bigint NOT NULL,
    created_at timestamp(6) without time zone,
    current_level character varying(255),
    final_level character varying(255),
    session_end timestamp(6) without time zone,
    session_start timestamp(6) without time zone,
    session_status character varying(255),
    starting_level character varying(255) NOT NULL,
    student_id bigint NOT NULL,
    subject character varying(255) NOT NULL,
    tests_completed integer,
    total_time_spent integer,
    updated_at timestamp(6) without time zone
);


ALTER TABLE public.placement_test_sessions OWNER TO postgres;

--
-- Name: placement_test_sessions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.placement_test_sessions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.placement_test_sessions_id_seq OWNER TO postgres;

--
-- Name: placement_test_sessions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.placement_test_sessions_id_seq OWNED BY public.placement_test_sessions.id;


--
-- Name: placement_tests; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.placement_tests (
    id bigint NOT NULL,
    created_at timestamp(6) without time zone,
    description text,
    duration_minutes integer NOT NULL,
    is_active boolean,
    level character varying(255) NOT NULL,
    level_display_name character varying(255) NOT NULL,
    max_questions integer NOT NULL,
    objectives_count integer NOT NULL,
    passing_threshold double precision,
    subject character varying(255) NOT NULL,
    updated_at timestamp(6) without time zone
);


ALTER TABLE public.placement_tests OWNER TO postgres;

--
-- Name: placement_tests_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.placement_tests_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.placement_tests_id_seq OWNER TO postgres;

--
-- Name: placement_tests_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.placement_tests_id_seq OWNED BY public.placement_tests.id;


--
-- Name: student_levels; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.student_levels (
    id bigint NOT NULL,
    created_at timestamp(6) without time zone,
    last_updated timestamp(6) without time zone,
    level character varying(255) NOT NULL,
    student_id bigint NOT NULL,
    subject character varying(255) NOT NULL,
    updated_at timestamp(6) without time zone
);


ALTER TABLE public.student_levels OWNER TO postgres;

--
-- Name: student_levels_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.student_levels_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.student_levels_id_seq OWNER TO postgres;

--
-- Name: student_levels_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.student_levels_id_seq OWNED BY public.student_levels.id;


--
-- Name: student_placement_levels; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.student_placement_levels (
    id bigint NOT NULL,
    created_at timestamp(6) without time zone,
    is_current boolean,
    level character varying(255) NOT NULL,
    level_display_name character varying(255) NOT NULL,
    placement_date timestamp(6) without time zone,
    student_id bigint NOT NULL,
    subject character varying(255) NOT NULL,
    updated_at timestamp(6) without time zone,
    session_id bigint
);


ALTER TABLE public.student_placement_levels OWNER TO postgres;

--
-- Name: student_placement_levels_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.student_placement_levels_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.student_placement_levels_id_seq OWNER TO postgres;

--
-- Name: student_placement_levels_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.student_placement_levels_id_seq OWNED BY public.student_placement_levels.id;


--
-- Name: student_responses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.student_responses (
    id bigint NOT NULL,
    created_at timestamp(6) without time zone,
    is_correct boolean NOT NULL,
    level character varying(10) NOT NULL,
    question_number integer NOT NULL,
    student_id bigint NOT NULL,
    subject character varying(50) NOT NULL,
    updated_at timestamp(6) without time zone
);


ALTER TABLE public.student_responses OWNER TO postgres;

--
-- Name: student_responses_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.student_responses_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.student_responses_id_seq OWNER TO postgres;

--
-- Name: student_responses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.student_responses_id_seq OWNED BY public.student_responses.id;


--
-- Name: test_results; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.test_results (
    id bigint NOT NULL,
    correct_answers integer,
    created_at timestamp(6) without time zone,
    passed boolean,
    score double precision,
    student_id bigint NOT NULL,
    subject character varying(255) NOT NULL,
    test_date timestamp(6) without time zone,
    test_level character varying(255) NOT NULL,
    time_spent integer,
    total_questions integer,
    updated_at timestamp(6) without time zone
);


ALTER TABLE public.test_results OWNER TO postgres;

--
-- Name: test_results_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.test_results_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.test_results_id_seq OWNER TO postgres;

--
-- Name: test_results_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.test_results_id_seq OWNED BY public.test_results.id;


--
-- Name: test_sessions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.test_sessions (
    id bigint NOT NULL,
    completed boolean,
    created_at timestamp(6) without time zone,
    current_level character varying(255),
    final_level character varying(255),
    session_end timestamp(6) without time zone,
    session_start timestamp(6) without time zone,
    starting_level character varying(255) NOT NULL,
    student_id bigint NOT NULL,
    subject character varying(255) NOT NULL,
    tests_taken integer,
    updated_at timestamp(6) without time zone
);


ALTER TABLE public.test_sessions OWNER TO postgres;

--
-- Name: test_sessions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.test_sessions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.test_sessions_id_seq OWNER TO postgres;

--
-- Name: test_sessions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.test_sessions_id_seq OWNED BY public.test_sessions.id;


--
-- Name: placement_test_objectives id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.placement_test_objectives ALTER COLUMN id SET DEFAULT nextval('public.placement_test_objectives_id_seq'::regclass);


--
-- Name: placement_test_questions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.placement_test_questions ALTER COLUMN id SET DEFAULT nextval('public.placement_test_questions_id_seq'::regclass);


--
-- Name: placement_test_results id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.placement_test_results ALTER COLUMN id SET DEFAULT nextval('public.placement_test_results_id_seq'::regclass);


--
-- Name: placement_test_sessions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.placement_test_sessions ALTER COLUMN id SET DEFAULT nextval('public.placement_test_sessions_id_seq'::regclass);


--
-- Name: placement_tests id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.placement_tests ALTER COLUMN id SET DEFAULT nextval('public.placement_tests_id_seq'::regclass);


--
-- Name: student_levels id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student_levels ALTER COLUMN id SET DEFAULT nextval('public.student_levels_id_seq'::regclass);


--
-- Name: student_placement_levels id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student_placement_levels ALTER COLUMN id SET DEFAULT nextval('public.student_placement_levels_id_seq'::regclass);


--
-- Name: student_responses id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student_responses ALTER COLUMN id SET DEFAULT nextval('public.student_responses_id_seq'::regclass);


--
-- Name: test_results id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.test_results ALTER COLUMN id SET DEFAULT nextval('public.test_results_id_seq'::regclass);


--
-- Name: test_sessions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.test_sessions ALTER COLUMN id SET DEFAULT nextval('public.test_sessions_id_seq'::regclass);


--
-- Data for Name: placement_test_objectives; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.placement_test_objectives (id, created_at, description, objective_number, passing_threshold, questions_count, title, updated_at, test_id) FROM stdin;
\.


--
-- Data for Name: placement_test_questions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.placement_test_questions (id, correct_answer, created_at, difficulty_level, explanation, options, points, question_number, question_text, question_type, time_limit_seconds, updated_at, objective_id, test_id) FROM stdin;
\.


--
-- Data for Name: placement_test_results; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.placement_test_results (id, correct_answers, created_at, level, objectives_failed, objectives_passed, passed, score_percentage, student_id, test_date, time_spent, total_questions, updated_at, session_id, test_id) FROM stdin;
\.


--
-- Data for Name: placement_test_sessions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.placement_test_sessions (id, created_at, current_level, final_level, session_end, session_start, session_status, starting_level, student_id, subject, tests_completed, total_time_spent, updated_at) FROM stdin;
\.


--
-- Data for Name: placement_tests; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.placement_tests (id, created_at, description, duration_minutes, is_active, level, level_display_name, max_questions, objectives_count, passing_threshold, subject, updated_at) FROM stdin;
\.


--
-- Data for Name: student_levels; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.student_levels (id, created_at, last_updated, level, student_id, subject, updated_at) FROM stdin;
\.


--
-- Data for Name: student_placement_levels; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.student_placement_levels (id, created_at, is_current, level, level_display_name, placement_date, student_id, subject, updated_at, session_id) FROM stdin;
\.


--
-- Data for Name: student_responses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.student_responses (id, created_at, is_correct, level, question_number, student_id, subject, updated_at) FROM stdin;
\.


--
-- Data for Name: test_results; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.test_results (id, correct_answers, created_at, passed, score, student_id, subject, test_date, test_level, time_spent, total_questions, updated_at) FROM stdin;
\.


--
-- Data for Name: test_sessions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.test_sessions (id, completed, created_at, current_level, final_level, session_end, session_start, starting_level, student_id, subject, tests_taken, updated_at) FROM stdin;
\.


--
-- Name: placement_test_objectives_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.placement_test_objectives_id_seq', 1, false);


--
-- Name: placement_test_questions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.placement_test_questions_id_seq', 1, false);


--
-- Name: placement_test_results_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.placement_test_results_id_seq', 1, false);


--
-- Name: placement_test_sessions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.placement_test_sessions_id_seq', 1, false);


--
-- Name: placement_tests_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.placement_tests_id_seq', 1, false);


--
-- Name: student_levels_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_levels_id_seq', 1, false);


--
-- Name: student_placement_levels_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_placement_levels_id_seq', 1, false);


--
-- Name: student_responses_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_responses_id_seq', 1, false);


--
-- Name: test_results_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.test_results_id_seq', 1, false);


--
-- Name: test_sessions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.test_sessions_id_seq', 1, false);


--
-- Name: placement_test_objectives placement_test_objectives_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.placement_test_objectives
    ADD CONSTRAINT placement_test_objectives_pkey PRIMARY KEY (id);


--
-- Name: placement_test_questions placement_test_questions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.placement_test_questions
    ADD CONSTRAINT placement_test_questions_pkey PRIMARY KEY (id);


--
-- Name: placement_test_results placement_test_results_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.placement_test_results
    ADD CONSTRAINT placement_test_results_pkey PRIMARY KEY (id);


--
-- Name: placement_test_sessions placement_test_sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.placement_test_sessions
    ADD CONSTRAINT placement_test_sessions_pkey PRIMARY KEY (id);


--
-- Name: placement_tests placement_tests_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.placement_tests
    ADD CONSTRAINT placement_tests_pkey PRIMARY KEY (id);


--
-- Name: student_levels student_levels_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student_levels
    ADD CONSTRAINT student_levels_pkey PRIMARY KEY (id);


--
-- Name: student_placement_levels student_placement_levels_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student_placement_levels
    ADD CONSTRAINT student_placement_levels_pkey PRIMARY KEY (id);


--
-- Name: student_responses student_responses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student_responses
    ADD CONSTRAINT student_responses_pkey PRIMARY KEY (id);


--
-- Name: test_results test_results_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.test_results
    ADD CONSTRAINT test_results_pkey PRIMARY KEY (id);


--
-- Name: test_sessions test_sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.test_sessions
    ADD CONSTRAINT test_sessions_pkey PRIMARY KEY (id);


--
-- Name: student_placement_levels fk8hodhpttjf9q5xdyi69esv3om; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student_placement_levels
    ADD CONSTRAINT fk8hodhpttjf9q5xdyi69esv3om FOREIGN KEY (session_id) REFERENCES public.placement_test_sessions(id);


--
-- Name: placement_test_results fkcewtkg7lfjsapdjfx196rfuq4; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.placement_test_results
    ADD CONSTRAINT fkcewtkg7lfjsapdjfx196rfuq4 FOREIGN KEY (test_id) REFERENCES public.placement_tests(id);


--
-- Name: placement_test_results fkf79aqjknem48ijkvirm0aubo6; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.placement_test_results
    ADD CONSTRAINT fkf79aqjknem48ijkvirm0aubo6 FOREIGN KEY (session_id) REFERENCES public.placement_test_sessions(id);


--
-- Name: placement_test_questions fkia8juafwwccgfc4ysbdru5sk5; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.placement_test_questions
    ADD CONSTRAINT fkia8juafwwccgfc4ysbdru5sk5 FOREIGN KEY (objective_id) REFERENCES public.placement_test_objectives(id);


--
-- Name: placement_test_questions fkihttw86b2popg48i4bayhq8pw; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.placement_test_questions
    ADD CONSTRAINT fkihttw86b2popg48i4bayhq8pw FOREIGN KEY (test_id) REFERENCES public.placement_tests(id);


--
-- Name: placement_test_objectives fkp5jb158cbo1t48fx5jy0471mv; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.placement_test_objectives
    ADD CONSTRAINT fkp5jb158cbo1t48fx5jy0471mv FOREIGN KEY (test_id) REFERENCES public.placement_tests(id);


--
-- PostgreSQL database dump complete
--

\unrestrict B82xEeXZbgHJ6bdTCeiLP6kAHS8LaByhvjbUnGe5frfI3FVqLCkH1FeGGY6QmtP

