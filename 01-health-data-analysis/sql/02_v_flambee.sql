-- =============================================================================
-- Vue : warehouse.v_flambee
-- Auteur : Marcel TSHIPEPE
-- Date : 2026-11-25
-- Objectif : Suivre les flambées épidémiques, leur statut,
--            leur durée de résolution et les indicateurs associés.
-- Sources :
--   warehouse.fait_flambee
--   warehouse.dim_maladie
--   warehouse.dim_pays
-- =============================================================================

CREATE OR REPLACE VIEW warehouse.v_flambee AS
SELECT
    f.id_flambee AS identifiant,
    p.code_pays,
    p.nom_pays AS pays,
    mld.nom_maladie AS maladie,
    mld.famille AS famille_maladie,
    f.date_notification,
    f.date_cloture,
    f.cas_suspects,
    f.cas_confirmes,
    f.deces,
    f.statut,
    (f.date_cloture - f.date_notification)
        AS duree_de_resolution_j,
    f.statut = 'Clôturé' AS flambee_cloturee
FROM warehouse.fait_flambee AS f
JOIN warehouse.dim_maladie AS mld
    ON f.code_maladie = mld.code_maladie
JOIN warehouse.dim_pays AS p
    ON f.code_pays = p.code_pays;
