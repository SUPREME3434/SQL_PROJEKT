-- Podklad pro kapitolu „Kvalita dat“ v README: co v tabulkách chybí.

SELECT 'období' AS co, MIN(rok) || ' až ' || MAX(rok) AS hodnota
FROM t_roman_pokorny_project_sql_primary_final
UNION ALL
SELECT 'potravina s neúplnou řadou: ' || nazev, MIN(rok) || ' až ' || MAX(rok) || ', roků ' || COUNT(*)
FROM t_roman_pokorny_project_sql_primary_final
WHERE typ = 'potravina'
GROUP BY nazev
HAVING COUNT(*) < (SELECT COUNT(DISTINCT rok) FROM t_roman_pokorny_project_sql_primary_final)
UNION ALL
SELECT 'počet odvětví / potravin',
       COUNT(DISTINCT nazev) FILTER (WHERE typ = 'mzda' AND kod IS NOT NULL) || ' / ' || COUNT(DISTINCT nazev) FILTER (WHERE typ = 'potravina')
FROM t_roman_pokorny_project_sql_primary_final
UNION ALL
SELECT 'počet států', COUNT(DISTINCT country)::text
FROM t_roman_pokorny_project_sql_secondary_final
UNION ALL
SELECT 'řádky bez HDP / GINI / populace, z celkem',
       COUNT(*) FILTER (WHERE gdp IS NULL) || ' / ' || COUNT(*) FILTER (WHERE gini IS NULL) || ' / '
       || COUNT(*) FILTER (WHERE population IS NULL) || ', z ' || COUNT(*)
FROM t_roman_pokorny_project_sql_secondary_final;
