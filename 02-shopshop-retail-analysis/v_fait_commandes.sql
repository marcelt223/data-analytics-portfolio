/*
===============================================================================
PROJET       : ShopShop Retail Analysis
AUTEUR       : Marcel Tshipepele
OUTIL        : PostgreSQL
FICHIER      : v_fait_commandes.sql
VUE          : public.v_fait_commandes
===============================================================================

OBJECTIF :
Mettre à disposition les informations relatives aux commandes
pour le suivi de l'activité commerciale.

IMPORTANCE ANALYTIQUE :
Cette vue permet d'analyser le volume des commandes, leur statut,
leur répartition temporelle et les canaux de vente.

REGLES DE GESTION :
- Toutes les commandes sont conservées, quel que soit leur statut.
- Les commandes livrées, annulées et en cours sont incluses.
- Le montant de la table commandes n'est pas utilisé.
- Le chiffre d'affaires est calculé à partir des lignes de commande.
===============================================================================
*/

CREATE OR REPLACE VIEW public.v_fait_commandes AS
SELECT
    id_commande,
    id_client,
    date_commande,
    statut,
    canal
FROM commandes;
