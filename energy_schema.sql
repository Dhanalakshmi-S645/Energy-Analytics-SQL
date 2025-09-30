------------------------------------------------------------
-- ENERGY DATABASE SCHEMA
-- Tables: country, emission, population, production, gdp, consumption
-- Author: Dhanalakshmi S
------------------------------------------------------------

CREATE DATABASE IF NOT EXISTS ENERGYDB2;
USE ENERGYDB2;

-- =========================
-- 1. Country Table
-- =========================
CREATE TABLE country_3 (
    CID VARCHAR(10) PRIMARY KEY,
    Country VARCHAR(100) UNIQUE
);

-- =========================
-- 2. Emission Table
-- =========================
CREATE TABLE emission_3 (
    country VARCHAR(100),
    energy_type VARCHAR(50),
    year INT,
    emission DOUBLE,
    per_capita_emission DOUBLE,
    FOREIGN KEY (country) REFERENCES country_3(Country)
);

-- =========================
-- 3. Population Table
-- =========================
CREATE TABLE population_3 (
    countries VARCHAR(100),
    year INT,
    Value DOUBLE,
    FOREIGN KEY (countries) REFERENCES country_3(Country)
);

-- =========================
-- 4. Production Table
-- =========================
CREATE TABLE production_3 (
    country VARCHAR(100),
    energy VARCHAR(50),
    year INT,
    production DOUBLE,
    FOREIGN KEY (country) REFERENCES country_3(Country)
);

-- =========================
-- 5. GDP Table
-- =========================
CREATE TABLE gdp_3 (
    Country VARCHAR(100),
    year INT,
    Value DOUBLE,
    FOREIGN KEY (Country) REFERENCES country_3(Country)
);

-- =========================
-- 6. Consumption Table
-- =========================
CREATE TABLE consum_3 (
    country VARCHAR(100),
    energy VARCHAR(50),
    year INT,
    consumption DOUBLE,
    FOREIGN KEY (country) REFERENCES country_3(Country)
);

-- =========================
-- 7. Views for Normalized Country Names
-- =========================
CREATE OR REPLACE VIEW v_emission AS
SELECT e.*, TRIM(e.country) AS country_name
FROM emission_3 e;

CREATE OR REPLACE VIEW v_population AS
SELECT p.*, TRIM(p.countries) AS country_name
FROM population_3 p;

CREATE OR REPLACE VIEW v_production AS
SELECT pr.*, TRIM(pr.country) AS country_name
FROM production_3 pr;

CREATE OR REPLACE VIEW v_consumption AS
SELECT co.*, TRIM(co.country) AS country_name
FROM consum_3 co;

CREATE OR REPLACE VIEW v_gdp AS
SELECT g.*, TRIM(g.Country) AS country_name
FROM gdp_3 g;
