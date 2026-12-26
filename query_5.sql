-- 5. Má výška HDP vliv na změny mezd a cen potravin ve stejném nebo následujícím roce?
-- Poslední čtyři sloupce jsou korelace za celé období (stejné na všech řádcích): 1 = rostou spolu, 0 = bez vztahu.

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
),
hdp AS (
    SELECT rok, (gdp::numeric / LAG(gdp::numeric) OVER (ORDER BY rok) - 1) * 100 AS hdp
    FROM t_roman_pokorny_project_sql_secondary_final
    WHERE country = 'Czech Republic'
),
vse AS (
    SELECT rok, h.hdp, r.mzdy, r.potraviny,
           LEAD(r.mzdy) OVER (ORDER BY rok) AS mzdy_dalsi_rok,
           LEAD(r.potraviny) OVER (ORDER BY rok) AS potraviny_dalsi_rok
    FROM hdp h
    JOIN roky r USING (rok)
    WHERE h.hdp IS NOT NULL
)
SELECT rok, ROUND(hdp, 2) AS rust_hdp_pct, ROUND(mzdy, 2) AS rust_mezd_pct, ROUND(potraviny, 2) AS rust_potravin_pct,
       ROUND(CORR(hdp, mzdy) OVER ()::numeric, 2) AS korelace_mzdy,
       ROUND(CORR(hdp, mzdy_dalsi_rok) OVER ()::numeric, 2) AS korelace_mzdy_dalsi_rok,
       ROUND(CORR(hdp, potraviny) OVER ()::numeric, 2) AS korelace_potraviny,
       ROUND(CORR(hdp, potraviny_dalsi_rok) OVER ()::numeric, 2) AS korelace_potraviny_dalsi_rok
FROM vse
ORDER BY rok;
