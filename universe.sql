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
-- Name: asteroid_belt; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid_belt (
    asteroid_belt_id integer NOT NULL,
    name character varying(50) NOT NULL,
    planet_id integer,
    num_asteroids integer,
    is_dense boolean,
    description text
);


ALTER TABLE public.asteroid_belt OWNER TO freecodecamp;

--
-- Name: asteroid_belt_asteroid_belt_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_belt_asteroid_belt_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_belt_asteroid_belt_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_belt_asteroid_belt_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_belt_asteroid_belt_id_seq OWNED BY public.asteroid_belt.asteroid_belt_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    age_in_millions integer,
    num_stars integer,
    description text,
    is_spiral boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(50) NOT NULL,
    planet_id integer,
    orbital_period_days integer,
    distance_from_planet_km integer,
    description text,
    is_spherical boolean,
    mass numeric(12,4)
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(50) NOT NULL,
    star_id integer,
    orbital_period_days integer,
    diameter_km integer,
    description text,
    has_rings boolean,
    surface_area numeric(12,2)
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    galaxy_id integer,
    distance_light_years integer,
    temperature_kelvin integer,
    composition text,
    is_main_sequence boolean,
    mass numeric(10,2)
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: asteroid_belt asteroid_belt_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt ALTER COLUMN asteroid_belt_id SET DEFAULT nextval('public.asteroid_belt_asteroid_belt_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: asteroid_belt; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid_belt VALUES (1, 'Main Belt', 4, 1000000, true, 'Between Mars and Jupiter');
INSERT INTO public.asteroid_belt VALUES (2, 'Kuiper Belt', 8, 100000, true, 'Beyond Neptune');
INSERT INTO public.asteroid_belt VALUES (3, 'Scattered Disc', 8, 50000, false, 'High inclination orbits');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 13600, 250, 'Barred spiral galaxy containing Earth', true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 10000, 1000, 'Nearest major galaxy to Milky Way', true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 12000, 40, 'Third-largest galaxy in Local Group', true);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 400, 160, 'Famous for its spiral arms', true);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 600, 100, 'Has a bright nucleus and dust lane', false);
INSERT INTO public.galaxy VALUES (6, 'Cartwheel', 500, 50, 'Result of a galactic collision', false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 27, 384400, 'Earth natural satellite', true, 73.5000);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 0, 9376, 'Small irregular moon', false, 0.0100);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 1, 23460, 'Small irregular moon', false, 0.0020);
INSERT INTO public.moon VALUES (4, 'Io', 5, 2, 421800, 'Most volcanic body', true, 893.2000);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 4, 671100, 'Subsurface ocean moon', true, 480.0000);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 7, 1070400, 'Largest moon', true, 1482.0000);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 17, 1882700, 'Heavily cratered', true, 1076.0000);
INSERT INTO public.moon VALUES (8, 'Titan', 6, 16, 1221870, 'Thick atmosphere', true, 1345.0000);
INSERT INTO public.moon VALUES (9, 'Enceladus', 6, 1, 238000, 'Ice geysers moon', true, 1.0800);
INSERT INTO public.moon VALUES (10, 'Mimas', 6, 1, 185600, 'Death Star look alike', true, 0.3800);
INSERT INTO public.moon VALUES (11, 'Triton', 8, 6, 354800, 'Retrograde orbit', true, 214.0000);
INSERT INTO public.moon VALUES (12, 'Titania', 7, 9, 435900, 'Largest Uranian moon', true, 35.3000);
INSERT INTO public.moon VALUES (13, 'Oberon', 7, 13, 583500, 'Outer Uranian moon', true, 30.1000);
INSERT INTO public.moon VALUES (14, 'Umbriel', 7, 4, 266000, 'Darkest moon', false, 11.7000);
INSERT INTO public.moon VALUES (15, 'Ariel', 7, 3, 191000, 'Brightest Uranian moon', true, 13.5000);
INSERT INTO public.moon VALUES (16, 'Miranda', 7, 1, 129900, 'Frankenstein moon', false, 0.6600);
INSERT INTO public.moon VALUES (17, 'Nereid', 8, 360, 5513400, 'Highly eccentric orbit', false, 0.3100);
INSERT INTO public.moon VALUES (18, 'Proteus', 8, 1, 117600, 'Irregular shape', false, 0.4400);
INSERT INTO public.moon VALUES (19, 'Larissa', 8, 1, 73580, 'Small inner moon', false, 0.0500);
INSERT INTO public.moon VALUES (20, 'Despina', 8, 0, 52500, 'Tiny innermost moon', false, 0.0200);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 88, 4879, 'Closest planet to Sun', false, 74.80);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 225, 12104, 'Hottest planet', false, 460.20);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 365, 12742, 'Home planet', false, 510.10);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 687, 6779, 'Red planet', false, 144.80);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 4333, 139820, 'Largest planet', true, 61420.00);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 10759, 116460, 'Famous rings', true, 42700.00);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 30687, 50724, 'Sideways planet', true, 8080.00);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 60190, 49244, 'Windiest planet', true, 7620.00);
INSERT INTO public.planet VALUES (9, 'Proxima b', 4, 11, 11400, 'Exoplanet in habitable zone', false, 408.00);
INSERT INTO public.planet VALUES (10, 'Sirius b', 2, 458, 12000, 'White dwarf companion', false, 452.00);
INSERT INTO public.planet VALUES (11, 'Betelgeuse b', 3, 6300, 180000, 'Gas giant candidate', false, 101800.00);
INSERT INTO public.planet VALUES (12, 'Andromeda Prime', 6, 420, 15200, 'Hot Jupiter analog', false, 725.00);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 0, 5778, 'Hydrogen, Helium', true, 1.99);
INSERT INTO public.star VALUES (2, 'Sirius', 1, 9, 9940, 'Hydrogen, Helium', true, 2.06);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 1, 640, 3600, 'Hydrogen, Helium', false, 11.60);
INSERT INTO public.star VALUES (4, 'Proxima Centauri', 1, 4, 3042, 'Hydrogen, Helium', true, 0.12);
INSERT INTO public.star VALUES (5, 'Mirach', 2, 197, 3842, 'Hydrogen, Helium', false, 2.30);
INSERT INTO public.star VALUES (6, 'Alpheratz', 2, 97, 13800, 'Hydrogen, Helium', true, 3.60);


--
-- Name: asteroid_belt_asteroid_belt_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_belt_asteroid_belt_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: asteroid_belt asteroid_belt_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt
    ADD CONSTRAINT asteroid_belt_name_key UNIQUE (name);


--
-- Name: asteroid_belt asteroid_belt_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt
    ADD CONSTRAINT asteroid_belt_pkey PRIMARY KEY (asteroid_belt_id);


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
-- Name: asteroid_belt asteroid_belt_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt
    ADD CONSTRAINT asteroid_belt_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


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

