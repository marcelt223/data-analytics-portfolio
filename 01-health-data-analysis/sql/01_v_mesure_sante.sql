-- =============================================================================
-- Vue : warehouse.v_mesure_sante
-- Auteur : Marcel TSHIPEPE
-- Date : 2026-11-25
-- Objectif : Centraliser les mesures sanitaires en joignant
--            la table de faits aux dimensions pays et indicateur.
-- Sources :
--   warehouse.fait_mesure_sante
--   warehouse.dim_indicateur
--   warehouse.dim_pays
-- =============================================================================

CREATE OR REPLACE VIEW warehouse.v_mesure_sante AS
SELECT
    m.id_mesure AS identifiant,
    p.code_pays AS code_du_pays,
    p.nom_pays AS pays,
    i.code_indicateur AS code_de_l_indicateur,
    i.libelle_indicateur AS libelle_indicateur,
    i.unite AS unite,
    i.sens_favorable AS sens_d_evolution_favorable,
    m.annee AS annee,
    m.valeur AS valeur
FROM warehouse.fait_mesure_sante AS m
JOIN warehouse.dim_indicateur AS i
    ON i.code_indicateur = m.code_indicateur
JOIN warehouse.dim_pays AS p
    ON p.code_pays = m.code_pays;
