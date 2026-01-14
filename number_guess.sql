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

INSERT INTO public.games VALUES (1, 1, 40);
INSERT INTO public.games VALUES (2, 1, 40);
INSERT INTO public.games VALUES (3, 1, 622);
INSERT INTO public.games VALUES (4, 1, 622);
INSERT INTO public.games VALUES (5, 2, 148);
INSERT INTO public.games VALUES (6, 2, 148);
INSERT INTO public.games VALUES (7, 2, 265);
INSERT INTO public.games VALUES (8, 2, 265);
INSERT INTO public.games VALUES (9, 1, 145);
INSERT INTO public.games VALUES (10, 1, 145);
INSERT INTO public.games VALUES (11, 1, 70);
INSERT INTO public.games VALUES (12, 1, 70);
INSERT INTO public.games VALUES (13, 1, 193);
INSERT INTO public.games VALUES (14, 1, 193);
INSERT INTO public.games VALUES (15, 3, 14);
INSERT INTO public.games VALUES (16, 3, 14);
INSERT INTO public.games VALUES (17, 4, 69);
INSERT INTO public.games VALUES (18, 4, 69);
INSERT INTO public.games VALUES (19, 4, 684);
INSERT INTO public.games VALUES (20, 4, 684);
INSERT INTO public.games VALUES (21, 5, 543);
INSERT INTO public.games VALUES (22, 5, 543);
INSERT INTO public.games VALUES (23, 5, 264);
INSERT INTO public.games VALUES (24, 5, 264);
INSERT INTO public.games VALUES (25, 4, 474);
INSERT INTO public.games VALUES (26, 4, 474);
INSERT INTO public.games VALUES (27, 4, 674);
INSERT INTO public.games VALUES (28, 4, 674);
INSERT INTO public.games VALUES (29, 4, 163);
INSERT INTO public.games VALUES (30, 4, 163);
INSERT INTO public.games VALUES (31, 3, 8);
INSERT INTO public.games VALUES (32, 6, 668);
INSERT INTO public.games VALUES (33, 6, 711);
INSERT INTO public.games VALUES (34, 7, 816);
INSERT INTO public.games VALUES (35, 7, 562);
INSERT INTO public.games VALUES (36, 6, 952);
INSERT INTO public.games VALUES (37, 6, 15);
INSERT INTO public.games VALUES (38, 6, 965);
INSERT INTO public.games VALUES (39, 8, 270);
INSERT INTO public.games VALUES (40, 8, 381);
INSERT INTO public.games VALUES (41, 9, 618);
INSERT INTO public.games VALUES (42, 9, 519);
INSERT INTO public.games VALUES (43, 8, 289);
INSERT INTO public.games VALUES (44, 8, 160);
INSERT INTO public.games VALUES (45, 8, 210);
INSERT INTO public.games VALUES (46, 3, 10);
INSERT INTO public.games VALUES (47, 10, 937);
INSERT INTO public.games VALUES (48, 10, 604);
INSERT INTO public.games VALUES (49, 11, 350);
INSERT INTO public.games VALUES (50, 11, 269);
INSERT INTO public.games VALUES (51, 10, 225);
INSERT INTO public.games VALUES (52, 10, 357);
INSERT INTO public.games VALUES (53, 10, 921);
INSERT INTO public.games VALUES (54, 12, 10);
INSERT INTO public.games VALUES (55, 13, 343);
INSERT INTO public.games VALUES (56, 13, 799);
INSERT INTO public.games VALUES (57, 14, 171);
INSERT INTO public.games VALUES (58, 14, 928);
INSERT INTO public.games VALUES (59, 13, 117);
INSERT INTO public.games VALUES (60, 13, 708);
INSERT INTO public.games VALUES (61, 13, 42);
INSERT INTO public.games VALUES (62, 15, 255);
INSERT INTO public.games VALUES (63, 15, 117);
INSERT INTO public.games VALUES (64, 16, 590);
INSERT INTO public.games VALUES (65, 16, 322);
INSERT INTO public.games VALUES (66, 15, 567);
INSERT INTO public.games VALUES (67, 15, 213);
INSERT INTO public.games VALUES (68, 15, 383);
INSERT INTO public.games VALUES (69, 17, 11);
INSERT INTO public.games VALUES (70, 17, 11);
INSERT INTO public.games VALUES (71, 18, 196);
INSERT INTO public.games VALUES (72, 18, 96);
INSERT INTO public.games VALUES (73, 19, 670);
INSERT INTO public.games VALUES (74, 19, 702);
INSERT INTO public.games VALUES (75, 18, 51);
INSERT INTO public.games VALUES (76, 18, 209);
INSERT INTO public.games VALUES (77, 18, 765);
INSERT INTO public.games VALUES (78, 20, 704);
INSERT INTO public.games VALUES (79, 20, 901);
INSERT INTO public.games VALUES (80, 21, 841);
INSERT INTO public.games VALUES (81, 21, 578);
INSERT INTO public.games VALUES (82, 20, 270);
INSERT INTO public.games VALUES (83, 20, 344);
INSERT INTO public.games VALUES (84, 20, 393);
INSERT INTO public.games VALUES (85, 17, 9);
INSERT INTO public.games VALUES (86, 22, 732);
INSERT INTO public.games VALUES (87, 22, 202);
INSERT INTO public.games VALUES (88, 23, 454);
INSERT INTO public.games VALUES (89, 23, 552);
INSERT INTO public.games VALUES (90, 22, 560);
INSERT INTO public.games VALUES (91, 22, 784);
INSERT INTO public.games VALUES (92, 22, 186);
INSERT INTO public.games VALUES (93, 24, 483);
INSERT INTO public.games VALUES (94, 24, 580);
INSERT INTO public.games VALUES (95, 25, 91);
INSERT INTO public.games VALUES (96, 25, 502);
INSERT INTO public.games VALUES (97, 24, 927);
INSERT INTO public.games VALUES (98, 24, 940);
INSERT INTO public.games VALUES (99, 24, 537);
INSERT INTO public.games VALUES (100, 26, 123);
INSERT INTO public.games VALUES (101, 26, 37);
INSERT INTO public.games VALUES (102, 27, 8);
INSERT INTO public.games VALUES (103, 27, 159);
INSERT INTO public.games VALUES (104, 26, 351);
INSERT INTO public.games VALUES (105, 26, 243);
INSERT INTO public.games VALUES (106, 26, 480);
INSERT INTO public.games VALUES (107, 28, 469);
INSERT INTO public.games VALUES (108, 28, 62);
INSERT INTO public.games VALUES (109, 29, 989);
INSERT INTO public.games VALUES (110, 29, 501);
INSERT INTO public.games VALUES (111, 28, 574);
INSERT INTO public.games VALUES (112, 28, 362);
INSERT INTO public.games VALUES (113, 28, 979);
INSERT INTO public.games VALUES (114, 30, 11);
INSERT INTO public.games VALUES (115, 30, 18);
INSERT INTO public.games VALUES (116, 31, 444);
INSERT INTO public.games VALUES (117, 31, 50);
INSERT INTO public.games VALUES (118, 32, 149);
INSERT INTO public.games VALUES (119, 32, 95);
INSERT INTO public.games VALUES (120, 31, 111);
INSERT INTO public.games VALUES (121, 31, 836);
INSERT INTO public.games VALUES (122, 31, 46);
INSERT INTO public.games VALUES (123, 33, 14);
INSERT INTO public.games VALUES (124, 33, 12);
INSERT INTO public.games VALUES (125, 34, 542);
INSERT INTO public.games VALUES (126, 34, 101);
INSERT INTO public.games VALUES (127, 35, 509);
INSERT INTO public.games VALUES (128, 35, 376);
INSERT INTO public.games VALUES (129, 34, 866);
INSERT INTO public.games VALUES (130, 34, 866);
INSERT INTO public.games VALUES (131, 34, 947);
INSERT INTO public.games VALUES (132, 36, 939);
INSERT INTO public.games VALUES (133, 36, 527);
INSERT INTO public.games VALUES (134, 37, 569);
INSERT INTO public.games VALUES (135, 37, 685);
INSERT INTO public.games VALUES (136, 36, 798);
INSERT INTO public.games VALUES (137, 36, 860);
INSERT INTO public.games VALUES (138, 36, 617);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'user_1768392802238');
INSERT INTO public.users VALUES (2, 'user_1768392802237');
INSERT INTO public.users VALUES (3, 'Anies');
INSERT INTO public.users VALUES (4, 'user_1768392890045');
INSERT INTO public.users VALUES (5, 'user_1768392890044');
INSERT INTO public.users VALUES (6, 'user_1768393046846');
INSERT INTO public.users VALUES (7, 'user_1768393046845');
INSERT INTO public.users VALUES (8, 'user_1768393303614');
INSERT INTO public.users VALUES (9, 'user_1768393303613');
INSERT INTO public.users VALUES (10, 'user_1768393382348');
INSERT INTO public.users VALUES (11, 'user_1768393382347');
INSERT INTO public.users VALUES (12, 'R');
INSERT INTO public.users VALUES (13, 'user_1768393517146');
INSERT INTO public.users VALUES (14, 'user_1768393517145');
INSERT INTO public.users VALUES (15, 'user_1768393526430');
INSERT INTO public.users VALUES (16, 'user_1768393526429');
INSERT INTO public.users VALUES (17, 'T');
INSERT INTO public.users VALUES (18, 'user_1768393859982');
INSERT INTO public.users VALUES (19, 'user_1768393859981');
INSERT INTO public.users VALUES (20, 'user_1768393984419');
INSERT INTO public.users VALUES (21, 'user_1768393984418');
INSERT INTO public.users VALUES (22, 'user_1768394019436');
INSERT INTO public.users VALUES (23, 'user_1768394019435');
INSERT INTO public.users VALUES (24, 'user_1768394027544');
INSERT INTO public.users VALUES (25, 'user_1768394027543');
INSERT INTO public.users VALUES (26, 'user_1768394034371');
INSERT INTO public.users VALUES (27, 'user_1768394034370');
INSERT INTO public.users VALUES (28, 'user_1768394038235');
INSERT INTO public.users VALUES (29, 'user_1768394038234');
INSERT INTO public.users VALUES (30, 'F');
INSERT INTO public.users VALUES (31, 'user_1768394278357');
INSERT INTO public.users VALUES (32, 'user_1768394278356');
INSERT INTO public.users VALUES (33, 'Anies Rasyid Baswedan');
INSERT INTO public.users VALUES (34, 'user_1768394480716');
INSERT INTO public.users VALUES (35, 'user_1768394480715');
INSERT INTO public.users VALUES (36, 'user_1768394653189');
INSERT INTO public.users VALUES (37, 'user_1768394653188');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 138, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 37, true);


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
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

