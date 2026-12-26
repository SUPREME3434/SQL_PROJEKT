-- 2. Kolik litrů mléka a kilogramů chleba si lze koupit za průměrnou mzdu v prvním a posledním společném roce?

WITH roky AS (
    SELECT MIN(rok) AS prvni, MAX(rok) AS posledni
    FROM t_roman_pokorny_project_sql_primary_final
)
SELECT m.rok, p.nazev AS potravina, m.hodnota AS prumerna_mzda, p.hodnota AS cena, p.jednotka,
       ROUND(m.hodnota / p.hodnota) AS pocet_jednotek
FROM t_roman_pokorny_project_sql_primary_final m
JOIN t_roman_pokorny_project_sql_primary_final p ON p.rok = m.rok AND p.typ = 'potravina'
JOIN roky r ON m.rok IN (r.prvni, r.posledni)
WHERE m.typ = 'mzda' AND m.kod IS NULL          -- mzda za celou ekonomiku
  AND p.kod IN ('111301', '114201')             -- chléb konzumní kmínový, mléko polotučné
ORDER BY p.nazev, m.rok;
