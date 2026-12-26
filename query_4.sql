-- 4. Existuje rok, kdy ceny potravin rostly výrazně rychleji než mzdy (o více než 10 procentních bodů)?
-- Průměr změn jednotlivých potravin: potravina přidaná později by průměrnou cenu skokem posunula.

WITH zmeny AS (
    SELECT typ, rok, (hodnota / LAG(hodnota) OVER (PARTITION BY typ, nazev ORDER BY rok) - 1) * 100 AS zmena
    FROM t_roman_pokorny_project_sql_primary_final
    WHERE typ = 'potravina' OR kod IS NULL
),
roky AS (
    SELECT rok,
           AVG(zmena) FILTER (WHERE typ = 'potravina') AS potraviny,
           AVG(zmena) FILTER (WHERE typ = 'mzda') AS mzdy
    FROM zmeny
    GROUP BY rok
)
SELECT rok, ROUND(potraviny, 2) AS rust_potravin_pct, ROUND(mzdy, 2) AS rust_mezd_pct,
       ROUND(potraviny - mzdy, 2) AS rozdil,
       CASE WHEN potraviny - mzdy > 10 THEN 'ano' ELSE 'ne' END AS vice_nez_10
FROM roky
WHERE mzdy IS NOT NULL
ORDER BY rozdil DESC;
