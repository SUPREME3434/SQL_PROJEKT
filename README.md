# Dostupnost základních potravin v České republice

Projekt z SQL, Datová akademie Engeto. Autor: Roman Pokorný

## Úvod

Projekt porovnává průměrné mzdy a ceny základních potravin v České republice v letech **2006 až 2018**. Cílem je zjistit, jak dostupné jsou potraviny pro širokou veřejnost, a odpovědět na pět výzkumných otázek. Doplňkem je přehled HDP, GINI koeficientu a populace evropských států za stejné období.

## Obsah repozitáře

| Soubor | Popis |
|---|---|
| `table_1.sql` | vytvoří primární tabulku `t_roman_pokorny_project_sql_primary_final` |
| `table_2.sql` | vytvoří sekundární tabulku `t_roman_pokorny_project_sql_secondary_final` |
| `query_1.sql` až `query_5.sql` | jeden dotaz ke každé výzkumné otázce |
| `kontrola_dat.sql` | přehled chybějících hodnot |

Skripty jsou pro PostgreSQL. Nejdřív je potřeba spustit `table_1.sql`, potom `table_2.sql` a pak libovolný dotaz. Dotazy čerpají jen z těchto dvou tabulek. Zdrojové tabulky zůstaly beze změny.

## Vytvořené tabulky

### Primární tabulka

Jeden řádek je rok a odvětví, nebo rok a potravina.

| Sloupec | Význam |
|---|---|
| `typ` | `mzda` nebo `potravina` |
| `rok` | 2006 až 2018 |
| `kod` | kód odvětví nebo potraviny; u mzdy za celou ekonomiku prázdný |
| `nazev` | název odvětví nebo potraviny |
| `jednotka` | například Kč za měsíc, Kč za 1 kg |
| `hodnota` | roční průměr v Kč |

Jak byla data upravena:

- **Mzdy:** průměrná hrubá mzda na zaměstnance přepočtená na plné úvazky, aby výsledek nezkreslovaly zkrácené úvazky. Roční hodnota je průměr čtyř čtvrtletí.
- **Ceny:** roční průměr z celostátních hodnot, tedy z řádků bez uvedeného kraje.
- **Období:** jen roky, pro které existují mzdy i ceny.

### Sekundární tabulka

Jeden řádek je evropský stát a rok. Obsahuje HDP (`gdp`), GINI koeficient (`gini`) a počet obyvatel (`population`).

## Odpovědi na výzkumné otázky

### 1. Rostou v průběhu let mzdy ve všech odvětvích, nebo v některých klesají?

Dlouhodobě mzdy rostly ve všech 19 odvětvích, ale ne každý rok. Meziroční pokles se objevil alespoň jednou v 15 odvětvích, nejčastěji v těžbě a dobývání, a to v letech 2009, 2013, 2014 a 2016. Největší jednorázový pokles zaznamenalo peněžnictví a pojišťovnictví v roce 2013, o 8,83 %. Právě rok 2013 byl nejhorší, mzdy tehdy klesly v 11 odvětvích. Bez poklesu zůstaly jen zpracovatelský průmysl, zdravotní a sociální péče, doprava a skladování a ostatní činnosti.

### 2. Kolik je možné si koupit litrů mléka a kilogramů chleba za první a poslední srovnatelné období?

| Rok | Průměrná mzda | Cena chleba | Chléb | Cena mléka | Mléko |
|---|---|---|---|---|---|
| 2006 | 19 536 Kč | 16,12 Kč/kg | **1 212 kg** | 14,44 Kč/l | **1 353 l** |
| 2018 | 32 043 Kč | 24,24 Kč/kg | **1 322 kg** | 19,82 Kč/l | **1 617 l** |

Za průměrnou hrubou mzdu bylo možné v roce 2018 koupit více chleba i mléka než v roce 2006. U chleba je to nárůst přibližně o 9 %, u mléka o 20 %. Mzdy tedy rostly rychleji než ceny obou potravin a jejich dostupnost se zlepšila.

### 3. Která kategorie potravin zdražuje nejpomaleji?

Nejnižší průměrnou meziroční změnu má **krystalový cukr, −1,92 %**. To znamená, že cukr v průměru nezdražoval, ale zlevňoval. Kromě něj v průměru zlevňovala už jen rajčata (−0,74 %). Z potravin, které opravdu zdražovaly, rostla nejpomaleji cena banánů, v průměru o 0,81 % ročně.

### 4. Existuje rok, ve kterém byl nárůst cen potravin výrazně vyšší než růst mezd (o více než 10 %)?

Takový rok ve sledovaném období není. Největší rozdíl byl v roce 2013, kdy potraviny zdražily o 6,01 % a mzdy o 0,13 % klesly, rozdíl tedy činil 6,14 procentního bodu. Opačný extrém nastal v roce 2009, kdy potraviny zlevnily o 6,58 % a mzdy o 3,37 % vzrostly.

Růst cen potravin je zde průměr meziročních změn jednotlivých potravin. Kdyby se místo toho porovnávala průměrná cena všech potravin, zkreslilo by výsledek víno, které v datech přibylo až v roce 2015.

### 5. Má výška HDP vliv na změny ve mzdách a cenách potravin?

| Vztah růstu HDP a růstu | ve stejném roce | v následujícím roce |
|---|---|---|
| mezd | 0,49 | **0,70** |
| cen potravin | 0,43 | 0,05 |

Čísla v tabulce jsou korelační koeficienty (1 = rostou společně, 0 = bez vztahu). Nejsilnější vztah je mezi růstem HDP a růstem mezd v následujícím roce, mzdy tedy na vývoj ekonomiky spíše reagují se zpožděním. U cen potravin je vztah ve stejném roce slabší a v následujícím roce prakticky žádný. Například v roce 2012 HDP kleslo o 0,79 %, a přesto potraviny zdražily o 7,47 %. Hypotézu lze proto částečně podpořit u mezd, u cen potravin nikoli.

Výsledek vychází jen z 12 meziročních změn a korelace sama o sobě nedokazuje příčinu, jde tedy o náznak, ne o důkaz.

## Kvalita dat

- **Období:** mzdy jsou dostupné do roku 2021, ale ceny potravin jen za roky 2006 až 2018. Porovnávat lze jen společné roky. Rok 2021 má navíc jen dvě čtvrtletí mezd.
- **Potraviny:** z 27 kategorií má 26 úplnou řadu. Jakostní bílé víno se sleduje až od roku 2015, takže jeho průměr stojí jen na třech meziročních změnách.
- **Mzdy:** hodnoty průměrné mzdy jsou úplné. Chybějící hodnoty jsou jen u počtu zaměstnanců, který projekt nepoužívá.
- **HDP:** z 585 řádků (45 států × 13 let) chybí ve 37. Gibraltar nemá HDP vůbec, Lichtenštejnsko a Faerské ostrovy mají jediný rok.
- **GINI:** chybí ve 124 řádcích. Zcela chybí u Andorry, Faerských ostrovů, Gibraltaru, Lichtenštejnska, Monaka a San Marina, částečně hlavně u balkánských států.
- **Populace:** úplná.
- **Inflace:** mzdy a ceny jsou v běžných cenách, nejsou očištěné o inflaci.

Chybějící hodnoty nebyly doplňovány. Česká republika má HDP za všechny roky, odpovědi tedy neovlivňují.

## Závěr

Dostupnost základních potravin se mezi lety 2006 a 2018 zlepšila, za průměrnou mzdu se dalo koupit více chleba i mléka. Mzdy dlouhodobě rostly ve všech odvětvích, i když většina z nich zažila alespoň jeden pokles, nejčastěji v roce 2013. Žádný rok nepřinesl zdražení potravin o více než 10 procentních bodů nad růst mezd. Růst HDP souvisí spíše s růstem mezd v dalším roce než s cenami potravin.
