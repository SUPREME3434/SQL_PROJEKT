-- 1. Rostou v průběhu let mzdy ve všech odvětvích, nebo v některých klesají?
-- Jeden řádek = jedno odvětví. Změna menší než 0,005 % se zaokrouhlí na nulu a za pokles se nepočítá.

WITH zmeny AS (
    SELECT nazev, rok,
           ROUND((hodnota / LAG(hodnota) OVER (PARTITION BY nazev ORDER BY rok) - 1) * 100, 2) AS zmena
    FROM t_roman_pokorny_project_sql_primary_final
    WHERE typ = 'mzda' AND kod IS NOT NULL
)
SELECT nazev AS odvetvi,
       COUNT(*) FILTER (WHERE zmena < 0) AS pocet_poklesu,
       STRING_AGG(rok::text, ', ' ORDER BY rok) FILTER (WHERE zmena < 0) AS roky_poklesu,
       MIN(zmena) AS nejhorsi_zmena_pct,
       ROUND(AVG(zmena), 2) AS prumerna_zmena_pct
FROM zmeny
GROUP BY nazev
ORDER BY pocet_poklesu DESC, nejhorsi_zmena_pct;
