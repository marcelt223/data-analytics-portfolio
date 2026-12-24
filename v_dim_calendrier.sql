/*
===============================================================================
PROJET       : ShopShop Retail Analysis
AUTEUR       : Marcel Tshipepele
OUTIL        : PostgreSQL
FICHIER      : v_dim_calendrier.sql
VUE          : public.v_dim_calendrier
===============================================================================

OBJECTIF :
Créer une dimension calendrier contenant une ligne par jour, du
1er janvier 2025 au 31 décembre 2026.

IMPORTANCE ANALYTIQUE :
Cette vue permet d'analyser l'évolution des ventes dans le temps,
de comparer les périodes et de construire des indicateurs temporels
dans Power BI.

REGLES DE GESTION :
- Une ligne représente une date unique.
- La période couvre les années 2025 et 2026.
- Le mois est disponible en numéro et en libellé.
- La colonne mois_tri permet de trier chronologiquement mois_annee.
- La vue ne dépend pas de la date actuelle du système.
===============================================================================
*/

CREATE OR REPLACE VIEW public.v_dim_calendrier AS
SELECT
    jour::date AS date_jour,
    EXTRACT(YEAR FROM jour)::integer AS annee,
    EXTRACT(MONTH FROM jour)::integer AS mois_numero,
    CASE EXTRACT(MONTH FROM jour)::integer
        WHEN 1 THEN 'janvier'::text
        WHEN 2 THEN 'février'::text
        WHEN 3 THEN 'mars'::text
        WHEN 4 THEN 'avril'::text
        WHEN 5 THEN 'mai'::text
        WHEN 6 THEN 'juillet'::text
        WHEN 7 THEN 'juillet'::text
        WHEN 8 THEN 'août'::text
        WHEN 9 THEN 'septembre'::text
        WHEN 10 THEN 'octobre'::text
        WHEN 11 THEN 'novembre'::text
        WHEN 12 THEN 'décembre'::text
        ELSE NULL::text
    END AS nom_mois,
    (
        CASE EXTRACT(MONTH FROM jour)::integer
            WHEN 1 THEN 'janv.'::text
            WHEN 2 THEN 'févr.'::text
            WHEN 3 THEN 'mars'::text
            WHEN 4 THEN 'avr.'::text
            WHEN 5 THEN 'mai'::text
            WHEN 6 THEN 'juin'::text
            WHEN 7 THEN 'juil.'::text
            WHEN 8 THEN 'août'::text
            WHEN 9 THEN 'sept.'::text
            WHEN 10 THEN 'oct.'::text
            WHEN 11 THEN 'nov.'::text
            WHEN 12 THEN 'déc.'::text
            ELSE NULL::text
        END || ' '::text
    ) || EXTRACT(YEAR FROM jour)::text AS mois_annee,
    (
        EXTRACT(YEAR FROM jour) * 100::numeric
        + EXTRACT(MONTH FROM jour)
    )::integer AS mois_tri,
    'T'::text || EXTRACT(QUARTER FROM jour)::text AS trimestre
FROM generate_series(
    '2025-01-01'::date::timestamp with time zone,
    '2026-12-31'::date::timestamp with time zone,
    '1 day'::interval
) jour(jour);
