------------------------------------------------------------
-- ANALYSIS QUERIES
-- Each query answers a specific business question
------------------------------------------------------------

-- Q1: Total emission per country for the most recent year
SELECT c.CID, c.Country,
       SUM(e.emission) AS total_emission
FROM emission_3 e
JOIN country_3 c ON TRIM(e.country) = TRIM(c.Country)
WHERE e.year = (SELECT MAX(year) FROM emission_3)
GROUP BY c.CID, c.Country
ORDER BY total_emission DESC;

-- Q2: Top 5 countries by GDP in the most recent year
SELECT c.CID, g.Country, g.Value AS gdp
FROM gdp_3 g
JOIN country_3 c ON TRIM(g.Country) = TRIM(c.Country)
WHERE g.year = (SELECT MAX(year) FROM gdp_3)
ORDER BY g.Value DESC
LIMIT 5;

-- Q3: Compare energy production and consumption by country and year
-- (rest of your queries follow here as in your original file)
