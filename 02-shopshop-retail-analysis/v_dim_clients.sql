/*
===============================================================================
PROJET       : ShopShop Retail Analysis
AUTEUR       : Marcel Tshipepele
OUTIL        : PostgreSQL
FICHIER      : v_dim_client.sql
VUE          : public.v_dim_client
===============================================================================

OBJECTIF :
Mettre à disposition les informations descriptives des clients
pour l'analyse commerciale.

IMPORTANCE ANALYTIQUE :
Cette dimension permet d'analyser le chiffre d'affaires et les
commandes selon les clients, les villes et les provinces.

REGLES DE GESTION :
- Tous les clients sont conservés, même ceux sans commande livrée.
- Les espaces superflus dans les noms de villes sont supprimés.
- Les noms de villes sont harmonisés avec INITCAP.
- Aucune donnée client n'est agrégée dans cette vue.
===============================================================================
*/

CREATE OR REPLACE VIEW public.v_dim_client AS
SELECT
    id_client,
    nom,
    INITCAP(TRIM(BOTH FROM ville)) AS ville,
    province,
    date_inscription
FROM clients;
