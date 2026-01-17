-- ============================================
-- Script de création de la base de données TIFOSI
-- Restaurant de Street-Food Italien
-- ============================================

-- Suppression de la base si elle existe déjà
DROP DATABASE IF EXISTS tifosi;

-- Création de la base de données
CREATE DATABASE tifosi CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Utilisation de la base de données
USE tifosi;

-- ============================================
-- Création de l'utilisateur TIFOSI
-- ============================================

-- Suppression de l'utilisateur s'il existe déjà
DROP USER IF EXISTS 'tifosi'@'localhost';

-- Création de l'utilisateur avec mot de passe
CREATE USER 'tifosi'@'localhost' IDENTIFIED BY 'Tifosi2025!';

-- Attribution de tous les privilèges sur la base tifosi
GRANT ALL PRIVILEGES ON tifosi.* TO 'tifosi'@'localhost';

-- Application des privilèges
FLUSH PRIVILEGES;

-- Vérification des privilèges
SHOW GRANTS FOR 'tifosi'@'localhost';