CREATE DATABASE universe;
\c universe

CREATE TABLE galaxy (
  galaxy_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  age_million_years INT NOT NULL,
  distance_from_earth NUMERIC(15,2),
  galaxy_type TEXT NOT NULL,
  has_life BOOLEAN NOT NULL
);

CREATE TABLE star (
  star_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  age_million_years INT NOT NULL,
  mass NUMERIC(10,2),
  is_spherical BOOLEAN NOT NULL,
  galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id)
);

CREATE TABLE planet (
  planet_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  age_million_years INT NOT NULL,
  distance_from_star NUMERIC(10,2),
  has_life BOOLEAN NOT NULL,
  star_id INT NOT NULL REFERENCES star(star_id)
);

CREATE TABLE moon (
  moon_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  diameter INT NOT NULL,
  is_spherical BOOLEAN NOT NULL,
  description TEXT,
  planet_id INT NOT NULL REFERENCES planet(planet_id)
);

CREATE TABLE comet (
  comet_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  speed INT NOT NULL,
  tail_length NUMERIC(10,2),
  periodic BOOLEAN NOT NULL
);

INSERT INTO galaxy(name, age_million_years, distance_from_earth, galaxy_type, has_life)
VALUES
('Milky Way',13600,0,'Spiral',TRUE),
('Andromeda',10000,2537000,'Spiral',FALSE),
('Triangulum',12000,3000000,'Spiral',FALSE),
('Whirlpool',8000,23000000,'Spiral',FALSE),
('Sombrero',9000,29000000,'Elliptical',FALSE),
('Black Eye',7000,17000000,'Spiral',FALSE);

INSERT INTO planet(name, age_million_years, distance_from_star, has_life, star_id)
VALUES
('Mercury',4500,58,FALSE,1),
('Venus',4500,108,FALSE,1),
('Earth',4500,150,TRUE,1),
('Mars',4500,228,FALSE,1),
('Jupiter',4500,778,FALSE,1),
('Saturn',4500,1430,FALSE,1),
('Uranus',4500,2870,FALSE,2),
('Neptune',4500,4500,FALSE,2),
('Kepler-22b',4000,600,FALSE,3),
('Proxima-b',4800,7,FALSE,4),
('Gliese-581g',5000,20,FALSE,5),
('HD-209458b',5500,15,FALSE,6);

INSERT INTO moon(name, diameter, is_spherical, description, planet_id)
VALUES
('Moon',3474,TRUE,'Earth moon',3),
('Phobos',22,FALSE,'Mars moon',4),
('Deimos',12,FALSE,'Mars moon',4),
('Io',3643,TRUE,'Jupiter moon',5),
('Europa',3122,TRUE,'Jupiter moon',5),
('Ganymede',5268,TRUE,'Jupiter moon',5),
('Callisto',4821,TRUE,'Jupiter moon',5),
('Titan',5150,TRUE,'Saturn moon',6),
('Rhea',1528,TRUE,'Saturn moon',6),
('Iapetus',1469,TRUE,'Saturn moon',6),
('Dione',1123,TRUE,'Saturn moon',6),
('Tethys',1062,TRUE,'Saturn moon',6),
('Enceladus',504,TRUE,'Saturn moon',6),
('Mimas',396,TRUE,'Saturn moon',6),
('Miranda',472,TRUE,'Uranus moon',7),
('Ariel',1158,TRUE,'Uranus moon',7),
('Umbriel',1169,TRUE,'Uranus moon',7),
('Titania',1578,TRUE,'Uranus moon',7),
('Oberon',1523,TRUE,'Uranus moon',7),
('Triton',2707,TRUE,'Neptune moon',8);

INSERT INTO comet(name, speed, tail_length, periodic)
VALUES
('Halley',70,24.50,TRUE),
('Hale-Bopp',44,50.20,FALSE),
('Encke',69,12.30,TRUE);

\dt

SELECT COUNT(*) FROM galaxy;
SELECT COUNT(*) FROM star;
SELECT COUNT(*) FROM planet;
SELECT COUNT(*) FROM moon;
SELECT COUNT(*) FROM comet;
