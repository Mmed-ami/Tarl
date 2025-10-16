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
-- Name: diagnostic_answers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.diagnostic_answers (
    id bigint NOT NULL,
    result_id bigint NOT NULL,
    question_id bigint NOT NULL,
    student_answer text,
    is_correct boolean NOT NULL,
    score_obtained numeric(5,2) NOT NULL,
    time_spent integer,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.diagnostic_answers OWNER TO postgres;

--
-- Name: diagnostic_answers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.diagnostic_answers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.diagnostic_answers_id_seq OWNER TO postgres;

--
-- Name: diagnostic_answers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.diagnostic_answers_id_seq OWNED BY public.diagnostic_answers.id;


--
-- Name: diagnostic_domain_scores; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.diagnostic_domain_scores (
    id bigint NOT NULL,
    result_id bigint NOT NULL,
    domain_id bigint NOT NULL,
    domain_code character varying(50) NOT NULL,
    total_questions integer NOT NULL,
    correct_answers integer NOT NULL,
    score_percentage numeric(5,2) NOT NULL,
    level character varying(20),
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.diagnostic_domain_scores OWNER TO postgres;

--
-- Name: diagnostic_domain_scores_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.diagnostic_domain_scores_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.diagnostic_domain_scores_id_seq OWNER TO postgres;

--
-- Name: diagnostic_domain_scores_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.diagnostic_domain_scores_id_seq OWNED BY public.diagnostic_domain_scores.id;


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
-- Name: diagnostic_results; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.diagnostic_results (
    id bigint NOT NULL,
    session_id bigint NOT NULL,
    student_id bigint NOT NULL,
    test_id bigint NOT NULL,
    test_date timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    total_score numeric(5,2) NOT NULL,
    time_spent integer,
    status character varying(20) DEFAULT 'completed'::character varying,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.diagnostic_results OWNER TO postgres;

--
-- Name: diagnostic_results_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.diagnostic_results_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.diagnostic_results_id_seq OWNER TO postgres;

--
-- Name: diagnostic_results_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.diagnostic_results_id_seq OWNED BY public.diagnostic_results.id;


--
-- Name: diagnostic_sessions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.diagnostic_sessions (
    id bigint NOT NULL,
    test_id bigint NOT NULL,
    name character varying(255) NOT NULL,
    start_date date NOT NULL,
    end_date date,
    status character varying(20) DEFAULT 'active'::character varying,
    total_students integer DEFAULT 0,
    created_by bigint,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.diagnostic_sessions OWNER TO postgres;

--
-- Name: diagnostic_sessions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.diagnostic_sessions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.diagnostic_sessions_id_seq OWNER TO postgres;

--
-- Name: diagnostic_sessions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.diagnostic_sessions_id_seq OWNED BY public.diagnostic_sessions.id;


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
-- Name: tarl_assessments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tarl_assessments (
    assessment_id integer NOT NULL,
    created_at timestamp(6) without time zone,
    description text,
    duration_minutes integer,
    h5p_link text,
    is_active boolean,
    level character varying(10) NOT NULL,
    max_questions integer,
    objectives jsonb NOT NULL,
    passing_threshold numeric(5,2),
    subject character varying(50) NOT NULL,
    title character varying(100) NOT NULL,
    updated_at timestamp(6) without time zone
);


ALTER TABLE public.tarl_assessments OWNER TO postgres;

--
-- Name: tarl_assessments_assessment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tarl_assessments_assessment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tarl_assessments_assessment_id_seq OWNER TO postgres;

--
-- Name: tarl_assessments_assessment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tarl_assessments_assessment_id_seq OWNED BY public.tarl_assessments.assessment_id;


--
-- Name: tarl_objectives; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tarl_objectives (
    objective_id integer NOT NULL,
    created_at timestamp(6) without time zone,
    description text,
    level character varying(10) NOT NULL,
    objective_number integer NOT NULL,
    objective_text text NOT NULL,
    objective_text_ar text,
    subject character varying(50) NOT NULL,
    updated_at timestamp(6) without time zone
);


ALTER TABLE public.tarl_objectives OWNER TO postgres;

--
-- Name: tarl_objectives_objective_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tarl_objectives_objective_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tarl_objectives_objective_id_seq OWNER TO postgres;

--
-- Name: tarl_objectives_objective_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tarl_objectives_objective_id_seq OWNED BY public.tarl_objectives.objective_id;


--
-- Name: tarl_questions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tarl_questions (
    question_id integer NOT NULL,
    assessment_id integer NOT NULL,
    correct_answer character varying(255) NOT NULL,
    created_at timestamp(6) without time zone,
    difficulty_level character varying(20),
    explanation text,
    objective_number integer NOT NULL,
    options jsonb,
    points numeric(5,2),
    question_number integer NOT NULL,
    question_text text NOT NULL,
    question_type character varying(50),
    updated_at timestamp(6) without time zone
);


ALTER TABLE public.tarl_questions OWNER TO postgres;

--
-- Name: tarl_questions_question_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tarl_questions_question_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tarl_questions_question_id_seq OWNER TO postgres;

--
-- Name: tarl_questions_question_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tarl_questions_question_id_seq OWNED BY public.tarl_questions.question_id;


--
-- Name: tarl_results; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tarl_results (
    result_id integer NOT NULL,
    assessment_id integer NOT NULL,
    correct_answers integer NOT NULL,
    created_at timestamp(6) without time zone,
    date_taken timestamp(6) without time zone,
    error_types jsonb,
    errors_count integer,
    level_recommendation character varying(10),
    next_test_id integer,
    objectives_results jsonb,
    parcours_recommendation character varying(50),
    passed boolean,
    score numeric(5,2) NOT NULL,
    student_id bigint NOT NULL,
    time_spent_seconds integer,
    total_questions integer NOT NULL,
    updated_at timestamp(6) without time zone
);


ALTER TABLE public.tarl_results OWNER TO postgres;

--
-- Name: tarl_results_result_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tarl_results_result_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tarl_results_result_id_seq OWNER TO postgres;

--
-- Name: tarl_results_result_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tarl_results_result_id_seq OWNED BY public.tarl_results.result_id;


--
-- Name: tarl_sessions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tarl_sessions (
    session_id integer NOT NULL,
    created_at timestamp(6) without time zone,
    current_level character varying(10),
    final_level character varying(10),
    session_end timestamp(6) without time zone,
    session_start timestamp(6) without time zone,
    session_status character varying(20),
    starting_level character varying(10) NOT NULL,
    student_id bigint NOT NULL,
    subject character varying(50) NOT NULL,
    tests_completed integer,
    total_time_spent integer,
    updated_at timestamp(6) without time zone
);


ALTER TABLE public.tarl_sessions OWNER TO postgres;

--
-- Name: tarl_sessions_session_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tarl_sessions_session_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tarl_sessions_session_id_seq OWNER TO postgres;

--
-- Name: tarl_sessions_session_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tarl_sessions_session_id_seq OWNED BY public.tarl_sessions.session_id;


--
-- Name: tarl_student_levels; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tarl_student_levels (
    level_id integer NOT NULL,
    created_at timestamp(6) without time zone,
    is_current boolean,
    level_display_name character varying(100),
    session_id integer,
    student_id bigint NOT NULL,
    subject character varying(50) NOT NULL,
    updated_at timestamp(6) without time zone,
    validated_level character varying(10) NOT NULL,
    validation_date timestamp(6) without time zone
);


ALTER TABLE public.tarl_student_levels OWNER TO postgres;

--
-- Name: tarl_student_levels_level_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tarl_student_levels_level_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tarl_student_levels_level_id_seq OWNER TO postgres;

--
-- Name: tarl_student_levels_level_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tarl_student_levels_level_id_seq OWNED BY public.tarl_student_levels.level_id;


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
-- Name: v_session_summary; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.v_session_summary AS
 SELECT ds.id AS session_id,
    ds.name AS session_name,
    ds.start_date,
    count(DISTINCT dr.student_id) AS total_students,
    round(avg(dr.total_score), 2) AS avg_score,
    count(DISTINCT ag.id) AS number_of_groups
   FROM ((public.diagnostic_sessions ds
     LEFT JOIN public.diagnostic_results dr ON ((ds.id = dr.session_id)))
     LEFT JOIN public.ai_groups ag ON ((ds.id = ag.session_id)))
  GROUP BY ds.id, ds.name, ds.start_date;


ALTER VIEW public.v_session_summary OWNER TO postgres;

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
-- Name: diagnostic_answers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diagnostic_answers ALTER COLUMN id SET DEFAULT nextval('public.diagnostic_answers_id_seq'::regclass);


--
-- Name: diagnostic_domain_scores id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diagnostic_domain_scores ALTER COLUMN id SET DEFAULT nextval('public.diagnostic_domain_scores_id_seq'::regclass);


--
-- Name: diagnostic_domains id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diagnostic_domains ALTER COLUMN id SET DEFAULT nextval('public.diagnostic_domains_id_seq'::regclass);


--
-- Name: diagnostic_questions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diagnostic_questions ALTER COLUMN id SET DEFAULT nextval('public.diagnostic_questions_id_seq'::regclass);


--
-- Name: diagnostic_results id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diagnostic_results ALTER COLUMN id SET DEFAULT nextval('public.diagnostic_results_id_seq'::regclass);


--
-- Name: diagnostic_sessions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diagnostic_sessions ALTER COLUMN id SET DEFAULT nextval('public.diagnostic_sessions_id_seq'::regclass);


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
-- Name: tarl_assessments assessment_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tarl_assessments ALTER COLUMN assessment_id SET DEFAULT nextval('public.tarl_assessments_assessment_id_seq'::regclass);


--
-- Name: tarl_objectives objective_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tarl_objectives ALTER COLUMN objective_id SET DEFAULT nextval('public.tarl_objectives_objective_id_seq'::regclass);


--
-- Name: tarl_questions question_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tarl_questions ALTER COLUMN question_id SET DEFAULT nextval('public.tarl_questions_question_id_seq'::regclass);


--
-- Name: tarl_results result_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tarl_results ALTER COLUMN result_id SET DEFAULT nextval('public.tarl_results_result_id_seq'::regclass);


--
-- Name: tarl_sessions session_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tarl_sessions ALTER COLUMN session_id SET DEFAULT nextval('public.tarl_sessions_session_id_seq'::regclass);


--
-- Name: tarl_student_levels level_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tarl_student_levels ALTER COLUMN level_id SET DEFAULT nextval('public.tarl_student_levels_level_id_seq'::regclass);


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
-- Name: diagnostic_answers diagnostic_answers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diagnostic_answers
    ADD CONSTRAINT diagnostic_answers_pkey PRIMARY KEY (id);


--
-- Name: diagnostic_domain_scores diagnostic_domain_scores_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diagnostic_domain_scores
    ADD CONSTRAINT diagnostic_domain_scores_pkey PRIMARY KEY (id);


--
-- Name: diagnostic_domain_scores diagnostic_domain_scores_result_id_domain_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diagnostic_domain_scores
    ADD CONSTRAINT diagnostic_domain_scores_result_id_domain_id_key UNIQUE (result_id, domain_id);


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
-- Name: diagnostic_results diagnostic_results_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diagnostic_results
    ADD CONSTRAINT diagnostic_results_pkey PRIMARY KEY (id);


--
-- Name: diagnostic_sessions diagnostic_sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diagnostic_sessions
    ADD CONSTRAINT diagnostic_sessions_pkey PRIMARY KEY (id);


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
-- Name: tarl_assessments tarl_assessments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tarl_assessments
    ADD CONSTRAINT tarl_assessments_pkey PRIMARY KEY (assessment_id);


--
-- Name: tarl_objectives tarl_objectives_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tarl_objectives
    ADD CONSTRAINT tarl_objectives_pkey PRIMARY KEY (objective_id);


--
-- Name: tarl_questions tarl_questions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tarl_questions
    ADD CONSTRAINT tarl_questions_pkey PRIMARY KEY (question_id);


--
-- Name: tarl_results tarl_results_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tarl_results
    ADD CONSTRAINT tarl_results_pkey PRIMARY KEY (result_id);


--
-- Name: tarl_sessions tarl_sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tarl_sessions
    ADD CONSTRAINT tarl_sessions_pkey PRIMARY KEY (session_id);


--
-- Name: tarl_student_levels tarl_student_levels_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tarl_student_levels
    ADD CONSTRAINT tarl_student_levels_pkey PRIMARY KEY (level_id);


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
-- Name: tarl_student_levels ukfvli66lu9p42ansix94x6xfky; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tarl_student_levels
    ADD CONSTRAINT ukfvli66lu9p42ansix94x6xfky UNIQUE (student_id, subject, is_current);


--
-- Name: tarl_objectives ukog9d68snoyik5qw0tnkwu1t20; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tarl_objectives
    ADD CONSTRAINT ukog9d68snoyik5qw0tnkwu1t20 UNIQUE (level, subject, objective_number);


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
-- Name: idx_diagnostic_answers_result; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_diagnostic_answers_result ON public.diagnostic_answers USING btree (result_id);


--
-- Name: idx_diagnostic_domain_scores_result; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_diagnostic_domain_scores_result ON public.diagnostic_domain_scores USING btree (result_id);


--
-- Name: idx_diagnostic_questions_test_domain; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_diagnostic_questions_test_domain ON public.diagnostic_questions USING btree (test_id, domain_id);


--
-- Name: idx_diagnostic_results_session; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_diagnostic_results_session ON public.diagnostic_results USING btree (session_id);


--
-- Name: idx_diagnostic_results_student; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_diagnostic_results_student ON public.diagnostic_results USING btree (student_id);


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
-- Name: diagnostic_results update_diagnostic_results_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER update_diagnostic_results_updated_at BEFORE UPDATE ON public.diagnostic_results FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: diagnostic_sessions update_diagnostic_sessions_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER update_diagnostic_sessions_updated_at BEFORE UPDATE ON public.diagnostic_sessions FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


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
-- Name: ai_group_members ai_group_members_result_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ai_group_members
    ADD CONSTRAINT ai_group_members_result_id_fkey FOREIGN KEY (result_id) REFERENCES public.diagnostic_results(id);


--
-- Name: ai_groups ai_groups_session_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ai_groups
    ADD CONSTRAINT ai_groups_session_id_fkey FOREIGN KEY (session_id) REFERENCES public.diagnostic_sessions(id) ON DELETE CASCADE;


--
-- Name: ai_recommendations ai_recommendations_group_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ai_recommendations
    ADD CONSTRAINT ai_recommendations_group_id_fkey FOREIGN KEY (group_id) REFERENCES public.ai_groups(id) ON DELETE CASCADE;


--
-- Name: diagnostic_answers diagnostic_answers_question_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diagnostic_answers
    ADD CONSTRAINT diagnostic_answers_question_id_fkey FOREIGN KEY (question_id) REFERENCES public.diagnostic_questions(id);


--
-- Name: diagnostic_answers diagnostic_answers_result_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diagnostic_answers
    ADD CONSTRAINT diagnostic_answers_result_id_fkey FOREIGN KEY (result_id) REFERENCES public.diagnostic_results(id) ON DELETE CASCADE;


--
-- Name: diagnostic_domain_scores diagnostic_domain_scores_domain_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diagnostic_domain_scores
    ADD CONSTRAINT diagnostic_domain_scores_domain_id_fkey FOREIGN KEY (domain_id) REFERENCES public.diagnostic_domains(id);


--
-- Name: diagnostic_domain_scores diagnostic_domain_scores_result_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diagnostic_domain_scores
    ADD CONSTRAINT diagnostic_domain_scores_result_id_fkey FOREIGN KEY (result_id) REFERENCES public.diagnostic_results(id) ON DELETE CASCADE;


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
-- Name: diagnostic_results diagnostic_results_session_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diagnostic_results
    ADD CONSTRAINT diagnostic_results_session_id_fkey FOREIGN KEY (session_id) REFERENCES public.diagnostic_sessions(id) ON DELETE CASCADE;


--
-- Name: diagnostic_results diagnostic_results_test_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diagnostic_results
    ADD CONSTRAINT diagnostic_results_test_id_fkey FOREIGN KEY (test_id) REFERENCES public.diagnostic_tests(id);


--
-- Name: diagnostic_sessions diagnostic_sessions_test_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diagnostic_sessions
    ADD CONSTRAINT diagnostic_sessions_test_id_fkey FOREIGN KEY (test_id) REFERENCES public.diagnostic_tests(id);


--
-- Name: tarl_results fka3tcg88v43de7aox3ecgw8bl8; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tarl_results
    ADD CONSTRAINT fka3tcg88v43de7aox3ecgw8bl8 FOREIGN KEY (assessment_id) REFERENCES public.tarl_assessments(assessment_id);


--
-- Name: tarl_student_levels fkcvgx3m7t56dk576ki60hbh0rh; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tarl_student_levels
    ADD CONSTRAINT fkcvgx3m7t56dk576ki60hbh0rh FOREIGN KEY (session_id) REFERENCES public.tarl_sessions(session_id);


--
-- Name: tarl_questions fkhp1pvgsm9uigjwrlqbounnues; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tarl_questions
    ADD CONSTRAINT fkhp1pvgsm9uigjwrlqbounnues FOREIGN KEY (assessment_id) REFERENCES public.tarl_assessments(assessment_id);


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

