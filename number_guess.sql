--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer,
    guesses integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 3, 526);
INSERT INTO public.games VALUES (2, 3, 458);
INSERT INTO public.games VALUES (3, 4, 395);
INSERT INTO public.games VALUES (4, 4, 794);
INSERT INTO public.games VALUES (5, 3, 651);
INSERT INTO public.games VALUES (6, 3, 381);
INSERT INTO public.games VALUES (7, 3, 949);
INSERT INTO public.games VALUES (8, 1, 7);
INSERT INTO public.games VALUES (9, 7, 507);
INSERT INTO public.games VALUES (10, 7, 915);
INSERT INTO public.games VALUES (11, 8, 385);
INSERT INTO public.games VALUES (12, 8, 95);
INSERT INTO public.games VALUES (13, 7, 660);
INSERT INTO public.games VALUES (14, 7, 860);
INSERT INTO public.games VALUES (15, 7, 244);
INSERT INTO public.games VALUES (16, 9, 839);
INSERT INTO public.games VALUES (17, 9, 428);
INSERT INTO public.games VALUES (18, 10, 608);
INSERT INTO public.games VALUES (19, 10, 300);
INSERT INTO public.games VALUES (20, 9, 741);
INSERT INTO public.games VALUES (21, 9, 409);
INSERT INTO public.games VALUES (22, 9, 640);
INSERT INTO public.games VALUES (23, 11, 269);
INSERT INTO public.games VALUES (24, 11, 111);
INSERT INTO public.games VALUES (25, 12, 80);
INSERT INTO public.games VALUES (26, 12, 855);
INSERT INTO public.games VALUES (27, 11, 649);
INSERT INTO public.games VALUES (28, 11, 138);
INSERT INTO public.games VALUES (29, 11, 635);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'Prueba1');
INSERT INTO public.users VALUES (2, 'Prueba2');
INSERT INTO public.users VALUES (3, 'user_1797679357509');
INSERT INTO public.users VALUES (4, 'user_1797679357508');
INSERT INTO public.users VALUES (5, 'user_1797679623898');
INSERT INTO public.users VALUES (6, 'user_1797679623896');
INSERT INTO public.users VALUES (7, 'user_1797679800815');
INSERT INTO public.users VALUES (8, 'user_1797679800814');
INSERT INTO public.users VALUES (9, 'user_1797680011561');
INSERT INTO public.users VALUES (10, 'user_1797680011560');
INSERT INTO public.users VALUES (11, 'user_1797680173614');
INSERT INTO public.users VALUES (12, 'user_1797680173613');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 29, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 12, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

