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
    name character varying(50) NOT NULL,
    distance_from_earth numeric,
    galaxy_id integer,
    description text,
    star_id integer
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
    name character varying(50) NOT NULL,
    description text,
    age_in_millions_of_years integer,
    distance_from_earth numeric,
    has_life boolean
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
    distance_from_earth numeric,
    age_in_millions_of_years integer,
    has_life boolean,
    description text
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
    has_life boolean,
    is_spherical boolean,
    age_in_millions_of_years integer,
    distance_from_earth numeric,
    star_id integer,
    galaxy_id integer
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
    description text,
    age_in_millions_of_years integer,
    distance_from_earth numeric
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

INSERT INTO public.asteroid VALUES (1, 'Ceres', 0.000000045, 1, 'The largest object in the asteroid belt between Mars and Jupiter.', 1);
INSERT INTO public.asteroid VALUES (2, 'Vesta', 0.000000038, 1, 'One of the largest asteroids in the solar system, with a mean diameter of 525 km.', 1);
INSERT INTO public.asteroid VALUES (3, 'Pallas', 0.000000042, 1, 'The second asteroid to be discovered, after Ceres.', 1);
INSERT INTO public.asteroid VALUES (4, 'Hygeia', 0.000000051, 1, 'The fourth largest asteroid in the Solar System by volume and mass.', 1);
INSERT INTO public.asteroid VALUES (5, 'Andromeda-Alpha-9', 97.0, 2, 'A distant, rocky debris fragment orbiting Alpheratz.', 3);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home barred spiral galaxy.', 13600, 0, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Large spiral galaxy on a collision course with us.', 10000, 2.5, false);
INSERT INTO public.galaxy VALUES (3, 'Sombrero', 'Characterized by an unusual large central bulge.', 13250, 29.3, false);
INSERT INTO public.galaxy VALUES (4, 'Triangulum', 'The third-largest member of the Local Group.', 12000, 3.0, false);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'A classic spiral galaxy interacting with a smaller one.', 400, 23.5, false);
INSERT INTO public.galaxy VALUES (6, 'Black Eye', 'Features a spectacular dark band of absorbing dust.', 13200, 17.0, false);
INSERT INTO public.galaxy VALUES (7, 'Cartwheel', 'A ring galaxy resulting from a massive collision.', 13000, 500, false);
INSERT INTO public.galaxy VALUES (8, 'Cigar Galaxy', 'A starburst galaxy with high rates of star formation.', 13100, 12.0, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 0.00000004, 4510, false, 'Earths only natural satellite.');
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 0.000007, 4500, false, 'Small, irregularly shaped moon of Mars.');
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 0.000007, 4500, false, 'The smaller and outermost of the two Martian moons.');
INSERT INTO public.moon VALUES (4, 'Io', 5, 0.000062, 4503, false, 'The most geologically active object in the solar system.');
INSERT INTO public.moon VALUES (5, 'Europa', 5, 0.000062, 4503, true, 'Has a water-ice crust and potentially a subsurface ocean.');
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 0.000062, 4503, false, 'The largest and most massive moon in the Solar System.');
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 0.000062, 4503, false, 'The most heavily cratered object in the Solar System.');
INSERT INTO public.moon VALUES (8, 'Mimas', 6, 0.000135, 4500, false, 'Often compared to the Death Star due to its large crater.');
INSERT INTO public.moon VALUES (9, 'Enceladus', 6, 0.000135, 4500, true, 'Icy moon of Saturn known for its water-rich geysers.');
INSERT INTO public.moon VALUES (10, 'Tethys', 6, 0.000135, 4500, false, 'Composed almost entirely of water ice.');
INSERT INTO public.moon VALUES (11, 'Titan', 6, 0.000135, 4500, false, 'The only moon known to have a dense atmosphere.');
INSERT INTO public.moon VALUES (12, 'Iapetus', 6, 0.000135, 4500, false, 'Distinctive two-toned coloration.');
INSERT INTO public.moon VALUES (13, 'Ariel', 7, 0.000272, 4500, false, 'The brightest of the Uranian moons.');
INSERT INTO public.moon VALUES (14, 'Umbriel', 7, 0.000272, 4500, false, 'The darkest of the large Uranian moons.');
INSERT INTO public.moon VALUES (15, 'Titania', 7, 0.000272, 4500, false, 'The largest moon of Uranus.');
INSERT INTO public.moon VALUES (16, 'Oberon', 7, 0.000272, 4500, false, 'The outermost major moon of Uranus.');
INSERT INTO public.moon VALUES (17, 'Triton', 8, 0.000431, 4500, false, 'Only large moon with a retrograde orbit.');
INSERT INTO public.moon VALUES (18, 'Nereid', 8, 0.000431, 4500, false, 'Has one of the most eccentric orbits in the solar system.');
INSERT INTO public.moon VALUES (19, 'Proxima-b Moon', 9, 4.24, 4850, false, 'Fictional rocky moon orbiting Proxima b.');
INSERT INTO public.moon VALUES (20, 'Sombrero-Alpha Moon', 15, 1300, 120, false, 'Young moon in a distant galaxy.');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', false, true, 4503, 0.000015, 1, 1);
INSERT INTO public.planet VALUES (2, 'Venus', false, true, 4503, 0.000004, 1, 1);
INSERT INTO public.planet VALUES (3, 'Earth', true, true, 4543, 0, 1, 1);
INSERT INTO public.planet VALUES (4, 'Mars', false, true, 4603, 0.000007, 1, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', false, true, 4603, 0.000062, 1, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', false, true, 4503, 0.000135, 1, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', false, true, 4503, 0.000272, 1, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', false, true, 4503, 0.000431, 1, 1);
INSERT INTO public.planet VALUES (9, 'Proxima b', true, true, 4850, 4.24, 2, 1);
INSERT INTO public.planet VALUES (10, 'Proxima c', false, true, 4850, 4.24, 2, 1);
INSERT INTO public.planet VALUES (11, 'Alp-Alpha', false, true, 200, 97, 3, 2);
INSERT INTO public.planet VALUES (12, 'Alp-Beta', false, true, 200, 97, 3, 2);
INSERT INTO public.planet VALUES (13, 'Mirach-1', false, true, 1300, 197, 4, 2);
INSERT INTO public.planet VALUES (14, 'Mirach-2', false, true, 1300, 197, 4, 2);
INSERT INTO public.planet VALUES (15, 'Sombrero Prime', false, true, 120, 1300, 5, 3);
INSERT INTO public.planet VALUES (16, 'Sombrero Secundus', false, true, 120, 1300, 5, 3);
INSERT INTO public.planet VALUES (17, 'Triangulum-A', false, true, 500, 2730000, 6, 4);
INSERT INTO public.planet VALUES (18, 'Triangulum-B', false, true, 500, 2730000, 6, 4);
INSERT INTO public.planet VALUES (19, 'Whirl-P1', false, true, 300, 23500000, 7, 5);
INSERT INTO public.planet VALUES (20, 'Dark Eye Planet', false, true, 800, 17000000, 8, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'Our G-type main-sequence star.', 4600, 0);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 'The closest known star to the Sun.', 4850, 4.24);
INSERT INTO public.star VALUES (3, 'Alpheratz', 2, 'The brightest star in the Andromeda constellation.', 200, 97);
INSERT INTO public.star VALUES (4, 'Mirach', 2, 'A red giant star in the constellation of Andromeda.', 1300, 197);
INSERT INTO public.star VALUES (5, 'Hatysa', 3, 'A giant star system in the Sombrero region.', 120, 1300);
INSERT INTO public.star VALUES (6, 'M33-MC1', 4, 'A massive star located in the Triangulum galaxy.', 500, 2730000);
INSERT INTO public.star VALUES (7, 'Whirlpool Star A', 5, 'A bright star in the spiral arms of M51.', 300, 23500000);
INSERT INTO public.star VALUES (8, 'Black Eye Primary', 6, 'A prominent star in the M64 galaxy.', 800, 17000000);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 5, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 8, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 20, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 8, true);


--
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_name_key1; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key1 UNIQUE (name);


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
-- Name: asteroid asteroid_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: asteroid asteroid_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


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

