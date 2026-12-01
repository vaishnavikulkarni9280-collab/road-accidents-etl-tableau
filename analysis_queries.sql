-- Road Accidents in India, 2018-2024: analysis queries
-- Database: PostgreSQL | Table: accidents
-- Columns: state_name, year, type_of_accident, cases, injured, died
-- Source: NCRB open data via India Data Portal (cleaned and loaded with etl.py)


-- 1. Row count check after loading
SELECT COUNT(*) FROM accidents;


-- 2. Road deaths by year
-- Lets you compare 2023 against the other years.
SELECT year, SUM(died) AS deaths
FROM accidents
WHERE type_of_accident = 'Road Accidents'
GROUP BY year
ORDER BY year;


-- 3. Severity by state: deaths per 100 recorded accidents
-- 2023 is excluded because its figures are about 3x higher than other years.
-- States with fewer than 10,000 recorded accidents are left out, because a
-- small number of cases can give an extreme, misleading ratio.
-- 100.0 forces decimal division (plain 100 could round down).
SELECT state_name,
       SUM(died) AS deaths,
       SUM(cases) AS accidents,
       ROUND(SUM(died) * 100.0 / SUM(cases), 2) AS deaths_per_100
FROM accidents
WHERE type_of_accident = 'Road Accidents'
  AND year <> 2023
GROUP BY state_name
HAVING SUM(cases) >= 10000
ORDER BY deaths_per_100 DESC;
