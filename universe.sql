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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth integer,
    description text
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(100),
    planet_id integer NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(100),
    hasalife boolean DEFAULT false,
    description text,
    star_id integer NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: rock; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.rock (
    rock_id integer NOT NULL,
    name character varying(100) NOT NULL,
    postionx integer NOT NULL,
    postiony integer NOT NULL,
    columnsize numeric,
    hasorbit boolean
);


ALTER TABLE public.rock OWNER TO freecodecamp;

--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(100),
    galaxy_id integer NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'galaxy_1', NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (2, 'galaxy_2', NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (3, 'galaxy_3', NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (4, 'galaxy_4', NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (5, 'galaxy_5', NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (6, 'galaxy_6', NULL, NULL, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'moon_1', 1, NULL, NULL);
INSERT INTO public.moon VALUES (2, 'moon_2', 2, NULL, NULL);
INSERT INTO public.moon VALUES (3, 'moon_3', 3, NULL, NULL);
INSERT INTO public.moon VALUES (4, 'moon_4', 4, NULL, NULL);
INSERT INTO public.moon VALUES (5, 'moon_5', 5, NULL, NULL);
INSERT INTO public.moon VALUES (6, 'moon_6', 6, NULL, NULL);
INSERT INTO public.moon VALUES (7, 'moon_7', 7, NULL, NULL);
INSERT INTO public.moon VALUES (8, 'moon_8', 8, NULL, NULL);
INSERT INTO public.moon VALUES (9, 'moon_9', 9, NULL, NULL);
INSERT INTO public.moon VALUES (10, 'moon_10', 10, NULL, NULL);
INSERT INTO public.moon VALUES (11, 'moon_11', 11, NULL, NULL);
INSERT INTO public.moon VALUES (12, 'moon_12', 12, NULL, NULL);
INSERT INTO public.moon VALUES (13, 'moon_13', 1, NULL, NULL);
INSERT INTO public.moon VALUES (14, 'moon_14', 2, NULL, NULL);
INSERT INTO public.moon VALUES (15, 'moon_15', 3, NULL, NULL);
INSERT INTO public.moon VALUES (16, 'moon_16', 4, NULL, NULL);
INSERT INTO public.moon VALUES (17, 'moon_17', 5, NULL, NULL);
INSERT INTO public.moon VALUES (18, 'moon_18', 6, NULL, NULL);
INSERT INTO public.moon VALUES (19, 'moon_19', 7, NULL, NULL);
INSERT INTO public.moon VALUES (20, 'moon_20', 8, NULL, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'planet_1', false, NULL, 1);
INSERT INTO public.planet VALUES (2, 'planet_2', false, NULL, 2);
INSERT INTO public.planet VALUES (3, 'planet_3', false, NULL, 3);
INSERT INTO public.planet VALUES (4, 'planet_4', false, NULL, 4);
INSERT INTO public.planet VALUES (5, 'planet_5', false, NULL, 5);
INSERT INTO public.planet VALUES (6, 'planet', false, NULL, 6);
INSERT INTO public.planet VALUES (7, 'planet_6', false, NULL, 1);
INSERT INTO public.planet VALUES (8, 'planet_7', false, NULL, 2);
INSERT INTO public.planet VALUES (9, 'planet_8', false, NULL, 3);
INSERT INTO public.planet VALUES (10, 'planet_9', false, NULL, 4);
INSERT INTO public.planet VALUES (11, 'planet_10', false, NULL, 5);
INSERT INTO public.planet VALUES (12, 'planet_11', false, NULL, 6);


--
-- Data for Name: rock; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.rock VALUES (1, 'rock_1', 1, 1, NULL, NULL);
INSERT INTO public.rock VALUES (2, 'rock_2', 1, 1, NULL, NULL);
INSERT INTO public.rock VALUES (3, 'rock_3', 1, 1, NULL, NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'star_1', 1, NULL, NULL);
INSERT INTO public.star VALUES (2, 'star_2', 2, NULL, NULL);
INSERT INTO public.star VALUES (3, 'star_3', 3, NULL, NULL);
INSERT INTO public.star VALUES (4, 'star_4', 4, NULL, NULL);
INSERT INTO public.star VALUES (5, 'star_5', 5, NULL, NULL);
INSERT INTO public.star VALUES (6, 'star_6', 6, NULL, NULL);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: rock rock_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.rock
    ADD CONSTRAINT rock_name_key UNIQUE (name);


--
-- Name: rock rock_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.rock
    ADD CONSTRAINT rock_pkey PRIMARY KEY (rock_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: galaxy uq_galaxy_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT uq_galaxy_name UNIQUE (name);


--
-- Name: moon uq_moon_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT uq_moon_name UNIQUE (name);


--
-- Name: planet uq_planet_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT uq_planet_name UNIQUE (name);


--
-- Name: star uq_star_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT uq_star_name UNIQUE (name);


--
-- Name: moon fk_moon_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_moon_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet fk_planet_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_planet_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star fk_star_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_star_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

