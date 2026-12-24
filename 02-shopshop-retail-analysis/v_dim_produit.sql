/*
===============================================================================
PROJET       : ShopShop Retail Analysis
AUTEUR       : Marcel Tshipepele
OUTIL        : PostgreSQL
FICHIER      : v_dim_produit.sql
VUE          : public.v_dim_produit
===============================================================================

OBJECTIF :
Présenter les informations descriptives et financières des produits,
avec leur catégorie et leur marge unitaire.

IMPORTANCE ANALYTIQUE :
Cette dimension permet d'analyser les performances commerciales
par produit et par catégorie, ainsi que la rentabilité unitaire.

REGLES DE GESTION :
- Les produits sont conservés même si leur catégorie est absente.
- La catégorie est récupérée depuis la table categories.
- La marge unitaire correspond au prix de vente moins le coût d'achat.
- Aucune commande ni vente n'est filtrée dans cette vue.
===============================================================================
*/

CREATE OR REPLACE VIEW public.v_dim_produit AS
SELECT
    p.id_produit,
    p.nom_produit,
    c.nom_categorie,
    p.prix_vente,
    p.cout_achat,
    p.prix_vente - p.cout_achat AS marge_unitaire
FROM produits p
LEFT JOIN categories c
    ON p.id_categorie = c.id_categorie;
