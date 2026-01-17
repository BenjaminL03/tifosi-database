-- ============================================
-- Script de vérification de la base TIFOSI
-- 10 requêtes de test
-- ============================================

USE tifosi;

-- ============================================
-- REQUÊTE 1 : Liste des focaccias par ordre alphabétique
-- But : Afficher tous les noms de focaccias triés de A à Z
-- Résultat attendu : 8 focaccias triées alphabétiquement
-- ============================================
SELECT 
    '--- REQUÊTE 1 : Liste des focaccias par ordre alphabétique ---' AS '';
    
SELECT nom_focaccia AS 'Nom de la Focaccia'
FROM focaccia
ORDER BY nom_focaccia ASC;

-- Résultat obtenu : Américaine, Emmentalaccia, Gorgonzollaccia, Hawaienne, Mozaccia, Paysanne, Raclaccia, Tradizione


-- ============================================
-- REQUÊTE 2 : Nombre total d'ingrédients
-- But : Compter le nombre total d'ingrédients disponibles
-- Résultat attendu : 25 ingrédients
-- ============================================
SELECT 
    '--- REQUÊTE 2 : Nombre total d\'ingrédients ---' AS '';
    
SELECT COUNT(*) AS 'Nombre total d\'ingrédients'
FROM ingredient;

-- Résultat obtenu : 25 ingrédients


-- ============================================
-- REQUÊTE 3 : Prix moyen des focaccias
-- But : Calculer le prix moyen de toutes les focaccias
-- Résultat attendu : environ 10.38€
-- ============================================
SELECT 
    '--- REQUÊTE 3 : Prix moyen des focaccias ---' AS '';
    
SELECT 
    ROUND(AVG(prix_focaccia), 2) AS 'Prix moyen (€)',
    MIN(prix_focaccia) AS 'Prix minimum (€)',
    MAX(prix_focaccia) AS 'Prix maximum (€)'
FROM focaccia;

-- Résultat obtenu : Prix moyen = 10.38€


-- ============================================
-- REQUÊTE 4 : Liste des boissons avec leur marque
-- But : Afficher toutes les boissons avec leur marque associée
-- Résultat attendu : 12 boissons avec leurs marques
-- ============================================
SELECT 
    '--- REQUÊTE 4 : Liste des boissons avec leurs marques ---' AS '';
    
SELECT 
    b.nom_boisson AS 'Boisson',
    m.nom_marque AS 'Marque'
FROM boisson b
INNER JOIN marque m ON b.id_marque = m.id_marque
ORDER BY b.nom_boisson ASC;

-- Résultat obtenu : 12 boissons triées avec leurs marques


-- ============================================
-- REQUÊTE 5 : Ingrédients de la Raclaccia
-- But : Lister tous les ingrédients de la focaccia Raclaccia
-- Résultat attendu : 7 ingrédients
-- ============================================
SELECT 
    '--- REQUÊTE 5 : Ingrédients de la Raclaccia ---' AS '';
    
SELECT 
    i.nom_ingredient AS 'Ingrédient',
    c.quantite AS 'Quantité (g)'
FROM focaccia f
INNER JOIN comprend c ON f.id_focaccia = c.id_focaccia
INNER JOIN ingredient i ON c.id_ingredient = i.id_ingredient
WHERE f.nom_focaccia = 'Raclaccia'
ORDER BY i.nom_ingredient;

-- Résultat obtenu : Ail (2g), Base tomate (200g), Champignon (40g), Cresson (20g), Parmesan (50g), Poivre (1g), Raclette (50g)


-- ============================================
-- REQUÊTE 6 : Nom et nombre d'ingrédients pour chaque focaccia
-- But : Afficher chaque focaccia avec la liste de ses ingrédients et le nombre total
-- Résultat attendu : 8 focaccias avec leurs ingrédients listés et le nombre total
-- ============================================
SELECT 
    '--- REQUÊTE 6 : Nom et nombre d\'ingrédients par focaccia ---' AS '';
    
SELECT 
    f.nom_focaccia AS 'Focaccia',
    GROUP_CONCAT(i.nom_ingredient ORDER BY i.nom_ingredient SEPARATOR ', ') AS 'Ingrédients',
    COUNT(c.id_ingredient) AS 'Nombre d\'ingrédients'
FROM focaccia f
LEFT JOIN comprend c ON f.id_focaccia = c.id_focaccia
LEFT JOIN ingredient i ON c.id_ingredient = i.id_ingredient
GROUP BY f.id_focaccia, f.nom_focaccia
ORDER BY f.nom_focaccia;

-- Résultat obtenu : 8 focaccias avec la liste complète de leurs ingrédients séparés par des virgules et le nombre total


-- ============================================
-- REQUÊTE 7 : Focaccia avec le plus d'ingrédients
-- But : Trouver la focaccia qui contient le plus d'ingrédients
-- Résultat attendu : Paysanne avec 12 ingrédients
-- ============================================
SELECT 
    '--- REQUÊTE 7 : Focaccia avec le plus d\'ingrédients ---' AS '';
    
SELECT 
    f.nom_focaccia AS 'Focaccia',
    COUNT(c.id_ingredient) AS 'Nombre d\'ingrédients',
    f.prix_focaccia AS 'Prix (€)'
FROM focaccia f
INNER JOIN comprend c ON f.id_focaccia = c.id_focaccia
GROUP BY f.id_focaccia, f.nom_focaccia, f.prix_focaccia
HAVING COUNT(c.id_ingredient) = (
    SELECT MAX(nb_ingredients)
    FROM (
        SELECT COUNT(id_ingredient) AS nb_ingredients
        FROM comprend
        GROUP BY id_focaccia
    ) AS subquery
);

-- Résultat obtenu : Paysanne avec 12 ingrédients


-- ============================================
-- REQUÊTE 8 : Focaccias contenant de l'ail
-- But : Lister toutes les focaccias qui contiennent de l'ail
-- Résultat attendu : 4 focaccias (Mozaccia, Gorgonzollaccia, Raclaccia, Paysanne)
-- ============================================
SELECT 
    '--- REQUÊTE 8 : Focaccias contenant de l\'ail ---' AS '';
    
SELECT 
    f.nom_focaccia AS 'Focaccia',
    f.prix_focaccia AS 'Prix (€)',
    c.quantite AS 'Quantité d\'ail (g)'
FROM focaccia f
INNER JOIN comprend c ON f.id_focaccia = c.id_focaccia
INNER JOIN ingredient i ON c.id_ingredient = i.id_ingredient
WHERE i.nom_ingredient = 'Ail'
ORDER BY f.nom_focaccia;

-- Résultat obtenu : 4 focaccias contiennent de l'ail


-- ============================================
-- REQUÊTE 9 : Ingrédients non utilisés
-- But : Trouver les ingrédients qui ne sont dans aucune focaccia
-- Résultat attendu : Salami et Tomate cerise
-- ============================================
SELECT 
    '--- REQUÊTE 9 : Ingrédients inutilisés ---' AS '';
    
SELECT 
    i.nom_ingredient AS 'Ingrédient non utilisé'
FROM ingredient i
LEFT JOIN comprend c ON i.id_ingredient = c.id_ingredient
WHERE c.id_ingredient IS NULL
ORDER BY i.nom_ingredient;

-- Résultat obtenu : Salami, Tomate cerise (2 ingrédients non utilisés)


-- ============================================
-- REQUÊTE 10 : Focaccias sans champignons
-- But : Lister les focaccias qui ne contiennent pas de champignons
-- Résultat attendu : Américaine et Hawaienne (2 focaccias sans champignons)
-- ============================================
SELECT 
    '--- REQUÊTE 10 : Focaccias sans champignons ---' AS '';
    
SELECT 
    f.nom_focaccia AS 'Focaccia',
    f.prix_focaccia AS 'Prix (€)'
FROM focaccia f
WHERE f.id_focaccia NOT IN (
    SELECT c.id_focaccia
    FROM comprend c
    INNER JOIN ingredient i ON c.id_ingredient = i.id_ingredient
    WHERE i.nom_ingredient = 'Champignon'
)
ORDER BY f.nom_focaccia;

-- Résultat obtenu : Américaine et Hawaienne (2 focaccias sans champignons)


-- ============================================
-- ANALYSE RÉCAPITULATIVE
-- ============================================
SELECT 
    '--- RÉCAPITULATIF GÉNÉRAL ---' AS '';
    
SELECT 
    'Focaccias' AS Type,
    COUNT(*) AS Total,
    CONCAT(ROUND(AVG(prix_focaccia), 2), ' €') AS 'Moyenne'
FROM focaccia
UNION ALL
SELECT 
    'Ingrédients',
    COUNT(*),
    '-'
FROM ingredient
UNION ALL
SELECT 
    'Boissons',
    COUNT(*),
    '-'
FROM boisson
UNION ALL
SELECT 
    'Marques',
    COUNT(*),
    '-'
FROM marque;

-- ============================================
-- COMMENTAIRES SUR LES RÉSULTATS
-- ============================================
/*
ANALYSE DES RÉSULTATS :

Requête 1 : Toutes les focaccias sont correctement affichées par ordre alphabétique.

Requête 2 : Le nombre d'ingrédients correspond aux données sources (25).

Requête 3 : Le prix moyen de 10.38€.

Requête 4 : Toutes les boissons ont bien une marque assignée.

Requête 5 : La Raclaccia contient 7 ingrédients différents avec leurs quantités.

Requête 6 : La Paysanne est la plus complexe avec 12 ingrédients, 
        
Requête 7 : Confirmation que la Paysanne est la focaccia la plus garnie.

Requête 8 : L'ail est utilisé dans 4 focaccias sur 8

Requête 9 : 2 ingrédients (Salami et Tomate cerise) ne sont pas utilisés actuellement.

Requête 10 : Résultat obtenu : Américaine et Hawaienne (2 focaccias sans champignons)
           