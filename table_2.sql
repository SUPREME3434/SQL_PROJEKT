-- Sekundární tabulka: HDP, GINI a populace evropských států za stejné roky jako primární tabulka.

DROP TABLE IF EXISTS t_roman_pokorny_project_sql_secondary_final;

CREATE TABLE t_roman_pokorny_project_sql_secondary_final AS
SELECT e.country, e.year AS rok, e.gdp, e.gini, e.population
FROM economies e
JOIN countries c ON c.country = e.country
WHERE c.continent = 'Europe'
  AND e.year IN (SELECT rok FROM t_roman_pokorny_project_sql_primary_final);
