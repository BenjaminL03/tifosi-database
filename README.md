Projet TIFOSI - Base de données MySQL

Description

Base de données pour le restaurant de Street-Food italien **Tifosi**.
Gestion des focaccias, ingrédients, boissons et marques.

Structure du projet

tifosi-database/
├── README.md
└── scripts/
├── 01_creation_base_et_utilisateur.sql
├── 02_creation_schema.sql
├── 03_insertion_donnees.sql
└── 04_requetes_verification.sql

Organisation des scripts

Le projet contient 4 scripts SQL à exécuter dans l'ordre :

1. **01_creation_base_et_utilisateur.sql**
   - Crée la base de données `tifosi`
   - Crée l'utilisateur `tifosi` avec mot de passe sécurisé
   - Attribue tous les privilèges nécessaires

2. **02_creation_schema.sql**
   - Crée les 9 tables avec leurs contraintes
   - Définit les clés primaires et étrangères
   - Implémente les contraintes de sécurité (NOT NULL, UNIQUE, CHECK)

3. **03_insertion_donnees.sql**
   - Insère les 4 marques de boissons
   - Insère les 25 ingrédients
   - Insère les 12 boissons
   - Insère les 8 focaccias
   - Crée les relations focaccia-ingrédients (70 associations)

4. **04_requetes_verification.sql**
   - Exécute les 10 requêtes de test
   - Vérifie l'intégrité des données
   - Compare résultats attendus et obtenus

Installation

Prérequis

- MySQL 8.0 ou supérieur
- PHPMyAdmin, MySQL Workbench ou ligne de commande MySQL

Méthode 1 : Avec PHPMyAdmin

1. Ouvrir PHPMyAdmin (`http://localhost/phpmyadmin/` ou `http://localhost:8888/phpmyadmin/`)
2. Cliquer sur l'onglet **SQL**
3. Exécuter les scripts dans l'ordre :
   - Copier-coller le contenu de `01_creation_base_et_utilisateur.sql` → Exécuter
   - Copier-coller le contenu de `02_creation_schema.sql` → Exécuter
   - Copier-coller le contenu de `03_insertion_donnees.sql` → Exécuter
   - Copier-coller le contenu de `04_requetes_verification.sql` → Exécuter

Méthode 2 : Avec la ligne de commande

```bash
# Naviguer vers le dossier des scripts
cd scripts/

# Exécuter les scripts dans l'ordre
mysql -u root -p < 01_creation_base_et_utilisateur.sql
mysql -u root -p < 02_creation_schema.sql
mysql -u tifosi -p < 03_insertion_donnees.sql
mysql -u tifosi -p < 04_requetes_verification.sql
```

**Identifiants utilisateur tifosi :**

- Utilisateur : `tifosi`
- Mot de passe : `Tifosi2025!`

Structure de la base de données

Tables principales

- **marque** : 4 marques de boissons (Coca-cola, Pepsico, Monster, Cristalline)
- **ingredient** : 25 ingrédients différents
- **focaccia** : 8 focaccias avec leurs prix
- **boisson** : 12 boissons
- **menu** : Menus proposés
- **client** : Clients du restaurant

Tables de liaison

- **comprend** : Relations focaccia ↔ ingrédients (avec quantités en grammes)
- **contient** : Relations menu ↔ boissons
- **achete** : Relations client ↔ menu (avec date d'achat)

Requêtes de vérification

Le script `04_requetes_verification.sql` contient 10 requêtes de test :

1. ✅ Liste des focaccias par ordre alphabétique (8 focaccias)
2. ✅ Nombre total d'ingrédients (25)
3. ✅ Prix moyen des focaccias (10.38€)
4. ✅ Liste des boissons avec leur marque (12 boissons)
5. ✅ Ingrédients de la Raclaccia (7 ingrédients)
6. ✅ Liste des ingrédients et nombre pour chaque focaccia
7. ✅ Focaccia avec le plus d'ingrédients (Paysanne - 12)
8. ✅ Focaccias contenant de l'ail (4 focaccias)
9. ✅ Ingrédients inutilisés (Salami, Tomate cerise)
10. ✅ Focaccias sans champignons (Américaine, Hawaienne)

Statistiques

- **Nombre de focaccias** : 8
- **Nombre d'ingrédients** : 25
- **Nombre de boissons** : 12
- **Nombre de marques** : 4
- **Prix minimum** : 8.90€ (Raclaccia, Tradizione)
- **Prix maximum** : 12.80€ (Paysanne)
- **Prix moyen** : 10.38€
- **Focaccia la plus garnie** : Paysanne (12 ingrédients)
- **Ingrédient le plus utilisé** : Champignon (6 focaccias sur 8)

Sécurité

Le projet implémente plusieurs mesures de sécurité :

- ✅ Contraintes d'intégrité référentielle (clés étrangères)
- ✅ Contraintes de validation (`CHECK` sur prix et quantités)
- ✅ Valeurs uniques (`UNIQUE` sur noms et emails)
- ✅ Champs obligatoires (`NOT NULL`)
- ✅ Utilisateur dédié avec privilèges limités à la base tifosi
- ✅ Mot de passe sécurisé
- ✅ Encodage UTF-8 MB4 pour les caractères spéciaux
- ✅ Moteur InnoDB pour le support des transactions

Technologies utilisées

- MySQL 8.0+
- SQL
- InnoDB (moteur de stockage)
- UTF-8 MB4 (encodage)

Auteur

Benjamin - Projet de formation MySQL

Date -Janvier 2026-
