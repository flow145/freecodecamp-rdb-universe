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
    type character varying(100) NOT NULL,
    number_of_stars integer NOT NULL,
    mass numeric,
    is_visible boolean NOT NULL,
    description text
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    radius_km integer NOT NULL,
    orbital_period_days numeric,
    is_tidally_locked boolean NOT NULL,
    discovered boolean NOT NULL,
    discovery_year integer,
    notes text
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: nebula; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.nebula (
    nebula_id integer NOT NULL,
    name character varying(100) NOT NULL,
    type character varying(100) NOT NULL,
    distance_ly numeric,
    visible boolean NOT NULL,
    notes text
);


ALTER TABLE public.nebula OWNER TO freecodecamp;

--
-- Name: nebula_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.nebula_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.nebula_id_seq OWNER TO freecodecamp;

--
-- Name: nebula_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.nebula_id_seq OWNED BY public.nebula.nebula_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    mass numeric,
    radius_km integer NOT NULL,
    orbital_period_days numeric,
    number_of_moons integer NOT NULL,
    is_habitable boolean NOT NULL,
    has_rings boolean NOT NULL,
    description text
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    spectral_type character varying(100) NOT NULL,
    distance_ly numeric,
    age_myr integer NOT NULL,
    num_detected_planets integer,
    is_main_sequence boolean NOT NULL,
    has_planets boolean NOT NULL,
    notes text
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_id_seq OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_id_seq'::regclass);


--
-- Name: nebula nebula_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nebula ALTER COLUMN nebula_id SET DEFAULT nextval('public.nebula_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'barred spiral', 250000000, 1500000000, true, 'Home galaxy');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'spiral', 1000000000, 1250000000, true, 'Large neighbor');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'spiral', 40000000, 50000000, true, 'Smaller spiral');
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'lenticular', 80000000, 60000000, false, 'Bright dust lane');
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'spiral', 160000000, 90000000, true, 'Interacting pair');
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 'irregular', 30000000, 15000000, true, 'Satellite galaxy');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 3, 1737, 27.3, true, true, -3000, 'Earth''s moon');
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 11, 0.3189, true, true, 1877, 'Mars inner moon');
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 6, 1.263, true, true, 1877, 'Mars outer moon');
INSERT INTO public.moon VALUES (4, 'Io', 5, 1821, 1.769, false, true, 1610, 'Volcanic moon');
INSERT INTO public.moon VALUES (5, 'Europa', 5, 1561, 3.551, true, true, 1610, 'Subsurface ocean');
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 2634, 7.154, false, true, 1610, 'Largest moon in solar system');
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 2410, 16.689, false, true, 1610, 'Heavily cratered surface');
INSERT INTO public.moon VALUES (8, 'Amalthea', 5, 83, 0.498, true, true, 1892, 'Small irregular moon');
INSERT INTO public.moon VALUES (9, 'Himalia', 5, 85, 250, false, true, 1904, 'Irregular prograde satellite');
INSERT INTO public.moon VALUES (10, 'Titan', 6, 2575, 15.945, true, true, 1655, 'Largest moon of Saturn');
INSERT INTO public.moon VALUES (11, 'Rhea', 6, 764, 4.518, true, true, 1672, 'Icy moon');
INSERT INTO public.moon VALUES (12, 'Iapetus', 6, 734, 79.3, true, true, 1671, 'Two-tone surface');
INSERT INTO public.moon VALUES (13, 'Dione', 6, 561, 2.736, true, true, 1684, 'Tectonic features');
INSERT INTO public.moon VALUES (14, 'Enceladus', 6, 252, 1.369, true, true, 1789, 'Cryovolcanism observed');
INSERT INTO public.moon VALUES (15, 'Mimas', 6, 198, 0.942, true, true, 1789, 'Large impact crater');
INSERT INTO public.moon VALUES (16, 'Elara', 5, 40, 262, false, true, 1905, 'Small irregular moon');
INSERT INTO public.moon VALUES (17, 'Pasiphae', 5, 15, 735, false, true, 1908, 'Retrograde group member');
INSERT INTO public.moon VALUES (18, 'Sinope', 5, 19, 758, false, true, 1914, 'Retrograde irregular moon');
INSERT INTO public.moon VALUES (19, 'Carme', 5, 23, 702, false, true, 1938, 'Irregular satellite');
INSERT INTO public.moon VALUES (20, 'Ananke', 5, 14, 631, false, true, 1951, 'Irregular moon');


--
-- Data for Name: nebula; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.nebula VALUES (1, 'Orion Nebula', 'emission', 1344, true, 'Star-forming region');
INSERT INTO public.nebula VALUES (2, 'Crab Nebula', 'supernova remnant', 6500, true, 'Remnant of 1054 AD supernova');
INSERT INTO public.nebula VALUES (3, 'Pillars Nebula', 'emission', 7000, false, 'Dense gas pillars within Eagle Nebula');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 0.055, 2440, 88, 0, false, false, 'Innermost planet');
INSERT INTO public.planet VALUES (2, 'Venus', 1, 0.815, 6052, 225, 0, false, false, 'Thick atmosphere');
INSERT INTO public.planet VALUES (3, 'Earth', 1, 1.0, 6371, 365.25, 1, true, false, 'Terra');
INSERT INTO public.planet VALUES (4, 'Mars', 1, 0.107, 3390, 687, 2, false, false, 'Red planet');
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 317.8, 69911, 4333, 79, false, true, 'Gas giant');
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 95.2, 58232, 10759, 83, false, true, 'Ringed giant');
INSERT INTO public.planet VALUES (7, 'Proxima b', 2, 1.27, 7000, 11.2, 0, false, false, 'Exoplanet of Proxima Centauri');
INSERT INTO public.planet VALUES (8, 'Kepler-186f', 3, 1.4, 7000, 129, 0, true, false, 'Earth-size exoplanet');
INSERT INTO public.planet VALUES (9, 'Kepler-22b', 4, 36.0, 15000, 289, 0, false, false, 'Super-Earth / mini-Neptune');
INSERT INTO public.planet VALUES (10, 'TRAPPIST-1e', 5, 0.62, 5800, 6.1, 0, true, false, 'In habitable zone');
INSERT INTO public.planet VALUES (11, 'Gliese667Cc', 6, 3.8, 10000, 28, 0, true, false, 'Candidate habitable planet');
INSERT INTO public.planet VALUES (12, 'HD209458b', 7, 220.0, 143000, 3.5, 0, false, false, 'Hot Jupiter');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sol', 1, 'G2V', 0.0000158, 4600, 8, true, true, 'Sun (Sol)');
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 'M5.5V', 4.2465, 4800, 1, true, true, 'Nearest star to the Sun');
INSERT INTO public.star VALUES (3, 'Kepler-186', 1, 'M1V', 582, 4500, 1, true, true, 'Host of Kepler-186f');
INSERT INTO public.star VALUES (4, 'Kepler-22', 1, 'G5V', 600, 5000, 1, true, true, 'Host of Kepler-22b');
INSERT INTO public.star VALUES (5, 'TRAPPIST-1', 1, 'M8V', 39.5, 7500, 7, true, true, 'Compact multi-planet system');
INSERT INTO public.star VALUES (6, 'Gliese 667 C', 1, 'K3V', 23.62, 5000, 2, true, true, 'Part of a triple star system');
INSERT INTO public.star VALUES (7, 'HD 209458', 1, 'G0V', 150, 4000, 1, true, true, 'Hot Jupiter host star');
INSERT INTO public.star VALUES (8, 'Andromeda-A1', 2, 'K1V', 2530000, 6000, 0, true, false, 'Example star in Andromeda galaxy');


--
-- Name: galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_seq', 6, true);


--
-- Name: moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_id_seq', 20, true);


--
-- Name: nebula_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.nebula_id_seq', 3, true);


--
-- Name: planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_id_seq', 12, true);


--
-- Name: star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_seq', 8, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: nebula nebula_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nebula
    ADD CONSTRAINT nebula_name_key UNIQUE (name);


--
-- Name: nebula nebula_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nebula
    ADD CONSTRAINT nebula_pkey PRIMARY KEY (nebula_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

