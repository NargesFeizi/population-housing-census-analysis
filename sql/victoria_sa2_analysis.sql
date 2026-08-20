CREATE DATABASE victoria_population_housing;vic_sa2_population_housing;

USE victoria_population_housing;

SELECT COUNT(*) AS total_rows
FROM vic_sa2_population_housing;

-- =========================================================
-- Analysis 01: Top 10 SA2 Areas by Total Population
-- Purpose:
-- Identify the most populated SA2 regions in Victoria.
-- =========================================================

SELECT
    `SA2 Name` AS sa2_name,
    `Total Population` AS total_population
FROM vic_sa2_population_housing
ORDER BY `Total Population` DESC
LIMIT 10;


-- =========================================================
-- Analysis 02: Top 10 SA2 Areas by Private Dwellings
-- Purpose:
-- Identify SA2 areas with the largest housing stock.
-- =========================================================

SELECT
    `SA2 Name` AS sa2_name,
`Private Dwellings` AS private_dwellings,
    `Total Population` AS total_population
FROM vic_sa2_population_housing
ORDER BY `Private Dwellings` DESC
LIMIT 10;



-- =========================================================
-- Analysis 03: Highest Household Occupancy by SA2
-- Purpose:
-- Identify SA2 areas with the highest number of persons
-- per private dwelling.
-- =========================================================

SELECT
	`SA2 Name` AS sa2_name,
    `Persons per Private Dwelling` AS persons_per_dwelling,
    `Total Population` AS total_population,
    `Private Dwellings` AS private_dwellings
FROM vic_sa2_population_housing
WHERE `Persons per Private Dwelling` IS NOT NULL
ORDER BY `Persons per Private Dwelling` DESC
LIMIT 10;


-- Analysis 04: Highest Young Adult Share

SELECT
    `SA2 Name` AS sa2_name,
    `Population (20â€“39 Years)` AS young_adult_population,
    `Total Population` AS total_population,
    ROUND(
        `Population (20â€“39 Years)` * 100.0 / `Total Population`,
        2
    ) AS young_adult_pct
FROM vic_sa2_population_housing
WHERE `Total Population` > 0
ORDER BY young_adult_pct DESC
LIMIT 10;


-- Analysis 05: High Housing Density Areas

SELECT
    `SA2 Name` AS sa2_name,
    `Persons per Private Dwelling` AS persons_per_dwelling
FROM vic_sa2_population_housing
ORDER BY `Persons per Private Dwelling` DESC
LIMIT 10;