-- =============================================================================
-- Vue : warehouse.v_kpi_pays
-- Auteur : Marcel TSHIPEPE
-- Date : 2026-12-16
-- Objectif :
--   Produire une vue synthétique des principaux indicateurs sanitaires
--   par pays, en retenant la dernière mesure disponible pour chaque
--   indicateur et une couverture DTC3 spécifique à l'année 2023.
--
-- Sources :
--   warehouse.fait_mesure_sante
--   warehouse.dim_pays
--
-- Techniques SQL :
--   CTE, DISTINCT ON, agrégations, CASE WHEN, GROUP BY et LEFT JOIN
-- =============================================================================

CREATE OR REPLACE VIEW warehouse.v_kpi_pays AS

WITH dernieres_mesures AS (
    SELECT DISTINCT ON (code_pays, code_indicateur)
        code_pays,
        code_indicateur,
        annee,
        valeur
    FROM warehouse.fait_mesure_sante
    WHERE code_indicateur <> 'WHS4_100'
    ORDER BY
        code_pays,
        code_indicateur,
        annee DESC
),

dtc3_2023 AS (
    SELECT
        code_pays,
        AVG(valeur) AS couverture_dtc3,
        2023 AS annee_dtc3
    FROM warehouse.fait_mesure_sante
    WHERE code_indicateur = 'WHS4_100'
      AND annee = 2023
      AND valeur IS NOT NULL
    GROUP BY code_pays
),

pivot_pays AS (
    SELECT
        code_pays,

        MAX(CASE WHEN code_indicateur = 'GHED_CHE_PC_US'
            THEN valeur END) AS "Dépense santé par habitant",

        MAX(CASE WHEN code_indicateur = 'HWF_0001'
            THEN valeur END) AS "Densité de médecins",

        MAX(CASE WHEN code_indicateur = 'MALARIA_EST_INCIDENCE'
            THEN valeur END) AS "Incidence paludisme",

        MAX(CASE WHEN code_indicateur = 'MDG_0000000001'
            THEN valeur END) AS "Mortalité infantile",

        MAX(CASE WHEN code_indicateur = 'MDG_0000000026'
            THEN valeur END) AS "Mortalité maternelle",

        MAX(CASE WHEN code_indicateur = 'TB_E_INC_100K'
            THEN valeur END) AS "Incidence tuberculose",

        MAX(CASE WHEN code_indicateur = 'WHOSIS_000001'
            THEN valeur END) AS "Espérance de vie",

        MAX(CASE WHEN code_indicateur = 'WHS4_544'
            THEN valeur END) AS "Couverture rougeole",

        MAX(CASE WHEN code_indicateur = 'WHS4_544'
            THEN annee END) AS "Année rougeole",

        MAX(CASE WHEN code_indicateur = 'WSH_WATER_BASIC'
            THEN valeur END) AS "Accès eau potable"

    FROM dernieres_mesures
    GROUP BY code_pays
)

SELECT
    p.code_pays AS "Code pays",
    p.nom_pays AS "Pays",
    p.population AS "Population",
    k."Dépense santé par habitant",
    k."Densité de médecins",
    k."Incidence paludisme",
    k."Mortalité infantile",
    k."Mortalité maternelle",
    k."Incidence tuberculose",
    k."Espérance de vie",
    d.couverture_dtc3 AS "Couverture DTC3",
    d.annee_dtc3 AS "Année DTC3",
    k."Couverture rougeole",
    k."Année rougeole",
    k."Accès eau potable"

FROM warehouse.dim_pays p

LEFT JOIN pivot_pays k
    ON p.code_pays = k.code_pays

LEFT JOIN dtc3_2023 d
    ON p.code_pays = d.code_pays;
