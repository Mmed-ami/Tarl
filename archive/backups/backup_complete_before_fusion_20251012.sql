--
-- PostgreSQL database dump
--

-- Dumped from database version 15.14 (Debian 15.14-1.pgdg13+1)
-- Dumped by pg_dump version 17.5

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
-- Name: update_updated_at_column(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.update_updated_at_column() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$;


ALTER FUNCTION public.update_updated_at_column() OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: ai_group_members; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ai_group_members (
    id bigint NOT NULL,
    group_id bigint NOT NULL,
    student_id bigint NOT NULL,
    result_id bigint NOT NULL,
    assignment_date timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    distance_to_centroid numeric(8,4),
    is_active boolean DEFAULT true,
    left_date timestamp with time zone,
    reason_left text
);


ALTER TABLE public.ai_group_members OWNER TO postgres;

--
-- Name: ai_group_members_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ai_group_members_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.ai_group_members_id_seq OWNER TO postgres;

--
-- Name: ai_group_members_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ai_group_members_id_seq OWNED BY public.ai_group_members.id;


--
-- Name: ai_groups; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ai_groups (
    id bigint NOT NULL,
    session_id bigint NOT NULL,
    group_number integer NOT NULL,
    name character varying(255) NOT NULL,
    description text,
    effectif integer DEFAULT 0 NOT NULL,
    profile jsonb NOT NULL,
    lacunes_principales text[],
    niveau_global character varying(20),
    clustering_algorithm character varying(50) DEFAULT 'k-means'::character varying,
    silhouette_score numeric(5,4),
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.ai_groups OWNER TO postgres;

--
-- Name: TABLE ai_groups; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.ai_groups IS 'Groupes formés automatiquement par l''IA via clustering';


--
-- Name: ai_groups_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ai_groups_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.ai_groups_id_seq OWNER TO postgres;

--
-- Name: ai_groups_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ai_groups_id_seq OWNED BY public.ai_groups.id;


--
-- Name: ai_recommendations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ai_recommendations (
    id bigint NOT NULL,
    group_id bigint NOT NULL,
    parcours_json jsonb NOT NULL,
    priority_domains text[],
    estimated_duration_weeks integer,
    target_score numeric(5,2) DEFAULT 70.00,
    generated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    algorithm_version character varying(50),
    is_active boolean DEFAULT true
);


ALTER TABLE public.ai_recommendations OWNER TO postgres;

--
-- Name: TABLE ai_recommendations; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.ai_recommendations IS 'Recommandations de parcours pédagogiques générées par l''IA';


--
-- Name: ai_recommendations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ai_recommendations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.ai_recommendations_id_seq OWNER TO postgres;

--
-- Name: ai_recommendations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ai_recommendations_id_seq OWNED BY public.ai_recommendations.id;


--
-- Name: diagnostic_domains; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.diagnostic_domains (
    id bigint NOT NULL,
    code character varying(50) NOT NULL,
    name character varying(100) NOT NULL,
    name_ar character varying(100),
    description text,
    weight_percentage numeric(5,2) DEFAULT 20.00,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.diagnostic_domains OWNER TO postgres;

--
-- Name: TABLE diagnostic_domains; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.diagnostic_domains IS 'Domaines d''évaluation (Calcul, Géométrie, etc.)';


--
-- Name: diagnostic_domains_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.diagnostic_domains_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.diagnostic_domains_id_seq OWNER TO postgres;

--
-- Name: diagnostic_domains_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.diagnostic_domains_id_seq OWNED BY public.diagnostic_domains.id;


--
-- Name: diagnostic_questions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.diagnostic_questions (
    id bigint NOT NULL,
    test_id bigint NOT NULL,
    domain_id bigint NOT NULL,
    question_number integer NOT NULL,
    question_text text NOT NULL,
    question_text_ar text,
    question_type character varying(50) NOT NULL,
    options jsonb,
    correct_answer text NOT NULL,
    points numeric(5,2) DEFAULT 4.00,
    difficulty character varying(20) DEFAULT 'medium'::character varying,
    competency character varying(255),
    time_limit_seconds integer DEFAULT 120,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.diagnostic_questions OWNER TO postgres;

--
-- Name: diagnostic_questions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.diagnostic_questions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.diagnostic_questions_id_seq OWNER TO postgres;

--
-- Name: diagnostic_questions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.diagnostic_questions_id_seq OWNED BY public.diagnostic_questions.id;


--
-- Name: diagnostic_tests; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.diagnostic_tests (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    description text,
    target_level character varying(10) NOT NULL,
    total_points integer DEFAULT 100 NOT NULL,
    total_questions integer DEFAULT 25 NOT NULL,
    duration_minutes integer DEFAULT 45 NOT NULL,
    is_active boolean DEFAULT true,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.diagnostic_tests OWNER TO postgres;

--
-- Name: TABLE diagnostic_tests; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.diagnostic_tests IS 'Tests diagnostiques par niveau (CE6, etc.)';


--
-- Name: diagnostic_tests_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.diagnostic_tests_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.diagnostic_tests_id_seq OWNER TO postgres;

--
-- Name: diagnostic_tests_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.diagnostic_tests_id_seq OWNED BY public.diagnostic_tests.id;


--
-- Name: group_progression; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.group_progression (
    id bigint NOT NULL,
    group_id bigint NOT NULL,
    month_number integer NOT NULL,
    test_date date NOT NULL,
    avg_improvement numeric(5,2),
    domain_improvements jsonb,
    students_reached_goal integer,
    students_total integer,
    success_rate numeric(5,2),
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.group_progression OWNER TO postgres;

--
-- Name: TABLE group_progression; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.group_progression IS 'Suivi mensuel de la progression des groupes';


--
-- Name: group_progression_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.group_progression_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.group_progression_id_seq OWNER TO postgres;

--
-- Name: group_progression_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.group_progression_id_seq OWNED BY public.group_progression.id;


--
-- Name: h5p_test_results; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.h5p_test_results (
    id bigint NOT NULL,
    answers text,
    completed_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone,
    duration_seconds integer,
    interaction_data text,
    matiere character varying(255) NOT NULL,
    max_score integer NOT NULL,
    niveau character varying(255) NOT NULL,
    percentage double precision NOT NULL,
    score integer NOT NULL,
    student_id bigint NOT NULL,
    tarl_level character varying(255),
    test_id character varying(255) NOT NULL
);


ALTER TABLE public.h5p_test_results OWNER TO postgres;

--
-- Name: h5p_test_results_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.h5p_test_results_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.h5p_test_results_id_seq OWNER TO postgres;

--
-- Name: h5p_test_results_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.h5p_test_results_id_seq OWNED BY public.h5p_test_results.id;


--
-- Name: placement_test_objectives; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.placement_test_objectives (
    id bigint NOT NULL,
    test_id bigint NOT NULL,
    objective_number integer NOT NULL,
    title character varying(255) NOT NULL,
    description text,
    questions_count integer NOT NULL,
    passing_threshold double precision DEFAULT 70.00,
    created_at timestamp(6) without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp(6) without time zone DEFAULT CURRENT_TIMESTAMP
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


ALTER SEQUENCE public.placement_test_objectives_id_seq OWNER TO postgres;

--
-- Name: placement_test_objectives_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.placement_test_objectives_id_seq OWNED BY public.placement_test_objectives.id;


--
-- Name: placement_test_questions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.placement_test_questions (
    id bigint NOT NULL,
    test_id bigint NOT NULL,
    objective_id bigint NOT NULL,
    question_number integer NOT NULL,
    question_text text NOT NULL,
    question_type character varying(255) NOT NULL,
    options jsonb,
    correct_answer character varying(255) NOT NULL,
    explanation text,
    difficulty_level character varying(255) DEFAULT 'medium'::character varying,
    time_limit_seconds integer DEFAULT 60,
    points double precision DEFAULT 1.00,
    created_at timestamp(6) without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp(6) without time zone DEFAULT CURRENT_TIMESTAMP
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


ALTER SEQUENCE public.placement_test_questions_id_seq OWNER TO postgres;

--
-- Name: placement_test_questions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.placement_test_questions_id_seq OWNED BY public.placement_test_questions.id;


--
-- Name: placement_test_results; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.placement_test_results (
    id bigint NOT NULL,
    session_id bigint NOT NULL,
    student_id bigint NOT NULL,
    test_id bigint NOT NULL,
    level character varying(255) NOT NULL,
    total_questions integer NOT NULL,
    correct_answers integer NOT NULL,
    score_percentage double precision NOT NULL,
    passed boolean NOT NULL,
    objectives_passed integer NOT NULL,
    objectives_failed integer NOT NULL,
    time_spent integer NOT NULL,
    test_date timestamp(6) without time zone DEFAULT CURRENT_TIMESTAMP,
    created_at timestamp(6) without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp(6) without time zone DEFAULT CURRENT_TIMESTAMP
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


ALTER SEQUENCE public.placement_test_results_id_seq OWNER TO postgres;

--
-- Name: placement_test_results_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.placement_test_results_id_seq OWNED BY public.placement_test_results.id;


--
-- Name: placement_test_sessions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.placement_test_sessions (
    id bigint NOT NULL,
    student_id bigint NOT NULL,
    subject character varying(255) NOT NULL,
    starting_level character varying(255) NOT NULL,
    current_level character varying(255),
    final_level character varying(255),
    session_status character varying(255) DEFAULT 'active'::character varying,
    tests_completed integer DEFAULT 0,
    total_time_spent integer DEFAULT 0,
    session_start timestamp(6) without time zone DEFAULT CURRENT_TIMESTAMP,
    session_end timestamp(6) without time zone,
    created_at timestamp(6) without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp(6) without time zone DEFAULT CURRENT_TIMESTAMP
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


ALTER SEQUENCE public.placement_test_sessions_id_seq OWNER TO postgres;

--
-- Name: placement_test_sessions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.placement_test_sessions_id_seq OWNED BY public.placement_test_sessions.id;


--
-- Name: placement_tests; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.placement_tests (
    id bigint NOT NULL,
    subject character varying(255) NOT NULL,
    level character varying(255) NOT NULL,
    level_display_name character varying(255) NOT NULL,
    description text,
    duration_minutes integer NOT NULL,
    max_questions integer NOT NULL,
    passing_threshold double precision DEFAULT 70.00,
    objectives_count integer NOT NULL,
    is_active boolean DEFAULT true,
    created_at timestamp(6) without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp(6) without time zone DEFAULT CURRENT_TIMESTAMP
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


ALTER SEQUENCE public.placement_tests_id_seq OWNER TO postgres;

--
-- Name: placement_tests_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.placement_tests_id_seq OWNED BY public.placement_tests.id;


--
-- Name: recommended_contents; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.recommended_contents (
    id bigint NOT NULL,
    recommendation_id bigint NOT NULL,
    domain_code character varying(50) NOT NULL,
    week_number integer NOT NULL,
    title character varying(255) NOT NULL,
    description text,
    content_type character varying(50),
    duration_minutes integer,
    priority integer,
    url text,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.recommended_contents OWNER TO postgres;

--
-- Name: recommended_contents_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.recommended_contents_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.recommended_contents_id_seq OWNER TO postgres;

--
-- Name: recommended_contents_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.recommended_contents_id_seq OWNED BY public.recommended_contents.id;


--
-- Name: student_alerts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.student_alerts (
    id bigint NOT NULL,
    student_id bigint NOT NULL,
    group_id bigint,
    alert_type character varying(50) NOT NULL,
    severity character varying(20) NOT NULL,
    message text NOT NULL,
    recommendation text,
    is_resolved boolean DEFAULT false,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    resolved_at timestamp with time zone,
    resolved_by bigint
);


ALTER TABLE public.student_alerts OWNER TO postgres;

--
-- Name: student_alerts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.student_alerts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.student_alerts_id_seq OWNER TO postgres;

--
-- Name: student_alerts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.student_alerts_id_seq OWNED BY public.student_alerts.id;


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


ALTER SEQUENCE public.student_levels_id_seq OWNER TO postgres;

--
-- Name: student_levels_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.student_levels_id_seq OWNED BY public.student_levels.id;


--
-- Name: student_placement_levels; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.student_placement_levels (
    id bigint NOT NULL,
    student_id bigint NOT NULL,
    subject character varying(255) NOT NULL,
    level character varying(255) NOT NULL,
    level_display_name character varying(255) NOT NULL,
    placement_date timestamp(6) without time zone DEFAULT CURRENT_TIMESTAMP,
    session_id bigint,
    is_current boolean DEFAULT true,
    created_at timestamp(6) without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp(6) without time zone DEFAULT CURRENT_TIMESTAMP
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


ALTER SEQUENCE public.student_placement_levels_id_seq OWNER TO postgres;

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


ALTER SEQUENCE public.student_responses_id_seq OWNER TO postgres;

--
-- Name: student_responses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.student_responses_id_seq OWNED BY public.student_responses.id;


--
-- Name: teacher_h5p_tests; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.teacher_h5p_tests (
    id bigint NOT NULL,
    average_score double precision,
    created_at timestamp(6) without time zone,
    description text,
    description_ar text,
    duree_minutes integer,
    h5p_content jsonb,
    h5p_file_name character varying(255),
    h5p_file_path text,
    h5p_file_size bigint,
    h5p_metadata jsonb,
    is_active boolean,
    is_published boolean,
    matiere character varying(255) NOT NULL,
    matiere_ar character varying(255),
    niveau character varying(255) NOT NULL,
    nombre_questions integer,
    passing_score double precision,
    published_at timestamp(6) without time zone,
    teacher_id bigint NOT NULL,
    test_id character varying(255) NOT NULL,
    titre character varying(255) NOT NULL,
    titre_ar character varying(255),
    total_attempts integer,
    updated_at timestamp(6) without time zone
);


ALTER TABLE public.teacher_h5p_tests OWNER TO postgres;

--
-- Name: teacher_h5p_tests_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.teacher_h5p_tests_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.teacher_h5p_tests_id_seq OWNER TO postgres;

--
-- Name: teacher_h5p_tests_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.teacher_h5p_tests_id_seq OWNED BY public.teacher_h5p_tests.id;


--
-- Name: teachers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.teachers (
    id bigint NOT NULL,
    created_at timestamp(6) without time zone,
    email character varying(255) NOT NULL,
    is_active boolean,
    is_verified boolean,
    last_login timestamp(6) without time zone,
    matiere character varying(255) NOT NULL,
    matiere_ar character varying(255),
    niveau character varying(255) NOT NULL,
    nom character varying(255) NOT NULL,
    password character varying(255) NOT NULL,
    prenom character varying(255) NOT NULL,
    telephone character varying(255),
    test_id character varying(255) NOT NULL,
    updated_at timestamp(6) without time zone,
    username character varying(255) NOT NULL,
    first_name character varying(255) NOT NULL,
    grade_level character varying(255),
    last_name character varying(255) NOT NULL,
    school character varying(255),
    subject character varying(255) NOT NULL,
    user_id bigint NOT NULL
);


ALTER TABLE public.teachers OWNER TO postgres;

--
-- Name: teachers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.teachers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.teachers_id_seq OWNER TO postgres;

--
-- Name: teachers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.teachers_id_seq OWNED BY public.teachers.id;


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


ALTER SEQUENCE public.test_results_id_seq OWNER TO postgres;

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


ALTER SEQUENCE public.test_sessions_id_seq OWNER TO postgres;

--
-- Name: test_sessions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.test_sessions_id_seq OWNED BY public.test_sessions.id;


--
-- Name: v_group_profiles; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.v_group_profiles AS
 SELECT ag.id AS group_id,
    ag.session_id,
    ag.name AS group_name,
    ag.effectif,
    ag.profile,
    ag.lacunes_principales,
    count(agm.id) AS actual_members
   FROM (public.ai_groups ag
     LEFT JOIN public.ai_group_members agm ON (((ag.id = agm.group_id) AND (agm.is_active = true))))
  GROUP BY ag.id, ag.session_id, ag.name, ag.effectif, ag.profile, ag.lacunes_principales;


ALTER VIEW public.v_group_profiles OWNER TO postgres;

--
-- Name: ai_group_members id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ai_group_members ALTER COLUMN id SET DEFAULT nextval('public.ai_group_members_id_seq'::regclass);


--
-- Name: ai_groups id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ai_groups ALTER COLUMN id SET DEFAULT nextval('public.ai_groups_id_seq'::regclass);


--
-- Name: ai_recommendations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ai_recommendations ALTER COLUMN id SET DEFAULT nextval('public.ai_recommendations_id_seq'::regclass);


--
-- Name: diagnostic_domains id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diagnostic_domains ALTER COLUMN id SET DEFAULT nextval('public.diagnostic_domains_id_seq'::regclass);


--
-- Name: diagnostic_questions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diagnostic_questions ALTER COLUMN id SET DEFAULT nextval('public.diagnostic_questions_id_seq'::regclass);


--
-- Name: diagnostic_tests id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diagnostic_tests ALTER COLUMN id SET DEFAULT nextval('public.diagnostic_tests_id_seq'::regclass);


--
-- Name: group_progression id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.group_progression ALTER COLUMN id SET DEFAULT nextval('public.group_progression_id_seq'::regclass);


--
-- Name: h5p_test_results id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.h5p_test_results ALTER COLUMN id SET DEFAULT nextval('public.h5p_test_results_id_seq'::regclass);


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
-- Name: recommended_contents id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recommended_contents ALTER COLUMN id SET DEFAULT nextval('public.recommended_contents_id_seq'::regclass);


--
-- Name: student_alerts id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student_alerts ALTER COLUMN id SET DEFAULT nextval('public.student_alerts_id_seq'::regclass);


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
-- Name: teacher_h5p_tests id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teacher_h5p_tests ALTER COLUMN id SET DEFAULT nextval('public.teacher_h5p_tests_id_seq'::regclass);


--
-- Name: teachers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teachers ALTER COLUMN id SET DEFAULT nextval('public.teachers_id_seq'::regclass);


--
-- Name: test_results id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.test_results ALTER COLUMN id SET DEFAULT nextval('public.test_results_id_seq'::regclass);


--
-- Name: test_sessions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.test_sessions ALTER COLUMN id SET DEFAULT nextval('public.test_sessions_id_seq'::regclass);


--
-- Data for Name: ai_group_members; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ai_group_members (id, group_id, student_id, result_id, assignment_date, distance_to_centroid, is_active, left_date, reason_left) FROM stdin;
\.


--
-- Data for Name: ai_groups; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ai_groups (id, session_id, group_number, name, description, effectif, profile, lacunes_principales, niveau_global, clustering_algorithm, silhouette_score, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: ai_recommendations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ai_recommendations (id, group_id, parcours_json, priority_domains, estimated_duration_weeks, target_score, generated_at, algorithm_version, is_active) FROM stdin;
\.


--
-- Data for Name: diagnostic_domains; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.diagnostic_domains (id, code, name, name_ar, description, weight_percentage, created_at) FROM stdin;
1	calcul	Calcul et Opérations	الحساب والعمليات	Addition, soustraction, multiplication, division, calcul mental	20.00	2025-10-09 09:54:18.888852+00
2	geometrie	Géométrie	الهندسة	Figures géométriques, périmètres, aires, angles	20.00	2025-10-09 09:54:18.888852+00
3	mesures	Grandeurs et Mesures	المقادير والقياسات	Unités de mesure, conversions, problèmes de mesure	20.00	2025-10-09 09:54:18.888852+00
4	numeration	Numération	الأعداد	Grands nombres, fractions, décimaux, comparaison	20.00	2025-10-09 09:54:18.888852+00
5	problemes	Résolution de Problèmes	حل المسائل	Problèmes complexes, raisonnement logique, applications	20.00	2025-10-09 09:54:18.888852+00
\.


--
-- Data for Name: diagnostic_questions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.diagnostic_questions (id, test_id, domain_id, question_number, question_text, question_text_ar, question_type, options, correct_answer, points, difficulty, competency, time_limit_seconds, created_at, updated_at) FROM stdin;
1	1	1	1	Calcule: 45 678 + 32 945 = ?	\N	multiple_choice	["78 523", "78 623", "77 623", "79 623"]	78 623	4.00	medium	Addition de grands nombres	120	2025-10-09 09:54:18.901281+00	2025-10-09 09:54:18.901281+00
2	1	1	2	Calcule: 80 000 - 23 456 = ?	\N	multiple_choice	["56 544", "57 544", "56 644", "57 644"]	56 544	4.00	medium	Soustraction avec retenue	120	2025-10-09 09:54:18.901281+00	2025-10-09 09:54:18.901281+00
3	1	1	3	Calcule: 347 × 25 = ?	\N	multiple_choice	["8 575", "8 675", "8 775", "8 475"]	8 675	4.00	medium	Multiplication à 2 chiffres	120	2025-10-09 09:54:18.901281+00	2025-10-09 09:54:18.901281+00
4	1	1	4	Calcule: 3 456 ÷ 12 = ?	\N	multiple_choice	["288", "278", "298", "268"]	288	4.00	hard	Division euclidienne	120	2025-10-09 09:54:18.901281+00	2025-10-09 09:54:18.901281+00
5	1	1	5	Calcule: 15,75 + 8,6 = ?	\N	multiple_choice	["23,35", "24,35", "23,45", "24,45"]	24,35	4.00	medium	Addition de nombres décimaux	120	2025-10-09 09:54:18.901281+00	2025-10-09 09:54:18.901281+00
6	1	2	6	Un rectangle mesure 12 cm de longueur et 8 cm de largeur. Quel est son périmètre?	\N	multiple_choice	["40 cm", "36 cm", "48 cm", "20 cm"]	40 cm	4.00	easy	Calcul du périmètre	120	2025-10-09 09:54:18.901281+00	2025-10-09 09:54:18.901281+00
7	1	2	7	Un carré a un côté de 9 cm. Quelle est son aire?	\N	multiple_choice	["36 cm²", "72 cm²", "81 cm²", "18 cm²"]	81 cm²	4.00	easy	Calcul de l'aire	120	2025-10-09 09:54:18.901281+00	2025-10-09 09:54:18.901281+00
8	1	2	8	Un angle droit mesure:	\N	multiple_choice	["45°", "90°", "180°", "360°"]	90°	4.00	easy	Connaissance des angles	120	2025-10-09 09:54:18.901281+00	2025-10-09 09:54:18.901281+00
9	1	2	9	Combien de côtés a un triangle?	\N	multiple_choice	["2", "3", "4", "5"]	3	4.00	easy	Propriétés des figures	120	2025-10-09 09:54:18.901281+00	2025-10-09 09:54:18.901281+00
10	1	2	10	Le rayon d'un cercle est de 5 cm. Quel est son diamètre?	\N	multiple_choice	["5 cm", "10 cm", "15 cm", "20 cm"]	10 cm	4.00	medium	Relation rayon-diamètre	120	2025-10-09 09:54:18.901281+00	2025-10-09 09:54:18.901281+00
11	1	3	11	Convertis: 3 km = ? m	\N	multiple_choice	["30 m", "300 m", "3 000 m", "30 000 m"]	3 000 m	4.00	easy	Conversion km/m	120	2025-10-09 09:54:18.901281+00	2025-10-09 09:54:18.901281+00
12	1	3	12	Convertis: 5 kg = ? g	\N	multiple_choice	["50 g", "500 g", "5 000 g", "50 000 g"]	5 000 g	4.00	easy	Conversion kg/g	120	2025-10-09 09:54:18.901281+00	2025-10-09 09:54:18.901281+00
13	1	3	13	Convertis: 2,5 L = ? mL	\N	multiple_choice	["25 mL", "250 mL", "2 500 mL", "25 000 mL"]	2 500 mL	4.00	medium	Conversion L/mL	120	2025-10-09 09:54:18.901281+00	2025-10-09 09:54:18.901281+00
14	1	3	14	Combien de minutes y a-t-il dans 2 heures et 30 minutes?	\N	multiple_choice	["120 min", "130 min", "140 min", "150 min"]	150 min	4.00	medium	Conversion temps	120	2025-10-09 09:54:18.901281+00	2025-10-09 09:54:18.901281+00
15	1	3	15	Tu achètes un livre à 35,50 DH. Tu paies avec un billet de 50 DH. Combien te rend-on?	\N	multiple_choice	["14,50 DH", "15,50 DH", "14 DH", "15 DH"]	14,50 DH	4.00	medium	Calcul de monnaie	120	2025-10-09 09:54:18.901281+00	2025-10-09 09:54:18.901281+00
16	1	4	16	Quel est le chiffre des dizaines de mille dans 456 789?	\N	multiple_choice	["4", "5", "6", "7"]	5	4.00	medium	Valeur positionnelle	120	2025-10-09 09:54:18.901281+00	2025-10-09 09:54:18.901281+00
17	1	4	17	Quelle fraction représente la moitié?	\N	multiple_choice	["1/3", "1/2", "1/4", "2/3"]	1/2	4.00	easy	Compréhension des fractions	120	2025-10-09 09:54:18.901281+00	2025-10-09 09:54:18.901281+00
18	1	4	18	Range ces nombres du plus petit au plus grand: 5,8 - 5,08 - 5,80 - 5,88	\N	multiple_choice	["5,08 ; 5,8 ; 5,80 ; 5,88", "5,8 ; 5,08 ; 5,80 ; 5,88", "5,88 ; 5,80 ; 5,8 ; 5,08", "5,08 ; 5,80 ; 5,8 ; 5,88"]	5,08 ; 5,8 ; 5,80 ; 5,88	4.00	hard	Comparaison de décimaux	120	2025-10-09 09:54:18.901281+00	2025-10-09 09:54:18.901281+00
19	1	4	19	Décompose 73 254: 73 254 = ?	\N	multiple_choice	["70 000 + 3 000 + 200 + 50 + 4", "7 000 + 3 000 + 200 + 50 + 4", "70 000 + 300 + 20 + 5 + 4", "7 000 + 300 + 200 + 50 + 4"]	70 000 + 3 000 + 200 + 50 + 4	4.00	medium	Décomposition de nombres	120	2025-10-09 09:54:18.901281+00	2025-10-09 09:54:18.901281+00
20	1	4	20	50% de 80 = ?	\N	multiple_choice	["20", "30", "40", "50"]	40	4.00	medium	Calcul de pourcentages	120	2025-10-09 09:54:18.901281+00	2025-10-09 09:54:18.901281+00
21	1	5	21	Ahmed a 245 billes. Il en donne 87 à son ami. Combien lui en reste-t-il?	\N	multiple_choice	["158", "168", "148", "178"]	158	4.00	easy	Problème à 1 étape	120	2025-10-09 09:54:18.901281+00	2025-10-09 09:54:18.901281+00
22	1	5	22	Une école a 6 classes de 28 élèves chacune. Combien y a-t-il d'élèves en tout?	\N	multiple_choice	["148", "158", "168", "178"]	168	4.00	medium	Problème multiplicatif	120	2025-10-09 09:54:18.901281+00	2025-10-09 09:54:18.901281+00
23	1	5	23	Un gâteau est partagé en 8 parts égales. Si on mange 3 parts, quelle fraction du gâteau reste-t-il?	\N	multiple_choice	["3/8", "5/8", "1/2", "2/8"]	5/8	4.00	medium	Problème avec fractions	120	2025-10-09 09:54:18.901281+00	2025-10-09 09:54:18.901281+00
24	1	5	24	Un train part à 8h15 et arrive à 11h45. Combien de temps a duré le voyage?	\N	multiple_choice	["3h", "3h15", "3h30", "3h45"]	3h30	4.00	hard	Problème de durée	120	2025-10-09 09:54:18.901281+00	2025-10-09 09:54:18.901281+00
25	1	5	25	Un commerçant achète 50 kg de pommes à 12 DH le kg. Il les revend à 15 DH le kg. Combien gagne-t-il?	\N	multiple_choice	["100 DH", "150 DH", "200 DH", "250 DH"]	150 DH	4.00	hard	Problème multi-étapes	120	2025-10-09 09:54:18.901281+00	2025-10-09 09:54:18.901281+00
\.


--
-- Data for Name: diagnostic_tests; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.diagnostic_tests (id, name, description, target_level, total_points, total_questions, duration_minutes, is_active, created_at, updated_at) FROM stdin;
1	Test Diagnostic Mathématiques CE6	Test de positionnement pour identifier les besoins des élèves de CE6 en mathématiques. Ce test évalue 5 domaines: Calcul, Géométrie, Mesures, Numération et Résolution de Problèmes.	CE6	100	25	45	t	2025-10-09 09:54:18.898236+00	2025-10-09 09:54:18.898236+00
\.


--
-- Data for Name: group_progression; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.group_progression (id, group_id, month_number, test_date, avg_improvement, domain_improvements, students_reached_goal, students_total, success_rate, created_at) FROM stdin;
\.


--
-- Data for Name: h5p_test_results; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.h5p_test_results (id, answers, completed_at, created_at, duration_seconds, interaction_data, matiere, max_score, niveau, percentage, score, student_id, tarl_level, test_id) FROM stdin;
\.


--
-- Data for Name: placement_test_objectives; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.placement_test_objectives (id, test_id, objective_number, title, description, questions_count, passing_threshold, created_at, updated_at) FROM stdin;
4	2	1	Lire correctement des nombres à deux chiffres	L'élève doit pouvoir lire et écrire des nombres de 10 à 99	2	70	2025-10-09 08:57:35.375117	2025-10-09 08:57:35.375117
5	2	2	Effectuer des additions simples	Additions sans retenue avec des nombres à deux chiffres	3	70	2025-10-09 08:57:35.375117	2025-10-09 08:57:35.375117
6	2	3	Effectuer des soustractions simples	Soustractions sans retenue avec des nombres à deux chiffres	3	70	2025-10-09 08:57:35.375117	2025-10-09 08:57:35.375117
7	2	4	Répondre à des multiplications élémentaires	Tables de multiplication de 1 à 5	2	70	2025-10-09 08:57:35.375117	2025-10-09 08:57:35.375117
8	3	1	Effectuer des additions avec retenue	Additions avec retenue sur des nombres à deux ou trois chiffres	3	70	2025-10-09 08:57:35.377297	2025-10-09 08:57:35.377297
9	3	2	Effectuer des soustractions avec retenue	Soustractions avec retenue sur des nombres à deux ou trois chiffres	3	70	2025-10-09 08:57:35.377297	2025-10-09 08:57:35.377297
10	3	3	Résoudre des multiplications complètes	Tables de multiplication de 1 à 10	3	70	2025-10-09 08:57:35.377297	2025-10-09 08:57:35.377297
11	3	4	Résoudre des problèmes simples	Problèmes de la vie quotidienne (achats, partages, distances)	3	70	2025-10-09 08:57:35.377297	2025-10-09 08:57:35.377297
12	4	1	Lire et écrire des nombres jusqu'à 999 999	Maîtrise de la numération jusqu'aux centaines de milliers	3	70	2025-10-09 08:57:35.37958	2025-10-09 08:57:35.37958
13	4	2	Décomposer des nombres	Décomposition en unités, dizaines, centaines, milliers, etc.	3	70	2025-10-09 08:57:35.37958	2025-10-09 08:57:35.37958
14	4	3	Maîtriser les quatre opérations	Addition, soustraction, multiplication, division avec reste	3	70	2025-10-09 08:57:35.37958	2025-10-09 08:57:35.37958
15	4	4	Lire et interpréter des fractions simples	Fractions ½, ¼, ⅓ et leur signification	3	70	2025-10-09 08:57:35.37958	2025-10-09 08:57:35.37958
16	4	5	Effectuer des opérations avec des fractions	Addition et comparaison de fractions simples	3	70	2025-10-09 08:57:35.37958	2025-10-09 08:57:35.37958
17	5	1	Résoudre des problèmes complexes	Problèmes combinant plusieurs opérations	4	70	2025-10-09 08:57:35.381791	2025-10-09 08:57:35.381791
18	5	2	Résoudre des problèmes avec fractions	Problèmes impliquant des fractions (partage équitable, recettes)	3	70	2025-10-09 08:57:35.381791	2025-10-09 08:57:35.381791
19	5	3	Applications concrètes élaborées	Situations concrètes (budget, surfaces, temps)	3	70	2025-10-09 08:57:35.381791	2025-10-09 08:57:35.381791
20	6	1	Numération (الأعداد)	Compter, reconnaître et écrire les nombres de 1 à 100	3	70	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
21	6	2	Opérations de base (العمليات)	Addition et soustraction simples (nombres < 20)	3	70	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
22	6	3	Formes (الأشكال)	Reconnaître les formes de base	3	70	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
23	6	4	Mesures (القياسات)	Comparer et mesurer (grand, petit, long, court)	3	70	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
24	6	5	Problèmes (المسائل)	Résoudre des problèmes simples du quotidien	3	70	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
25	7	1	Numération (الأعداد)	Lire, écrire et comparer les nombres jusqu'à 1000	4	70	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
26	7	2	Multiplication et Division	Tables de multiplication et divisions simples	4	70	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
27	7	3	Géométrie (الهندسة)	Propriétés des figures, périmètre	3	70	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
28	7	4	Mesures (القياسات)	Longueurs, masses, conversions simples	3	70	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
29	7	5	Résolution de problèmes	Problèmes à 1 ou 2 étapes	4	70	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
\.


--
-- Data for Name: placement_test_questions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.placement_test_questions (id, test_id, objective_id, question_number, question_text, question_type, options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at) FROM stdin;
9	2	4	1	Comment lit-on le nombre 25 ?	multiple_choice	["vingt-cinq", "deux-cinq", "vingt cinq", "deux cinq"]	vingt-cinq	Le nombre 25 se lit "vingt-cinq"	easy	30	1	2025-10-09 08:57:56.405019	2025-10-09 08:57:56.405019
10	2	4	2	Quel nombre correspond à "soixante-trois" ?	multiple_choice	["63", "36", "53", "73"]	63	"Soixante-trois" s'écrit 63	easy	30	1	2025-10-09 08:57:56.405019	2025-10-09 08:57:56.405019
11	2	5	1	Combien font 15 + 12 ?	multiple_choice	["25", "26", "27", "28"]	27	15 + 12 = 27	medium	45	1	2025-10-09 08:57:56.409155	2025-10-09 08:57:56.409155
12	2	5	2	Combien font 23 + 14 ?	multiple_choice	["35", "36", "37", "38"]	37	23 + 14 = 37	medium	45	1	2025-10-09 08:57:56.409155	2025-10-09 08:57:56.409155
13	2	5	3	Combien font 9 + 4 ?	multiple_choice	["12", "13", "14", "15"]	13	9 + 4 = 13	medium	45	1	2025-10-09 08:57:56.409155	2025-10-09 08:57:56.409155
14	2	6	1	Combien font 18 - 7 ?	multiple_choice	["10", "11", "12", "13"]	11	18 - 7 = 11	medium	45	1	2025-10-09 08:57:56.41271	2025-10-09 08:57:56.41271
15	2	6	2	Combien font 25 - 13 ?	multiple_choice	["11", "12", "13", "14"]	12	25 - 13 = 12	medium	45	1	2025-10-09 08:57:56.41271	2025-10-09 08:57:56.41271
16	2	6	3	Combien font 12 - 7 ?	multiple_choice	["4", "5", "6", "7"]	5	12 - 7 = 5	medium	45	1	2025-10-09 08:57:56.41271	2025-10-09 08:57:56.41271
17	2	7	1	Combien font 3 × 4 ?	multiple_choice	["10", "11", "12", "13"]	12	3 × 4 = 12	medium	45	1	2025-10-09 08:57:56.416272	2025-10-09 08:57:56.416272
18	2	7	2	Combien font 5 × 2 ?	multiple_choice	["8", "9", "10", "11"]	10	5 × 2 = 10	medium	45	1	2025-10-09 08:57:56.416272	2025-10-09 08:57:56.416272
19	3	8	1	Combien font 47 + 38 ?	multiple_choice	["75", "85", "95", "105"]	85	47 + 38 = 85 (avec retenue)	medium	60	1	2025-10-09 08:57:56.419204	2025-10-09 08:57:56.419204
20	3	8	2	Combien font 156 + 89 ?	multiple_choice	["235", "245", "255", "265"]	245	156 + 89 = 245 (avec retenue)	medium	60	1	2025-10-09 08:57:56.419204	2025-10-09 08:57:56.419204
21	3	8	3	Combien font 234 + 167 ?	multiple_choice	["391", "401", "411", "421"]	401	234 + 167 = 401 (avec retenue)	medium	60	1	2025-10-09 08:57:56.419204	2025-10-09 08:57:56.419204
22	3	9	1	Combien font 52 - 27 ?	multiple_choice	["23", "24", "25", "26"]	25	52 - 27 = 25 (avec retenue)	medium	60	1	2025-10-09 08:57:56.423508	2025-10-09 08:57:56.423508
23	3	9	2	Combien font 143 - 68 ?	multiple_choice	["65", "75", "85", "95"]	75	143 - 68 = 75 (avec retenue)	medium	60	1	2025-10-09 08:57:56.423508	2025-10-09 08:57:56.423508
24	3	9	3	Combien font 201 - 87 ?	multiple_choice	["104", "114", "124", "134"]	114	201 - 87 = 114 (avec retenue)	medium	60	1	2025-10-09 08:57:56.423508	2025-10-09 08:57:56.423508
25	3	10	1	Combien font 7 × 8 ?	multiple_choice	["54", "56", "58", "60"]	56	7 × 8 = 56	medium	45	1	2025-10-09 08:57:56.427116	2025-10-09 08:57:56.427116
26	3	10	2	Combien font 9 × 6 ?	multiple_choice	["52", "54", "56", "58"]	54	9 × 6 = 54	medium	45	1	2025-10-09 08:57:56.427116	2025-10-09 08:57:56.427116
27	3	10	3	Combien font 12 × 4 ?	multiple_choice	["46", "48", "50", "52"]	48	12 × 4 = 48	medium	45	1	2025-10-09 08:57:56.427116	2025-10-09 08:57:56.427116
28	3	11	1	Ahmed a 15 bonbons. Il en donne 7 à sa sœur. Combien lui reste-t-il ?	multiple_choice	["6", "7", "8", "9"]	8	15 - 7 = 8 bonbons restants	medium	60	1	2025-10-09 08:57:56.429815	2025-10-09 08:57:56.429815
29	3	11	2	Une classe a 24 élèves. 3 élèves sont absents. Combien d'élèves sont présents ?	multiple_choice	["20", "21", "22", "23"]	21	24 - 3 = 21 élèves présents	medium	60	1	2025-10-09 08:57:56.429815	2025-10-09 08:57:56.429815
30	3	11	3	Un livre coûte 35 dirhams. Fatima a 50 dirhams. Combien lui restera-t-il ?	multiple_choice	["10", "15", "20", "25"]	15	50 - 35 = 15 dirhams restants	medium	60	1	2025-10-09 08:57:56.429815	2025-10-09 08:57:56.429815
31	4	12	1	Comment lit-on le nombre 45 678 ?	multiple_choice	["quarante-cinq mille six cent soixante-dix-huit", "quarante-cinq mille six cent soixante-huit", "quarante-cinq mille six cent soixante-seize", "quarante-cinq mille six cent soixante-dix"]	quarante-cinq mille six cent soixante-dix-huit	45 678 se lit "quarante-cinq mille six cent soixante-dix-huit"	hard	60	1	2025-10-09 08:57:56.432443	2025-10-09 08:57:56.432443
32	4	12	2	Quel nombre correspond à "deux cent mille trois cent quarante-cinq" ?	multiple_choice	["200 345", "203 045", "230 045", "200 435"]	200 345	"Deux cent mille trois cent quarante-cinq" s'écrit 200 345	hard	60	1	2025-10-09 08:57:56.432443	2025-10-09 08:57:56.432443
33	4	12	3	Dans le nombre 789 123, quel est le chiffre des dizaines de milliers ?	multiple_choice	["7", "8", "9", "1"]	8	Dans 789 123, le chiffre des dizaines de milliers est 8	hard	60	1	2025-10-09 08:57:56.432443	2025-10-09 08:57:56.432443
34	4	13	1	Comment décompose-t-on 2 456 ?	multiple_choice	["2 000 + 400 + 50 + 6", "2 000 + 450 + 6", "2 400 + 50 + 6", "2 000 + 400 + 56"]	2 000 + 400 + 50 + 6	2 456 = 2 000 + 400 + 50 + 6	hard	60	1	2025-10-09 08:57:56.434218	2025-10-09 08:57:56.434218
35	4	13	2	Combien de centaines dans 3 750 ?	multiple_choice	["3", "37", "375", "3 750"]	37	Dans 3 750, il y a 37 centaines (3 750 ÷ 100 = 37,5)	hard	60	1	2025-10-09 08:57:56.434218	2025-10-09 08:57:56.434218
36	4	13	3	Quelle est la valeur du chiffre 5 dans 45 678 ?	multiple_choice	["5", "50", "5 000", "50 000"]	5 000	Le chiffre 5 dans 45 678 vaut 5 000 (position des milliers)	hard	60	1	2025-10-09 08:57:56.434218	2025-10-09 08:57:56.434218
37	4	14	1	Combien font 456 × 23 ?	multiple_choice	["10 488", "10 498", "10 508", "10 518"]	10 488	456 × 23 = 10 488	hard	90	1	2025-10-09 08:57:56.436625	2025-10-09 08:57:56.436625
38	4	14	2	Combien font 1 234 ÷ 6 ? (avec reste)	multiple_choice	["205 reste 4", "204 reste 4", "205 reste 3", "204 reste 3"]	205 reste 4	1 234 ÷ 6 = 205 reste 4	hard	90	1	2025-10-09 08:57:56.436625	2025-10-09 08:57:56.436625
39	4	14	3	Combien font 789 - 456 ?	multiple_choice	["323", "333", "343", "353"]	333	789 - 456 = 333	hard	60	1	2025-10-09 08:57:56.436625	2025-10-09 08:57:56.436625
40	4	15	1	Que représente la fraction 1/2 ?	multiple_choice	["la moitié", "le tiers", "le quart", "le double"]	la moitié	1/2 représente la moitié d'un tout	hard	60	1	2025-10-09 08:57:56.442648	2025-10-09 08:57:56.442648
41	4	15	2	Si on partage 12 bonbons en 4 parts égales, combien y a-t-il de bonbons par part ?	multiple_choice	["2", "3", "4", "6"]	3	12 ÷ 4 = 3 bonbons par part	hard	60	1	2025-10-09 08:57:56.442648	2025-10-09 08:57:56.442648
42	4	15	3	Quelle fraction représente 3 parts sur 8 ?	multiple_choice	["3/8", "8/3", "3/11", "8/11"]	3/8	3 parts sur 8 s'écrit 3/8	hard	60	1	2025-10-09 08:57:56.442648	2025-10-09 08:57:56.442648
43	4	16	1	Combien font 1/4 + 1/4 ?	multiple_choice	["1/8", "1/4", "1/2", "2/4"]	1/2	1/4 + 1/4 = 2/4 = 1/2	hard	60	1	2025-10-09 08:57:56.447007	2025-10-09 08:57:56.447007
44	4	16	2	Quelle est la plus grande : 1/3 ou 1/2 ?	multiple_choice	["1/3", "1/2", "elles sont égales", "je ne sais pas"]	1/2	1/2 est plus grand que 1/3	hard	60	1	2025-10-09 08:57:56.447007	2025-10-09 08:57:56.447007
45	4	16	3	Combien font 1/2 + 1/3 ?	multiple_choice	["2/5", "3/5", "4/5", "5/6"]	5/6	1/2 + 1/3 = 3/6 + 2/6 = 5/6	hard	90	1	2025-10-09 08:57:56.447007	2025-10-09 08:57:56.447007
46	5	17	1	Un magasin vend des cahiers à 12 dirhams chacun. Ahmed achète 5 cahiers et paie avec un billet de 100 dirhams. Combien lui rend-on ?	multiple_choice	["35", "40", "45", "50"]	40	5 × 12 = 60 dirhams. 100 - 60 = 40 dirhams de monnaie	hard	90	1	2025-10-09 08:57:56.449689	2025-10-09 08:57:56.449689
47	5	17	2	Une école a 240 élèves. 3/8 des élèves sont en CE3. Combien d'élèves sont en CE3 ?	multiple_choice	["80", "90", "100", "110"]	90	240 × 3/8 = 240 × 3 ÷ 8 = 90 élèves	hard	90	1	2025-10-09 08:57:56.449689	2025-10-09 08:57:56.449689
48	5	17	3	Un rectangle a une longueur de 15 cm et une largeur de 8 cm. Quelle est son aire ?	multiple_choice	["100 cm²", "110 cm²", "120 cm²", "130 cm²"]	120 cm²	Aire = longueur × largeur = 15 × 8 = 120 cm²	hard	90	1	2025-10-09 08:57:56.449689	2025-10-09 08:57:56.449689
49	5	17	4	Un train part à 14h30 et arrive à 17h45. Combien de temps dure le voyage ?	multiple_choice	["3h15", "3h30", "3h45", "4h15"]	3h15	De 14h30 à 17h45 = 3 heures et 15 minutes	hard	90	1	2025-10-09 08:57:56.449689	2025-10-09 08:57:56.449689
50	5	18	1	Fatima a 24 bonbons. Elle en donne 1/3 à sa sœur et 1/4 à son frère. Combien lui reste-t-il ?	multiple_choice	["10", "12", "14", "16"]	10	1/3 de 24 = 8, 1/4 de 24 = 6. 24 - 8 - 6 = 10 bonbons	hard	90	1	2025-10-09 08:57:56.454383	2025-10-09 08:57:56.454383
51	5	18	2	Une recette demande 2/3 de tasse de farine. Si on double la recette, combien de farine faut-il ?	multiple_choice	["1 tasse", "1 1/3 tasse", "1 2/3 tasse", "2 tasses"]	1 1/3 tasse	2/3 × 2 = 4/3 = 1 1/3 tasse	hard	90	1	2025-10-09 08:57:56.454383	2025-10-09 08:57:56.454383
52	5	18	3	Un terrain est partagé en 3 parts égales. Ahmed reçoit 1/3, Fatima 1/4. Quelle fraction reste-t-il ?	multiple_choice	["1/12", "5/12", "7/12", "11/12"]	5/12	1 - 1/3 - 1/4 = 12/12 - 4/12 - 3/12 = 5/12	hard	90	1	2025-10-09 08:57:56.454383	2025-10-09 08:57:56.454383
53	5	19	1	Un budget familial est de 3000 dirhams. 40% pour la nourriture, 25% pour le logement, 15% pour les transports. Combien reste-t-il ?	multiple_choice	["400", "500", "600", "700"]	600	40% + 25% + 15% = 80%. 20% restant = 3000 × 0.20 = 600 dirhams	hard	90	1	2025-10-09 08:57:56.459407	2025-10-09 08:57:56.459407
54	5	19	2	Une piscine rectangulaire fait 25m de long et 12m de large. Quelle est sa surface en m² ?	multiple_choice	["300 m²", "350 m²", "400 m²", "450 m²"]	300 m²	Surface = 25 × 12 = 300 m²	hard	90	1	2025-10-09 08:57:56.459407	2025-10-09 08:57:56.459407
55	5	19	3	Un projet prend 6 jours. Ahmed a fait 2/3 du travail. Combien de jours lui reste-t-il ?	multiple_choice	["1 jour", "2 jours", "3 jours", "4 jours"]	2 jours	2/3 de 6 = 4 jours faits. 6 - 4 = 2 jours restants	hard	90	1	2025-10-09 08:57:56.459407	2025-10-09 08:57:56.459407
56	6	20	1	ما هو العدد؟ (Quel est ce nombre ?) 7	multiple_choice	["سبعة (sept)", "ستة (six)", "ثمانية (huit)", "تسعة (neuf)"]	سبعة (sept)	Le nombre 7 se lit "sept" en français et "سبعة" en arabe	easy	60	1	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
57	6	20	2	عد من 1 إلى 10 | Compte de 1 à 10. Quel nombre vient après 9 ?	text	\N	10	Après 9 vient 10	easy	60	1	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
58	6	20	3	رتب الأعداد | Range dans l'ordre : 5, 2, 8	multiple_choice	["2, 5, 8", "8, 5, 2", "5, 2, 8", "2, 8, 5"]	2, 5, 8	L'ordre croissant : 2, 5, 8	medium	90	1	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
59	6	21	4	احسب | Calcule : 3 + 2 = ?	text	\N	5	3 + 2 = 5	easy	60	1	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
60	6	21	5	احسب | Calcule : 7 + 3 = ?	text	\N	10	7 + 3 = 10	easy	60	1	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
61	6	21	6	احسب | Calcule : 8 - 3 = ?	text	\N	5	8 - 3 = 5	medium	90	1	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
62	6	22	7	ما هو هذا الشكل؟ | Quelle est cette forme ? Un carré a :	multiple_choice	["3 côtés", "4 côtés égaux", "5 côtés", "6 côtés"]	4 côtés égaux	Un carré a 4 côtés égaux (مربع له 4 أضلاع متساوية)	easy	60	1	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
63	6	22	8	أي شكل دائري؟ | Quelle forme est ronde ?	multiple_choice	["Carré (مربع)", "Triangle (مثلث)", "Cercle (دائرة)", "Rectangle (مستطيل)"]	Cercle (دائرة)	Le cercle est la forme ronde (الدائرة شكل مستدير)	easy	60	1	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
64	6	22	9	كم ضلعا للمثلث؟ | Combien de côtés a un triangle ?	multiple_choice	["2", "3", "4", "5"]	3	Un triangle a 3 côtés (المثلث له 3 أضلاع)	medium	90	1	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
65	6	23	10	أيهما أكبر؟ | Quel nombre est plus grand : 5 ou 8 ?	multiple_choice	["5", "8", "Égaux (متساويان)", "Impossible"]	8	8 est plus grand que 5 (8 أكبر من 5)	easy	60	1	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
66	6	23	11	أيهما أصغر؟ | Quel nombre est plus petit : 12 ou 9 ?	multiple_choice	["12", "9", "Égaux", "20"]	9	9 est plus petit que 12 (9 أصغر من 12)	easy	60	1	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
67	6	23	12	ما هو الأطول؟ | Qu'est-ce qui est plus long : 10 cm ou 5 cm ?	multiple_choice	["5 cm", "10 cm", "Pareil", "Aucun"]	10 cm	10 cm est plus long que 5 cm	medium	90	1	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
68	6	24	13	عند أحمد 3 تفاحات. أعطته أمه 2. كم تفاحة عنده الآن؟ | Ahmed a 3 pommes. Sa mère lui en donne 2. Combien en a-t-il maintenant ?	text	\N	5	Ahmed avait 3 pommes + 2 pommes = 5 pommes	easy	120	1	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
69	6	24	14	لدى فاطمة 7 أقلام. أعطت 3 لصديقتها. كم قلما بقي؟ | Fatima a 7 stylos. Elle en donne 3 à son amie. Combien lui en reste-t-il ?	text	\N	4	Fatima avait 7 stylos - 3 stylos = 4 stylos	medium	120	1	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
70	6	24	15	عند سارة 6 كتب وعند محمد 4 كتب. من لديه أكثر؟ | Sara a 6 livres et Mohamed en a 4. Qui en a le plus ?	multiple_choice	["Sara (سارة)", "Mohamed (محمد)", "Pareil (نفس العدد)", "On ne sait pas"]	Sara (سارة)	Sara a 6 livres, Mohamed a 4 livres. 6 > 4, donc Sara en a plus	medium	120	1	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
71	7	25	1	اكتب بالأرقام | Écris en chiffres : cent vingt-trois (مئة وثلاثة وعشرون)	text	\N	123	Cent vingt-trois = 123	easy	90	1	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
72	7	25	2	قارن | Compare : 256 ... 265	multiple_choice	["<", ">", "="]	<	256 est plus petit que 265, donc 256 < 265	medium	90	1	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
73	7	25	3	حلل العدد | 345 = 300 + 40 + ?	multiple_choice	["5", "4", "3", "45"]	5	345 = 300 + 40 + 5	medium	90	1	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
74	7	25	4	في العدد 728، ما قيمة الرقم 7؟ | Dans 728, quelle est la valeur du chiffre 7 ?	multiple_choice	["7", "70", "700", "7000"]	700	Le 7 est à la position des centaines : 700	medium	90	1	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
75	7	26	5	احسب | Calcule : 2 × 5 = ?	text	\N	10	2 × 5 = 10	easy	60	1	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
76	7	26	6	احسب | Calcule : 3 × 4 = ?	text	\N	12	3 × 4 = 12	easy	90	1	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
77	7	26	7	احسب | Calcule : 5 × 6 = ?	text	\N	30	5 × 6 = 30	medium	90	1	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
78	7	26	8	احسب | Calcule : 20 ÷ 4 = ?	text	\N	5	20 ÷ 4 = 5	medium	120	1	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
79	7	27	9	كم ضلعا للمستطيل؟ | Combien de côtés a un rectangle ?	multiple_choice	["3", "4", "5", "6"]	4	Un rectangle a 4 côtés	easy	60	1	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
80	7	27	10	أوجد المحيط | Périmètre d'un carré de côté 5 cm = ?	text	\N	20	Périmètre = 4 × côté = 4 × 5 = 20 cm	medium	120	2	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
81	7	27	11	كم زاوية قائمة في المربع؟ | Combien d'angles droits dans un carré ?	multiple_choice	["2", "3", "4", "5"]	4	Un carré a 4 angles droits	medium	90	1	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
82	7	28	12	حول | Convertis : 3 m = ? cm	text	\N	300	3 m = 3 × 100 = 300 cm	medium	120	1	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
83	7	28	13	حول | Convertis : 2 kg = ? g	text	\N	2000	2 kg = 2 × 1000 = 2000 g	medium	120	1	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
84	7	28	14	اقرأ الساعة | Il est 3:30. Dans 30 minutes, il sera :	multiple_choice	["3:00", "4:00", "3:30", "5:00"]	4:00	3:30 + 30 minutes = 4:00	medium	120	2	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
85	7	29	15	اشترى أحمد 3 أقلام بـ 5 دراهم للواحد. كم دفع؟ | Ahmed achète 3 stylos à 5 DH chacun. Combien paie-t-il ?	text	\N	15	3 stylos × 5 DH = 15 DH	medium	150	2	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
86	7	29	16	قسم 24 تفاحة على 6 أطفال بالتساوي. كم يأخذ كل طفل؟ | Partage 24 pommes entre 6 enfants. Combien chacun ?	text	\N	4	24 ÷ 6 = 4 pommes par enfant	medium	150	2	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
87	7	29	17	عند فاطمة 50 درهما. اشترت كتابا بـ 15 درهما. كم بقي؟ | Fatima a 50 DH. Elle achète un livre à 15 DH. Combien reste-t-il ?	text	\N	35	50 DH - 15 DH = 35 DH	medium	150	2	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
88	7	29	18	في الصف 12 ولدا و 15 بنتا. كم طفلا في المجموع؟ | Dans la classe : 12 garçons et 15 filles. Combien d'élèves au total ?	multiple_choice	["25", "27", "28", "30"]	27	12 + 15 = 27 élèves	medium	150	2	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
\.


--
-- Data for Name: placement_test_results; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.placement_test_results (id, session_id, student_id, test_id, level, total_questions, correct_answers, score_percentage, passed, objectives_passed, objectives_failed, time_spent, test_date, created_at, updated_at) FROM stdin;
141	101	1	2	debutant	10	5	54.63	f	2	1	640	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
142	102	2	2	debutant	10	6	65.46	f	1	1	596	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
143	103	3	2	debutant	10	6	66.79	f	1	1	572	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
144	104	4	2	debutant	10	5	55.35	f	2	2	565	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
145	105	5	2	debutant	10	5	56.56	f	2	1	869	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
146	106	6	2	debutant	10	5	51.47	f	2	2	432	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
147	107	7	2	debutant	10	5	59.84	f	1	2	315	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
148	108	8	2	debutant	10	5	53.22	f	1	1	798	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
149	109	9	2	debutant	10	5	58.66	f	2	1	344	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
150	110	10	2	debutant	10	6	62.33	f	2	2	401	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
151	111	11	2	debutant	10	6	63.63	f	1	2	558	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
152	112	12	2	debutant	10	5	56.92	f	1	1	711	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
153	113	13	2	debutant	10	5	53.3	f	2	1	429	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
154	114	14	2	debutant	10	6	61.31	f	2	1	562	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
155	115	15	2	debutant	10	6	63.98	f	2	1	894	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
156	116	16	2	debutant	10	6	63.96	f	2	1	457	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
157	117	17	2	debutant	10	6	69.08	f	2	2	597	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
158	118	18	2	debutant	10	5	58.55	f	1	2	561	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
159	119	19	2	debutant	10	5	50.71	f	2	2	731	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
160	120	20	2	debutant	10	6	65.17	f	1	2	760	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
161	121	21	2	debutant	10	5	55.49	f	1	1	782	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
162	122	22	2	debutant	10	5	56.06	f	2	1	683	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
163	123	23	2	debutant	10	6	63.58	f	2	1	860	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
164	124	24	2	debutant	10	5	59.25	f	2	2	756	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
165	125	25	2	debutant	10	6	63.49	f	1	1	417	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
166	126	26	2	debutant	10	5	55.14	f	1	1	453	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
167	127	27	2	debutant	10	5	50.16	f	1	2	569	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
168	128	28	2	debutant	10	6	66.11	f	1	2	599	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
169	129	29	2	debutant	10	6	61.37	f	1	2	326	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
170	130	30	2	debutant	10	7	79.31	t	4	0	667	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
171	130	30	3	intermediaire	12	7	60.34	f	1	2	493	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
172	131	31	2	debutant	10	8	82.76	t	4	0	702	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
173	131	31	3	intermediaire	12	6	58.28	f	2	1	434	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
174	132	32	2	debutant	10	9	99.25	t	4	0	896	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
175	132	32	3	intermediaire	12	7	65.48	f	2	1	676	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
176	133	33	2	debutant	10	9	97.09	t	4	0	558	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
177	133	33	3	intermediaire	12	7	66.28	f	1	1	428	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
178	134	34	2	debutant	10	7	77.6	t	4	0	481	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
179	134	34	3	intermediaire	12	6	50.76	f	2	2	436	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
180	135	35	2	debutant	10	7	71.28	t	4	0	845	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
181	135	35	3	intermediaire	12	7	62.55	f	1	1	604	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
182	136	36	2	debutant	10	8	81.35	t	4	0	530	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
183	136	36	3	intermediaire	12	7	62.64	f	1	1	434	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
184	137	37	2	debutant	10	9	94.18	t	4	0	575	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
185	137	37	3	intermediaire	12	7	61.05	f	2	2	376	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
186	138	38	2	debutant	10	7	72.14	t	4	0	701	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
187	138	38	3	intermediaire	12	6	52.58	f	1	2	363	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
188	139	39	2	debutant	10	8	81.85	t	4	0	882	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
189	139	39	3	intermediaire	12	6	54.37	f	2	1	812	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
190	140	40	2	debutant	10	8	80.63	t	4	0	743	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
191	140	40	3	intermediaire	12	6	56.7	f	2	1	838	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
192	141	41	2	debutant	10	8	80.63	t	4	0	801	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
193	141	41	3	intermediaire	12	7	59.75	f	1	1	564	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
194	142	42	2	debutant	10	9	95.66	t	4	0	713	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
195	142	42	3	intermediaire	12	7	65.9	f	2	1	351	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
196	143	43	2	debutant	10	9	95.08	t	4	0	711	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
197	143	43	3	intermediaire	12	7	62.87	f	2	2	544	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
198	144	44	2	debutant	10	7	77.94	t	4	0	430	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
199	144	44	3	intermediaire	12	6	56.52	f	2	2	754	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
200	145	45	2	debutant	10	9	98.93	t	4	0	517	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
201	145	45	3	intermediaire	12	6	51.85	f	2	2	501	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
202	146	46	2	debutant	10	8	85.81	t	4	0	533	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
203	146	46	3	intermediaire	12	7	58.93	f	2	1	654	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
204	147	47	2	debutant	10	7	79.49	t	4	0	407	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
205	147	47	3	intermediaire	12	6	55.76	f	1	1	606	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
206	148	48	2	debutant	10	7	74.7	t	4	0	730	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
207	148	48	3	intermediaire	12	6	56.46	f	2	2	679	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
208	149	49	2	debutant	10	7	71.24	t	4	0	497	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
209	149	49	3	intermediaire	12	7	65.51	f	1	1	599	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
210	150	50	2	debutant	10	8	87.07	t	4	0	346	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
211	150	50	3	intermediaire	12	8	66.75	f	1	2	422	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
212	151	51	2	debutant	10	8	89.36	t	4	0	894	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
213	151	51	3	intermediaire	12	6	56.03	f	2	1	749	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
214	152	52	2	debutant	10	8	89.09	t	4	0	809	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
215	152	52	3	intermediaire	12	6	50.78	f	1	1	512	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
216	153	53	2	debutant	10	9	93.95	t	4	0	433	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
217	153	53	3	intermediaire	12	6	51.87	f	2	1	461	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
218	154	54	2	debutant	10	9	93.29	t	4	0	838	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
219	154	54	3	intermediaire	12	7	61.48	f	1	1	649	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
220	155	55	2	debutant	10	7	79.12	t	4	0	686	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
221	155	55	3	intermediaire	12	6	53.75	f	1	1	581	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
222	156	56	2	debutant	10	7	70.85	t	4	0	637	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
223	156	56	3	intermediaire	12	6	52.36	f	1	2	456	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
224	157	57	2	debutant	10	7	78.37	t	4	0	562	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
225	157	57	3	intermediaire	12	7	61.45	f	2	1	315	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
226	158	58	2	debutant	10	9	94.96	t	4	0	693	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
227	158	58	3	intermediaire	12	8	68.45	f	2	2	383	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
228	159	59	2	debutant	10	7	71.01	t	4	0	866	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
229	159	59	3	intermediaire	12	7	62.43	f	2	1	349	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
230	160	60	2	debutant	10	8	86.21	t	4	0	647	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
231	160	60	3	intermediaire	12	7	60.94	f	2	1	678	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
232	161	61	2	debutant	10	7	75.25	t	4	0	577	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
233	161	61	3	intermediaire	12	8	69.07	f	2	2	414	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
234	162	62	2	debutant	10	7	70.07	t	4	0	579	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
235	162	62	3	intermediaire	12	6	55.61	f	2	2	635	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
236	163	63	2	debutant	10	9	93.39	t	4	0	689	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
237	163	63	3	intermediaire	12	6	53.65	f	1	1	554	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
238	164	64	2	debutant	10	9	99.42	t	4	0	756	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
239	164	64	3	intermediaire	12	6	50.1	f	2	2	706	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
240	165	65	2	debutant	10	7	73.56	t	4	0	471	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
241	165	65	3	intermediaire	12	6	51.08	f	1	2	813	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
242	166	66	2	debutant	10	8	85.95	t	4	0	714	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
243	166	66	3	intermediaire	12	7	59.64	f	2	1	624	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
244	167	67	2	debutant	10	7	74.1	t	4	0	848	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
245	167	67	3	intermediaire	12	6	58.05	f	2	2	839	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
246	168	68	2	debutant	10	8	85.07	t	4	0	570	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
247	168	68	3	intermediaire	12	6	57.41	f	2	1	782	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
248	169	69	2	debutant	10	7	76.3	t	4	0	322	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
249	169	69	3	intermediaire	12	6	53.54	f	2	2	865	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
250	170	70	4	avance	15	8	54.47	f	2	1	450	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
251	171	71	4	avance	15	7	51.64	f	2	2	852	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
252	172	72	4	avance	15	9	61.18	f	2	1	710	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
253	173	73	4	avance	15	8	59.63	f	1	1	588	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
254	174	74	4	avance	15	7	51.43	f	2	1	594	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
255	175	75	4	avance	15	8	57.85	f	1	2	643	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
256	176	76	4	avance	15	8	56.02	f	1	2	322	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
257	177	77	4	avance	15	10	69.25	f	1	1	461	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
258	178	78	4	avance	15	8	54.65	f	2	1	859	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
259	179	79	4	avance	15	10	68.04	f	1	1	602	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
260	180	80	4	avance	15	10	67.12	f	2	2	632	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
261	181	81	4	avance	15	10	66.79	f	1	2	552	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
262	182	82	4	avance	15	10	69.4	f	2	2	791	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
263	183	83	4	avance	15	9	66.07	f	1	2	445	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
264	184	84	4	avance	15	10	66.91	f	2	1	518	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
265	185	85	4	avance	15	7	51.19	f	1	1	434	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
266	186	86	4	avance	15	10	69.94	f	1	1	827	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
267	187	87	4	avance	15	9	62.36	f	1	1	360	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
268	188	88	4	avance	15	9	64.73	f	1	1	826	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
269	189	89	4	avance	15	9	65.75	f	2	2	316	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
270	190	90	2	debutant	10	9	90.54	t	4	0	822	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
271	190	90	4	avance	15	14	95.85	t	5	0	360	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
272	190	90	5	excellent	10	5	52.48	f	2	1	761	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
273	191	91	2	debutant	10	7	77.92	t	4	0	827	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
274	191	91	4	avance	15	14	94.85	t	5	0	383	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
275	191	91	5	excellent	10	5	51.2	f	1	1	433	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
276	192	92	2	debutant	10	7	70.59	t	4	0	794	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
277	192	92	4	avance	15	14	96.17	t	5	0	519	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
278	192	92	5	excellent	10	6	62.68	f	2	2	385	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
279	193	93	2	debutant	10	9	99.3	t	4	0	749	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
280	193	93	4	avance	15	13	87.8	t	5	0	592	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
281	193	93	5	excellent	10	6	67.57	f	2	1	787	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
282	194	94	2	debutant	10	8	85.58	t	4	0	708	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
283	194	94	4	avance	15	11	77.72	t	5	0	666	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
284	194	94	5	excellent	10	5	59.71	f	2	1	508	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
285	195	95	2	debutant	10	7	72.42	t	4	0	543	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
286	195	95	4	avance	15	10	70.06	t	5	0	858	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
287	195	95	5	excellent	10	6	65.74	f	1	1	875	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
288	196	96	2	debutant	10	7	72.82	t	4	0	813	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
289	196	96	4	avance	15	13	88.59	t	5	0	767	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
290	196	96	5	excellent	10	5	54.21	f	2	2	526	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
291	197	97	2	debutant	10	9	97.1	t	4	0	613	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
292	197	97	4	avance	15	10	70.66	t	5	0	641	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
293	197	97	5	excellent	10	5	59.41	f	2	2	511	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
294	198	98	2	debutant	10	8	84.15	t	4	0	853	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
295	198	98	4	avance	15	13	89.2	t	5	0	780	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
296	198	98	5	excellent	10	5	52.92	f	1	1	705	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
297	199	99	2	debutant	10	8	85.97	t	4	0	306	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
298	199	99	4	avance	15	13	89.87	t	5	0	479	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
299	199	99	5	excellent	10	6	61.66	f	1	1	465	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
300	200	100	2	debutant	10	6	69.9	f	2	2	399	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
301	201	150	2	debutant	10	8	75	t	4	0	680	2025-10-09 09:33:09.731519	2025-10-09 09:33:09.731519	2025-10-09 09:33:09.731519
302	201	150	3	intermediaire	12	10	82	t	4	0	920	2025-10-09 09:43:09.731519	2025-10-09 09:33:09.731519	2025-10-09 09:33:09.731519
303	201	150	4	avance	15	9	58	f	2	3	1150	2025-10-09 09:58:09.731519	2025-10-09 09:33:09.731519	2025-10-09 09:33:09.731519
\.


--
-- Data for Name: placement_test_sessions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.placement_test_sessions (id, student_id, subject, starting_level, current_level, final_level, session_status, tests_completed, total_time_spent, session_start, session_end, created_at, updated_at) FROM stdin;
101	1	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
201	150	maths	debutant	intermediaire	intermediaire	completed	3	2750	2025-10-09 09:33:09.731519	2025-10-09 10:03:09.731519	2025-10-09 09:33:09.731519	2025-10-09 09:33:09.731519
102	2	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
103	3	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
104	4	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
105	5	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
106	6	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
107	7	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
108	8	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
109	9	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
110	10	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
111	11	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
112	12	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
113	13	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
114	14	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
115	15	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
116	16	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
117	17	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
118	18	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
119	19	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
120	20	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
121	21	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
122	22	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
123	23	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
124	24	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
125	25	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
126	26	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
127	27	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
128	28	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
129	29	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
130	30	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
131	31	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
132	32	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
133	33	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
134	34	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
135	35	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
136	36	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
137	37	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
138	38	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
139	39	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
140	40	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
141	41	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
142	42	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
143	43	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
144	44	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
145	45	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
146	46	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
147	47	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
148	48	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
149	49	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
150	50	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
151	51	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
152	52	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
153	53	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
154	54	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
155	55	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
156	56	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
157	57	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
158	58	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
159	59	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
160	60	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
161	61	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
162	62	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
163	63	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
164	64	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
165	65	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
166	66	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
167	67	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
168	68	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
169	69	maths	debutant	intermediaire	intermediaire	completed	2	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
170	70	maths	debutant	avance	avance	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
171	71	maths	debutant	avance	avance	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
172	72	maths	debutant	avance	avance	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
173	73	maths	debutant	avance	avance	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
174	74	maths	debutant	avance	avance	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
175	75	maths	debutant	avance	avance	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
176	76	maths	debutant	avance	avance	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
177	77	maths	debutant	avance	avance	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
178	78	maths	debutant	avance	avance	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
179	79	maths	debutant	avance	avance	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
180	80	maths	debutant	avance	avance	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
181	81	maths	debutant	avance	avance	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
182	82	maths	debutant	avance	avance	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
183	83	maths	debutant	avance	avance	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
184	84	maths	debutant	avance	avance	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
185	85	maths	debutant	avance	avance	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
186	86	maths	debutant	avance	avance	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
187	87	maths	debutant	avance	avance	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
188	88	maths	debutant	avance	avance	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
189	89	maths	debutant	avance	avance	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
190	90	maths	debutant	excellent	excellent	completed	3	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
191	91	maths	debutant	excellent	excellent	completed	3	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
192	92	maths	debutant	excellent	excellent	completed	3	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
193	93	maths	debutant	excellent	excellent	completed	3	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
194	94	maths	debutant	excellent	excellent	completed	3	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
195	95	maths	debutant	excellent	excellent	completed	3	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
196	96	maths	debutant	excellent	excellent	completed	3	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
197	97	maths	debutant	excellent	excellent	completed	3	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
198	98	maths	debutant	excellent	excellent	completed	3	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
199	99	maths	debutant	excellent	excellent	completed	3	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
200	100	maths	debutant	debutant	debutant	completed	1	0	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
\.


--
-- Data for Name: placement_tests; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.placement_tests (id, subject, level, level_display_name, description, duration_minutes, max_questions, passing_threshold, objectives_count, is_active, created_at, updated_at) FROM stdin;
2	maths	debutant	Débutant	Niveau d'entrée avec opérations de base	20	10	70	4	t	2025-10-09 08:57:35.369189	2025-10-09 08:57:35.369189
3	maths	intermediaire	Intermédiaire	Opérations avec retenue et problèmes simples	20	12	70	4	t	2025-10-09 08:57:35.369189	2025-10-09 08:57:35.369189
4	maths	avance	Avancé	Nombres jusqu'à 999 999 et fractions simples	25	15	70	5	t	2025-10-09 08:57:35.369189	2025-10-09 08:57:35.369189
5	maths	excellent	Excellent	Problèmes complexes et applications concrètes	25	10	70	3	t	2025-10-09 08:57:35.369189	2025-10-09 08:57:35.369189
6	maths	CE1	CE1 - المستوى الأول	Test de positionnement mathématiques CE1 selon méthodologie TARL	30	15	70	5	t	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
7	maths	CE2	CE2 - المستوى الثاني	Test de positionnement mathématiques CE2 selon méthodologie TARL	35	18	70	5	t	2025-10-11 15:28:25.175634	2025-10-11 15:28:25.175634
15	francais	CE1	CE1 - المستوى الأول	Test de positionnement en Français pour le niveau CE1	25	16	70	4	t	2025-10-12 01:16:53.071575	2025-10-12 01:16:53.071575
16	francais	CE2	CE2 - المستوى الثاني	Test de positionnement en Français pour le niveau CE2	30	16	70	4	t	2025-10-12 01:16:53.080519	2025-10-12 01:16:53.080519
17	francais	CE6	CE6 - المستوى السادس	Test de positionnement en Français pour le niveau CE6	35	20	70	5	t	2025-10-12 01:16:53.084549	2025-10-12 01:16:53.084549
18	arabe	CE1	CE1 - المستوى الأول	اختبار تحديد المستوى في اللغة العربية للمستوى الأول	25	16	70	4	t	2025-10-12 01:16:53.087414	2025-10-12 01:16:53.087414
19	arabe	CE2	CE2 - المستوى الثاني	اختبار تحديد المستوى في اللغة العربية للمستوى الثاني	30	16	70	4	t	2025-10-12 01:16:53.087414	2025-10-12 01:16:53.087414
20	arabe	CE6	CE6 - المستوى السادس	اختبار تحديد المستوى في اللغة العربية للمستوى السادس	35	20	70	5	t	2025-10-12 01:16:53.087414	2025-10-12 01:16:53.087414
\.


--
-- Data for Name: recommended_contents; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.recommended_contents (id, recommendation_id, domain_code, week_number, title, description, content_type, duration_minutes, priority, url, created_at) FROM stdin;
\.


--
-- Data for Name: student_alerts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.student_alerts (id, student_id, group_id, alert_type, severity, message, recommendation, is_resolved, created_at, resolved_at, resolved_by) FROM stdin;
\.


--
-- Data for Name: student_levels; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.student_levels (id, created_at, last_updated, level, student_id, subject, updated_at) FROM stdin;
101	\N	\N	debutant	1	maths	\N
102	\N	\N	debutant	2	maths	\N
103	\N	\N	debutant	3	maths	\N
104	\N	\N	debutant	4	maths	\N
105	\N	\N	debutant	5	maths	\N
106	\N	\N	debutant	6	maths	\N
107	\N	\N	debutant	7	maths	\N
108	\N	\N	debutant	8	maths	\N
109	\N	\N	debutant	9	maths	\N
110	\N	\N	debutant	10	maths	\N
111	\N	\N	debutant	11	maths	\N
112	\N	\N	debutant	12	maths	\N
113	\N	\N	debutant	13	maths	\N
114	\N	\N	debutant	14	maths	\N
115	\N	\N	debutant	15	maths	\N
116	\N	\N	debutant	16	maths	\N
117	\N	\N	debutant	17	maths	\N
118	\N	\N	debutant	18	maths	\N
119	\N	\N	debutant	19	maths	\N
120	\N	\N	debutant	20	maths	\N
121	\N	\N	debutant	21	maths	\N
122	\N	\N	debutant	22	maths	\N
123	\N	\N	debutant	23	maths	\N
124	\N	\N	debutant	24	maths	\N
125	\N	\N	debutant	25	maths	\N
126	\N	\N	debutant	26	maths	\N
127	\N	\N	debutant	27	maths	\N
128	\N	\N	debutant	28	maths	\N
129	\N	\N	debutant	29	maths	\N
130	\N	\N	intermediaire	30	maths	\N
131	\N	\N	intermediaire	31	maths	\N
132	\N	\N	intermediaire	32	maths	\N
133	\N	\N	intermediaire	33	maths	\N
134	\N	\N	intermediaire	34	maths	\N
135	\N	\N	intermediaire	35	maths	\N
136	\N	\N	intermediaire	36	maths	\N
137	\N	\N	intermediaire	37	maths	\N
138	\N	\N	intermediaire	38	maths	\N
139	\N	\N	intermediaire	39	maths	\N
140	\N	\N	intermediaire	40	maths	\N
141	\N	\N	intermediaire	41	maths	\N
142	\N	\N	intermediaire	42	maths	\N
143	\N	\N	intermediaire	43	maths	\N
144	\N	\N	intermediaire	44	maths	\N
145	\N	\N	intermediaire	45	maths	\N
146	\N	\N	intermediaire	46	maths	\N
147	\N	\N	intermediaire	47	maths	\N
148	\N	\N	intermediaire	48	maths	\N
149	\N	\N	intermediaire	49	maths	\N
150	\N	\N	intermediaire	50	maths	\N
151	\N	\N	intermediaire	51	maths	\N
152	\N	\N	intermediaire	52	maths	\N
153	\N	\N	intermediaire	53	maths	\N
154	\N	\N	intermediaire	54	maths	\N
155	\N	\N	intermediaire	55	maths	\N
156	\N	\N	intermediaire	56	maths	\N
157	\N	\N	intermediaire	57	maths	\N
158	\N	\N	intermediaire	58	maths	\N
159	\N	\N	intermediaire	59	maths	\N
160	\N	\N	intermediaire	60	maths	\N
161	\N	\N	intermediaire	61	maths	\N
162	\N	\N	intermediaire	62	maths	\N
163	\N	\N	intermediaire	63	maths	\N
164	\N	\N	intermediaire	64	maths	\N
165	\N	\N	intermediaire	65	maths	\N
166	\N	\N	intermediaire	66	maths	\N
167	\N	\N	intermediaire	67	maths	\N
168	\N	\N	intermediaire	68	maths	\N
169	\N	\N	intermediaire	69	maths	\N
170	\N	\N	avance	70	maths	\N
171	\N	\N	avance	71	maths	\N
172	\N	\N	avance	72	maths	\N
173	\N	\N	avance	73	maths	\N
174	\N	\N	avance	74	maths	\N
175	\N	\N	avance	75	maths	\N
176	\N	\N	avance	76	maths	\N
177	\N	\N	avance	77	maths	\N
178	\N	\N	avance	78	maths	\N
179	\N	\N	avance	79	maths	\N
180	\N	\N	avance	80	maths	\N
181	\N	\N	avance	81	maths	\N
182	\N	\N	avance	82	maths	\N
183	\N	\N	avance	83	maths	\N
184	\N	\N	avance	84	maths	\N
185	\N	\N	avance	85	maths	\N
186	\N	\N	avance	86	maths	\N
187	\N	\N	avance	87	maths	\N
188	\N	\N	avance	88	maths	\N
189	\N	\N	avance	89	maths	\N
190	\N	\N	excellent	90	maths	\N
191	\N	\N	excellent	91	maths	\N
192	\N	\N	excellent	92	maths	\N
193	\N	\N	excellent	93	maths	\N
194	\N	\N	excellent	94	maths	\N
195	\N	\N	excellent	95	maths	\N
196	\N	\N	excellent	96	maths	\N
197	\N	\N	excellent	97	maths	\N
198	\N	\N	excellent	98	maths	\N
199	\N	\N	excellent	99	maths	\N
200	\N	\N	debutant	100	maths	\N
201	\N	\N	intermediaire	150	maths	\N
\.


--
-- Data for Name: student_placement_levels; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.student_placement_levels (id, student_id, subject, level, level_display_name, placement_date, session_id, is_current, created_at, updated_at) FROM stdin;
101	1	maths	debutant	Débutant	2025-10-09 09:23:50.054459	101	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
102	2	maths	debutant	Débutant	2025-10-09 09:23:50.054459	102	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
103	3	maths	debutant	Débutant	2025-10-09 09:23:50.054459	103	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
104	4	maths	debutant	Débutant	2025-10-09 09:23:50.054459	104	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
105	5	maths	debutant	Débutant	2025-10-09 09:23:50.054459	105	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
106	6	maths	debutant	Débutant	2025-10-09 09:23:50.054459	106	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
107	7	maths	debutant	Débutant	2025-10-09 09:23:50.054459	107	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
108	8	maths	debutant	Débutant	2025-10-09 09:23:50.054459	108	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
109	9	maths	debutant	Débutant	2025-10-09 09:23:50.054459	109	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
110	10	maths	debutant	Débutant	2025-10-09 09:23:50.054459	110	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
111	11	maths	debutant	Débutant	2025-10-09 09:23:50.054459	111	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
112	12	maths	debutant	Débutant	2025-10-09 09:23:50.054459	112	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
113	13	maths	debutant	Débutant	2025-10-09 09:23:50.054459	113	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
114	14	maths	debutant	Débutant	2025-10-09 09:23:50.054459	114	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
115	15	maths	debutant	Débutant	2025-10-09 09:23:50.054459	115	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
116	16	maths	debutant	Débutant	2025-10-09 09:23:50.054459	116	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
117	17	maths	debutant	Débutant	2025-10-09 09:23:50.054459	117	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
118	18	maths	debutant	Débutant	2025-10-09 09:23:50.054459	118	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
119	19	maths	debutant	Débutant	2025-10-09 09:23:50.054459	119	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
120	20	maths	debutant	Débutant	2025-10-09 09:23:50.054459	120	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
121	21	maths	debutant	Débutant	2025-10-09 09:23:50.054459	121	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
122	22	maths	debutant	Débutant	2025-10-09 09:23:50.054459	122	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
123	23	maths	debutant	Débutant	2025-10-09 09:23:50.054459	123	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
124	24	maths	debutant	Débutant	2025-10-09 09:23:50.054459	124	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
125	25	maths	debutant	Débutant	2025-10-09 09:23:50.054459	125	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
126	26	maths	debutant	Débutant	2025-10-09 09:23:50.054459	126	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
127	27	maths	debutant	Débutant	2025-10-09 09:23:50.054459	127	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
128	28	maths	debutant	Débutant	2025-10-09 09:23:50.054459	128	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
129	29	maths	debutant	Débutant	2025-10-09 09:23:50.054459	129	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
130	30	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	130	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
131	31	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	131	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
132	32	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	132	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
133	33	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	133	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
134	34	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	134	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
135	35	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	135	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
136	36	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	136	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
137	37	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	137	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
138	38	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	138	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
139	39	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	139	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
140	40	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	140	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
141	41	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	141	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
142	42	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	142	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
143	43	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	143	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
144	44	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	144	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
145	45	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	145	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
146	46	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	146	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
147	47	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	147	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
148	48	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	148	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
149	49	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	149	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
150	50	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	150	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
151	51	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	151	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
152	52	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	152	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
153	53	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	153	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
154	54	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	154	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
155	55	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	155	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
156	56	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	156	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
157	57	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	157	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
158	58	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	158	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
159	59	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	159	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
160	60	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	160	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
161	61	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	161	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
162	62	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	162	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
163	63	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	163	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
164	64	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	164	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
165	65	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	165	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
166	66	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	166	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
167	67	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	167	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
168	68	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	168	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
169	69	maths	intermediaire	Intermédiaire	2025-10-09 09:23:50.054459	169	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
170	70	maths	avance	Avancé	2025-10-09 09:23:50.054459	170	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
171	71	maths	avance	Avancé	2025-10-09 09:23:50.054459	171	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
172	72	maths	avance	Avancé	2025-10-09 09:23:50.054459	172	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
173	73	maths	avance	Avancé	2025-10-09 09:23:50.054459	173	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
174	74	maths	avance	Avancé	2025-10-09 09:23:50.054459	174	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
175	75	maths	avance	Avancé	2025-10-09 09:23:50.054459	175	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
176	76	maths	avance	Avancé	2025-10-09 09:23:50.054459	176	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
177	77	maths	avance	Avancé	2025-10-09 09:23:50.054459	177	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
178	78	maths	avance	Avancé	2025-10-09 09:23:50.054459	178	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
179	79	maths	avance	Avancé	2025-10-09 09:23:50.054459	179	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
180	80	maths	avance	Avancé	2025-10-09 09:23:50.054459	180	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
181	81	maths	avance	Avancé	2025-10-09 09:23:50.054459	181	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
182	82	maths	avance	Avancé	2025-10-09 09:23:50.054459	182	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
183	83	maths	avance	Avancé	2025-10-09 09:23:50.054459	183	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
184	84	maths	avance	Avancé	2025-10-09 09:23:50.054459	184	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
185	85	maths	avance	Avancé	2025-10-09 09:23:50.054459	185	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
186	86	maths	avance	Avancé	2025-10-09 09:23:50.054459	186	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
187	87	maths	avance	Avancé	2025-10-09 09:23:50.054459	187	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
188	88	maths	avance	Avancé	2025-10-09 09:23:50.054459	188	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
189	89	maths	avance	Avancé	2025-10-09 09:23:50.054459	189	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
190	90	maths	excellent	Excellent	2025-10-09 09:23:50.054459	190	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
191	91	maths	excellent	Excellent	2025-10-09 09:23:50.054459	191	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
192	92	maths	excellent	Excellent	2025-10-09 09:23:50.054459	192	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
193	93	maths	excellent	Excellent	2025-10-09 09:23:50.054459	193	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
194	94	maths	excellent	Excellent	2025-10-09 09:23:50.054459	194	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
195	95	maths	excellent	Excellent	2025-10-09 09:23:50.054459	195	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
196	96	maths	excellent	Excellent	2025-10-09 09:23:50.054459	196	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
197	97	maths	excellent	Excellent	2025-10-09 09:23:50.054459	197	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
198	98	maths	excellent	Excellent	2025-10-09 09:23:50.054459	198	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
199	99	maths	excellent	Excellent	2025-10-09 09:23:50.054459	199	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
200	100	maths	debutant	Débutant	2025-10-09 09:23:50.054459	200	t	2025-10-09 09:23:50.054459	2025-10-09 09:23:50.054459
201	150	maths	intermediaire	Intermédiaire	2025-10-09 09:33:09.731519	201	t	2025-10-09 09:33:09.731519	2025-10-09 09:33:09.731519
\.


--
-- Data for Name: student_responses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.student_responses (id, created_at, is_correct, level, question_number, student_id, subject, updated_at) FROM stdin;
\.


--
-- Data for Name: teacher_h5p_tests; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.teacher_h5p_tests (id, average_score, created_at, description, description_ar, duree_minutes, h5p_content, h5p_file_name, h5p_file_path, h5p_file_size, h5p_metadata, is_active, is_published, matiere, matiere_ar, niveau, nombre_questions, passing_score, published_at, teacher_id, test_id, titre, titre_ar, total_attempts, updated_at) FROM stdin;
\.


--
-- Data for Name: teachers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.teachers (id, created_at, email, is_active, is_verified, last_login, matiere, matiere_ar, niveau, nom, password, prenom, telephone, test_id, updated_at, username, first_name, grade_level, last_name, school, subject, user_id) FROM stdin;
\.


--
-- Data for Name: test_results; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.test_results (id, correct_answers, created_at, passed, score, student_id, subject, test_date, test_level, time_spent, total_questions, updated_at) FROM stdin;
1	0	2025-10-11 12:13:28.002999	f	0	834	math	2025-10-11 12:13:28.003008	CE1	\N	10	2025-10-11 12:13:28.003007
\.


--
-- Data for Name: test_sessions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.test_sessions (id, completed, created_at, current_level, final_level, session_end, session_start, starting_level, student_id, subject, tests_taken, updated_at) FROM stdin;
\.


--
-- Name: ai_group_members_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ai_group_members_id_seq', 1, false);


--
-- Name: ai_groups_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ai_groups_id_seq', 1, false);


--
-- Name: ai_recommendations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ai_recommendations_id_seq', 1, false);


--
-- Name: diagnostic_domains_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.diagnostic_domains_id_seq', 5, true);


--
-- Name: diagnostic_questions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.diagnostic_questions_id_seq', 25, true);


--
-- Name: diagnostic_tests_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.diagnostic_tests_id_seq', 1, true);


--
-- Name: group_progression_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.group_progression_id_seq', 1, false);


--
-- Name: h5p_test_results_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.h5p_test_results_id_seq', 1, false);


--
-- Name: placement_test_objectives_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.placement_test_objectives_id_seq', 40, true);


--
-- Name: placement_test_questions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.placement_test_questions_id_seq', 92, true);


--
-- Name: placement_test_results_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.placement_test_results_id_seq', 303, true);


--
-- Name: placement_test_sessions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.placement_test_sessions_id_seq', 201, true);


--
-- Name: placement_tests_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.placement_tests_id_seq', 20, true);


--
-- Name: recommended_contents_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.recommended_contents_id_seq', 1, false);


--
-- Name: student_alerts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_alerts_id_seq', 1, false);


--
-- Name: student_levels_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_levels_id_seq', 201, true);


--
-- Name: student_placement_levels_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_placement_levels_id_seq', 201, true);


--
-- Name: student_responses_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_responses_id_seq', 1, false);


--
-- Name: teacher_h5p_tests_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.teacher_h5p_tests_id_seq', 1, false);


--
-- Name: teachers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.teachers_id_seq', 1, false);


--
-- Name: test_results_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.test_results_id_seq', 1, true);


--
-- Name: test_sessions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.test_sessions_id_seq', 1, false);


--
-- Name: ai_group_members ai_group_members_group_id_student_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ai_group_members
    ADD CONSTRAINT ai_group_members_group_id_student_id_key UNIQUE (group_id, student_id);


--
-- Name: ai_group_members ai_group_members_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ai_group_members
    ADD CONSTRAINT ai_group_members_pkey PRIMARY KEY (id);


--
-- Name: ai_groups ai_groups_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ai_groups
    ADD CONSTRAINT ai_groups_pkey PRIMARY KEY (id);


--
-- Name: ai_groups ai_groups_session_id_group_number_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ai_groups
    ADD CONSTRAINT ai_groups_session_id_group_number_key UNIQUE (session_id, group_number);


--
-- Name: ai_recommendations ai_recommendations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ai_recommendations
    ADD CONSTRAINT ai_recommendations_pkey PRIMARY KEY (id);


--
-- Name: diagnostic_domains diagnostic_domains_code_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diagnostic_domains
    ADD CONSTRAINT diagnostic_domains_code_key UNIQUE (code);


--
-- Name: diagnostic_domains diagnostic_domains_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diagnostic_domains
    ADD CONSTRAINT diagnostic_domains_pkey PRIMARY KEY (id);


--
-- Name: diagnostic_questions diagnostic_questions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diagnostic_questions
    ADD CONSTRAINT diagnostic_questions_pkey PRIMARY KEY (id);


--
-- Name: diagnostic_tests diagnostic_tests_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diagnostic_tests
    ADD CONSTRAINT diagnostic_tests_pkey PRIMARY KEY (id);


--
-- Name: group_progression group_progression_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.group_progression
    ADD CONSTRAINT group_progression_pkey PRIMARY KEY (id);


--
-- Name: h5p_test_results h5p_test_results_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.h5p_test_results
    ADD CONSTRAINT h5p_test_results_pkey PRIMARY KEY (id);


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
-- Name: recommended_contents recommended_contents_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recommended_contents
    ADD CONSTRAINT recommended_contents_pkey PRIMARY KEY (id);


--
-- Name: student_alerts student_alerts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student_alerts
    ADD CONSTRAINT student_alerts_pkey PRIMARY KEY (id);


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
-- Name: teacher_h5p_tests teacher_h5p_tests_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teacher_h5p_tests
    ADD CONSTRAINT teacher_h5p_tests_pkey PRIMARY KEY (id);


--
-- Name: teachers teachers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teachers
    ADD CONSTRAINT teachers_pkey PRIMARY KEY (id);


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
-- Name: teachers uk_4l9jjfvsct1dd5aufnurxcvbs; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teachers
    ADD CONSTRAINT uk_4l9jjfvsct1dd5aufnurxcvbs UNIQUE (email);


--
-- Name: teachers uk_eoxl6ynhdahri3g5qfrdhflwv; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teachers
    ADD CONSTRAINT uk_eoxl6ynhdahri3g5qfrdhflwv UNIQUE (username);


--
-- Name: teachers uk_gshyqft5o9g1y9xu29mgd8es7; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teachers
    ADD CONSTRAINT uk_gshyqft5o9g1y9xu29mgd8es7 UNIQUE (test_id);


--
-- Name: teacher_h5p_tests uk_t295q6t2atrb6ayjr8bk41jb8; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teacher_h5p_tests
    ADD CONSTRAINT uk_t295q6t2atrb6ayjr8bk41jb8 UNIQUE (test_id);


--
-- Name: idx_ai_group_members_group; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_ai_group_members_group ON public.ai_group_members USING btree (group_id);


--
-- Name: idx_ai_group_members_student; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_ai_group_members_student ON public.ai_group_members USING btree (student_id);


--
-- Name: idx_ai_groups_session; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_ai_groups_session ON public.ai_groups USING btree (session_id);


--
-- Name: idx_diagnostic_questions_test_domain; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_diagnostic_questions_test_domain ON public.diagnostic_questions USING btree (test_id, domain_id);


--
-- Name: idx_group_progression_group; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_group_progression_group ON public.group_progression USING btree (group_id);


--
-- Name: idx_placement_test_objectives_test_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_placement_test_objectives_test_id ON public.placement_test_objectives USING btree (test_id);


--
-- Name: idx_placement_test_questions_objective_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_placement_test_questions_objective_id ON public.placement_test_questions USING btree (objective_id);


--
-- Name: idx_placement_test_questions_test_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_placement_test_questions_test_id ON public.placement_test_questions USING btree (test_id);


--
-- Name: idx_placement_test_results_session_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_placement_test_results_session_id ON public.placement_test_results USING btree (session_id);


--
-- Name: idx_placement_test_results_student_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_placement_test_results_student_id ON public.placement_test_results USING btree (student_id);


--
-- Name: idx_placement_test_results_test_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_placement_test_results_test_id ON public.placement_test_results USING btree (test_id);


--
-- Name: idx_placement_test_sessions_status; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_placement_test_sessions_status ON public.placement_test_sessions USING btree (session_status);


--
-- Name: idx_placement_test_sessions_student_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_placement_test_sessions_student_id ON public.placement_test_sessions USING btree (student_id);


--
-- Name: idx_placement_test_sessions_subject; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_placement_test_sessions_subject ON public.placement_test_sessions USING btree (subject);


--
-- Name: idx_placement_tests_active; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_placement_tests_active ON public.placement_tests USING btree (is_active);


--
-- Name: idx_placement_tests_level; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_placement_tests_level ON public.placement_tests USING btree (level);


--
-- Name: idx_placement_tests_subject; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_placement_tests_subject ON public.placement_tests USING btree (subject);


--
-- Name: idx_recommended_contents_recommendation; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_recommended_contents_recommendation ON public.recommended_contents USING btree (recommendation_id);


--
-- Name: idx_student_alerts_student; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_student_alerts_student ON public.student_alerts USING btree (student_id);


--
-- Name: idx_student_alerts_unresolved; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_student_alerts_unresolved ON public.student_alerts USING btree (student_id, is_resolved) WHERE (is_resolved = false);


--
-- Name: idx_student_placement_levels_current; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_student_placement_levels_current ON public.student_placement_levels USING btree (is_current);


--
-- Name: idx_student_placement_levels_student_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_student_placement_levels_student_id ON public.student_placement_levels USING btree (student_id);


--
-- Name: idx_student_placement_levels_subject; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_student_placement_levels_subject ON public.student_placement_levels USING btree (subject);


--
-- Name: ai_groups update_ai_groups_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER update_ai_groups_updated_at BEFORE UPDATE ON public.ai_groups FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: diagnostic_questions update_diagnostic_questions_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER update_diagnostic_questions_updated_at BEFORE UPDATE ON public.diagnostic_questions FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: diagnostic_tests update_diagnostic_tests_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER update_diagnostic_tests_updated_at BEFORE UPDATE ON public.diagnostic_tests FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: placement_test_objectives update_placement_test_objectives_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER update_placement_test_objectives_updated_at BEFORE UPDATE ON public.placement_test_objectives FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: placement_test_questions update_placement_test_questions_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER update_placement_test_questions_updated_at BEFORE UPDATE ON public.placement_test_questions FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: placement_test_results update_placement_test_results_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER update_placement_test_results_updated_at BEFORE UPDATE ON public.placement_test_results FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: placement_test_sessions update_placement_test_sessions_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER update_placement_test_sessions_updated_at BEFORE UPDATE ON public.placement_test_sessions FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: placement_tests update_placement_tests_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER update_placement_tests_updated_at BEFORE UPDATE ON public.placement_tests FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: student_placement_levels update_student_placement_levels_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER update_student_placement_levels_updated_at BEFORE UPDATE ON public.student_placement_levels FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: ai_group_members ai_group_members_group_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ai_group_members
    ADD CONSTRAINT ai_group_members_group_id_fkey FOREIGN KEY (group_id) REFERENCES public.ai_groups(id) ON DELETE CASCADE;


--
-- Name: ai_recommendations ai_recommendations_group_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ai_recommendations
    ADD CONSTRAINT ai_recommendations_group_id_fkey FOREIGN KEY (group_id) REFERENCES public.ai_groups(id) ON DELETE CASCADE;


--
-- Name: diagnostic_questions diagnostic_questions_domain_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diagnostic_questions
    ADD CONSTRAINT diagnostic_questions_domain_id_fkey FOREIGN KEY (domain_id) REFERENCES public.diagnostic_domains(id);


--
-- Name: diagnostic_questions diagnostic_questions_test_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diagnostic_questions
    ADD CONSTRAINT diagnostic_questions_test_id_fkey FOREIGN KEY (test_id) REFERENCES public.diagnostic_tests(id) ON DELETE CASCADE;


--
-- Name: group_progression group_progression_group_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.group_progression
    ADD CONSTRAINT group_progression_group_id_fkey FOREIGN KEY (group_id) REFERENCES public.ai_groups(id) ON DELETE CASCADE;


--
-- Name: placement_test_objectives placement_test_objectives_test_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.placement_test_objectives
    ADD CONSTRAINT placement_test_objectives_test_id_fkey FOREIGN KEY (test_id) REFERENCES public.placement_tests(id) ON DELETE CASCADE;


--
-- Name: placement_test_questions placement_test_questions_objective_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.placement_test_questions
    ADD CONSTRAINT placement_test_questions_objective_id_fkey FOREIGN KEY (objective_id) REFERENCES public.placement_test_objectives(id) ON DELETE CASCADE;


--
-- Name: placement_test_questions placement_test_questions_test_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.placement_test_questions
    ADD CONSTRAINT placement_test_questions_test_id_fkey FOREIGN KEY (test_id) REFERENCES public.placement_tests(id) ON DELETE CASCADE;


--
-- Name: placement_test_results placement_test_results_session_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.placement_test_results
    ADD CONSTRAINT placement_test_results_session_id_fkey FOREIGN KEY (session_id) REFERENCES public.placement_test_sessions(id) ON DELETE CASCADE;


--
-- Name: placement_test_results placement_test_results_test_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.placement_test_results
    ADD CONSTRAINT placement_test_results_test_id_fkey FOREIGN KEY (test_id) REFERENCES public.placement_tests(id) ON DELETE CASCADE;


--
-- Name: recommended_contents recommended_contents_recommendation_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recommended_contents
    ADD CONSTRAINT recommended_contents_recommendation_id_fkey FOREIGN KEY (recommendation_id) REFERENCES public.ai_recommendations(id) ON DELETE CASCADE;


--
-- Name: student_alerts student_alerts_group_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student_alerts
    ADD CONSTRAINT student_alerts_group_id_fkey FOREIGN KEY (group_id) REFERENCES public.ai_groups(id) ON DELETE CASCADE;


--
-- Name: student_placement_levels student_placement_levels_session_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student_placement_levels
    ADD CONSTRAINT student_placement_levels_session_id_fkey FOREIGN KEY (session_id) REFERENCES public.placement_test_sessions(id) ON DELETE SET NULL;


--
-- PostgreSQL database dump complete
--

