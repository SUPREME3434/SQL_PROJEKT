-- 3. Která kategorie potravin zdražuje nejpomaleji (nejnižší průměrný meziroční nárůst)?
-- Záporný výsledek znamená, že potravina v průměru zlevňovala.

WITH zmeny AS (
    SELECT nazev, (hodnota / LAG(hodnota) OVER (PARTITION BY nazev ORDER BY rok) - 1) * 100 AS zmena
    FROM t_roman_pokorny_project_sql_primary_final
    WHERE typ = 'potravina'
)
SELECT nazev AS potravina, ROUND(AVG(zmena), 2) AS prumerna_rocni_zmena_pct, COUNT(zmena) AS pocet_srovnani
FROM zmeny
GROUP BY nazev
ORDER BY AVG(zmena)
LIMIT 1;
