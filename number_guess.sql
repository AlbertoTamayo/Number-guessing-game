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
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    username character varying(22),
    games_played integer,
    best_game integer
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES ('Albert', 2, 9);
INSERT INTO public.users VALUES ('user_1775515974680', 2, 224);
INSERT INTO public.users VALUES ('user_1775515641055', 2, 326);
INSERT INTO public.users VALUES ('user_1775515641056', 5, 431);
INSERT INTO public.users VALUES ('user_1775515974681', 5, 222);
INSERT INTO public.users VALUES ('user_1775516119922', 2, 314);
INSERT INTO public.users VALUES ('user_1775515705466', 2, 403);
INSERT INTO public.users VALUES ('user_1775516119923', 5, 119);
INSERT INTO public.users VALUES ('user_1775515990318', 2, 402);
INSERT INTO public.users VALUES ('user_1775515705467', 5, 205);
INSERT INTO public.users VALUES ('user_1775515990319', 5, 78);
INSERT INTO public.users VALUES ('user_1775515754480', 2, 68);
INSERT INTO public.users VALUES ('user_1775515754481', 5, 213);
INSERT INTO public.users VALUES ('user_1775515995411', 2, 244);
INSERT INTO public.users VALUES ('user_1775515778029', 2, 8);
INSERT INTO public.users VALUES ('user_1775515995412', 5, 549);
INSERT INTO public.users VALUES ('user_1775515778030', 5, 560);
INSERT INTO public.users VALUES ('user_1775515807120', 2, 689);
INSERT INTO public.users VALUES ('user_1775516084990', 2, 86);
INSERT INTO public.users VALUES ('user_1775515807121', 5, 124);
INSERT INTO public.users VALUES ('user_1775516084991', 5, 346);
INSERT INTO public.users VALUES ('user_1775516089972', 2, 337);
INSERT INTO public.users VALUES ('user_1775516089973', 5, 257);


--
-- PostgreSQL database dump complete
--

