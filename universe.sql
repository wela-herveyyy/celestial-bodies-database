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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    is_spherical boolean DEFAULT false NOT NULL,
    has_life boolean DEFAULT false NOT NULL,
    diameter_km integer,
    distance_from_earth numeric
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    has_life boolean DEFAULT false NOT NULL,
    is_spherical boolean DEFAULT true NOT NULL,
    age_in_millions_of_years integer,
    galaxy_type character varying(50)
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
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    description text,
    has_life boolean DEFAULT false NOT NULL,
    is_spherical boolean DEFAULT true NOT NULL,
    age_in_millions_of_years integer,
    diameter_km integer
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
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    description text,
    has_life boolean DEFAULT false NOT NULL,
    is_spherical boolean DEFAULT true NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth numeric,
    planet_type character varying(50)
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
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    description text,
    is_spherical boolean DEFAULT true NOT NULL,
    has_life boolean DEFAULT false NOT NULL,
    age_in_millions_of_years integer,
    temperature_kelvin integer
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
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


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
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', 'Dwarf planet in the asteroid belt', true, false, 939, 2.77);
INSERT INTO public.asteroid VALUES (2, 'Vesta', 'Bright asteroid', false, false, 525, 2.36);
INSERT INTO public.asteroid VALUES (3, 'Pallas', 'Second-largest asteroid', false, false, 512, 2.77);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy', true, true, 13600, 'spiral');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest major galaxy', false, true, 10000, 'spiral');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Third-largest Local Group galaxy', false, true, 10000, 'spiral');
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Bright nucleus and dust lane', false, true, 13250, 'spiral');
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Classic spiral galaxy', false, true, 400, 'spiral');
INSERT INTO public.galaxy VALUES (6, 'Pinwheel', 'Face-on spiral galaxy', false, true, 21000, 'spiral');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 'Earth''s only natural satellite', false, true, 4500, 3474);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 'Inner Martian moon', false, false, 4500, 22);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 'Outer Martian moon', false, false, 4500, 12);
INSERT INTO public.moon VALUES (4, 'Io', 5, 'Volcanically active moon', false, true, 4500, 3643);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 'Icy moon with subsurface ocean', false, true, 4500, 3121);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 'Largest moon in the solar system', false, true, 4500, 5268);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 'Heavily cratered Galilean moon', false, true, 4500, 4821);
INSERT INTO public.moon VALUES (8, 'Titan', 6, 'Largest moon of Saturn', false, true, 4500, 5150);
INSERT INTO public.moon VALUES (9, 'Enceladus', 6, 'Icy moon with geysers', false, true, 4500, 504);
INSERT INTO public.moon VALUES (10, 'Mimas', 6, 'Moon with a large crater', false, true, 4500, 396);
INSERT INTO public.moon VALUES (11, 'Iapetus', 6, 'Two-toned moon', false, true, 4500, 1469);
INSERT INTO public.moon VALUES (12, 'Rhea', 6, 'Second-largest Saturn moon', false, true, 4500, 1528);
INSERT INTO public.moon VALUES (13, 'Tethys', 6, 'Icy mid-sized moon', false, true, 4500, 1062);
INSERT INTO public.moon VALUES (14, 'Dione', 6, 'Bright icy moon', false, true, 4500, 1122);
INSERT INTO public.moon VALUES (15, 'Miranda', 7, 'Oddly shaped Uranian moon', false, true, 4500, 471);
INSERT INTO public.moon VALUES (16, 'Ariel', 7, 'Bright Uranian moon', false, true, 4500, 1158);
INSERT INTO public.moon VALUES (17, 'Umbriel', 7, 'Dark Uranian moon', false, true, 4500, 1169);
INSERT INTO public.moon VALUES (18, 'Titania', 7, 'Largest Uranian moon', false, true, 4500, 1578);
INSERT INTO public.moon VALUES (19, 'Oberon', 7, 'Outer major Uranian moon', false, true, 4500, 1523);
INSERT INTO public.moon VALUES (20, 'Triton', 8, 'Largest moon of Neptune', false, true, 4500, 2706);
INSERT INTO public.moon VALUES (21, 'Nereid', 8, 'Irregular Neptunian moon', false, false, 4500, 340);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'Smallest planet', false, true, 4500, 0.39, 'terrestrial');
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Hottest planet', false, true, 4500, 0.72, 'terrestrial');
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Our home planet', true, true, 4500, 0, 'terrestrial');
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'The red planet', false, true, 4500, 1.52, 'terrestrial');
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 'Largest planet', false, true, 4500, 5.20, 'gas giant');
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'Ringed planet', false, true, 4500, 9.58, 'gas giant');
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 'Ice giant tilted on its side', false, true, 4500, 19.22, 'ice giant');
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 'Farthest ice giant', false, true, 4500, 30.05, 'ice giant');
INSERT INTO public.planet VALUES (9, 'Proxima b', 2, 'Exoplanet around Proxima', false, true, 4850, 4.24, 'terrestrial');
INSERT INTO public.planet VALUES (10, 'Proxima c', 2, 'Candidate outer companion', false, true, 4850, 4.24, 'super-Earth');
INSERT INTO public.planet VALUES (11, 'Sirius b I', 3, 'Hypothetical planet near Sirius', false, true, 242, 8.6, 'rocky');
INSERT INTO public.planet VALUES (12, 'Vega I', 6, 'Inner planet of Vega system', false, true, 455, 25.0, 'terrestrial');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'The star of our solar system', true, false, 4600, 5778);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 'Closest star to the Sun', true, false, 4850, 3042);
INSERT INTO public.star VALUES (3, 'Sirius', 1, 'Brightest star in the night sky', true, false, 242, 9940);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 1, 'Red supergiant in Orion', true, false, 10, 3500);
INSERT INTO public.star VALUES (5, 'Rigel', 1, 'Blue supergiant in Orion', true, false, 8, 11000);
INSERT INTO public.star VALUES (6, 'Vega', 1, 'Bright star in Lyra', true, false, 455, 9602);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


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
