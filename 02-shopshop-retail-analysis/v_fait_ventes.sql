/*
===============================================================================
PROJET       : ShopShop Retail Analysis
AUTEUR       : Marcel Tshipepele
OUTIL        : PostgreSQL
FICHIER      : v_fait_ventes.sql
VUE          : public.v_fait_ventes
===============================================================================

OBJECTIF :
Calculer les indicateurs financiers au niveau de chaque ligne de vente.

IMPORTANCE ANALYTIQUE :
Cette vue constitue la base du calcul du chiffre d'affaires,
du coût des ventes et de la marge brute dans Power BI.

REGLES DE GESTION :
- Une ligne représente une ligne de commande.
- Le chiffre d'affaires est calculé par quantité × prix de vente
  moins la remise appliquée.
- Une remise NULL est considérée comme égale à zéro.
- Le coût de la ligne correspond à quantité × coût d'achat.
- La marge correspond au chiffre d'affaires moins le coût.
- Toutes les lignes sont conservées, sans filtrage sur le statut
  de la commande.
===============================================================================
*/

CREATE OR REPLACE VIEW public.v_fait_ventes AS
SELECT
    lc.id_ligne,
    lc.id_commande,
    lc.id_produit,
    lc.quantite,
    COALESCE(lc.remise_appliquee, 0::numeric) AS remise,
    lc.quantite::numeric * p.prix_vente
        - COALESCE(lc.remise_appliquee, 0::numeric) AS ca_ligne,
    lc.quantite::numeric * p.cout_achat AS cout_ligne,
    lc.quantite::numeric * p.prix_vente
        - COALESCE(lc.remise_appliquee, 0::numeric)
        - lc.quantite::numeric * p.cout_achat AS marge_ligne
FROM lignes_commande lc
JOIN produits p
    ON lc.id_produit = p.id_produit;
