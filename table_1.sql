-- Primární tabulka: mzdy a ceny potravin v ČR za společné roky.
-- Jeden řádek = rok + odvětví (typ 'mzda'), nebo rok + potravina (typ 'potravina').

DROP VIEW IF EXISTS v_roman_pokorny_prumer_mzdy_ceny;    -- pohled z první verze projektu, stál na staré tabulce
DROP TABLE IF EXISTS t_roman_pokorny_project_sql_primary_final;

CREATE TABLE t_roman_pokorny_project_sql_primary_final AS
WITH mzdy AS (
    SELECT cp.payroll_year AS rok,
           cp.industry_branch_code AS kod,
           COALESCE(cpib.name, 'Celá ekonomika') AS nazev,   -- řádky bez odvětví = průměr za celou ČR
           AVG(cp.value)::numeric AS hodnota
    FROM czechia_payroll cp
    LEFT JOIN czechia_payroll_industry_branch cpib ON cpib.code = cp.industry_branch_code
    WHERE cp.value_type_code = 5958                          -- průměrná hrubá mzda, ne počet zaměstnanců
      AND cp.calculation_code = 200                          -- přepočtené úvazky: zkrácené úvazky nezkreslují
      AND cp.value IS NOT NULL
    GROUP BY cp.payroll_year, cp.industry_branch_code, cpib.name
    HAVING COUNT(DISTINCT cp.payroll_quarter) = 4            -- jen úplné roky
),
ceny AS (
    SELECT EXTRACT(YEAR FROM cp.date_from)::int AS rok,
           cp.category_code::text AS kod,
           cpc.name AS nazev,
           cpc.price_value || ' ' || cpc.price_unit AS jednotka,
           AVG(cp.value)::numeric AS hodnota
    FROM czechia_price cp
    JOIN czechia_price_category cpc ON cpc.code = cp.category_code
    WHERE cp.region_code IS NULL                             -- řádky bez kraje = průměr za celou ČR
    GROUP BY 1, 2, 3, 4
)
SELECT 'mzda' AS typ, rok, kod, nazev, 'Kč za měsíc' AS jednotka, ROUND(hodnota, 2) AS hodnota
FROM mzdy
WHERE rok IN (SELECT rok FROM ceny)
UNION ALL
SELECT 'potravina', rok, kod, nazev, 'Kč za ' || jednotka, ROUND(hodnota, 2)
FROM ceny
WHERE rok IN (SELECT rok FROM mzdy);
