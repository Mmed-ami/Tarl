-- Script d'initialisation des bases de données pour la Plateforme TARL
-- Ce script est exécuté automatiquement lors du premier démarrage du conteneur PostgreSQL

-- Créer la base de données pour les évaluations si elle n'existe pas
SELECT 'CREATE DATABASE tarl_assessments'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'tarl_assessments')\gexec

-- Créer la base de données pour le contenu si elle n'existe pas
SELECT 'CREATE DATABASE tarl_content'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'tarl_content')\gexec

-- Créer la base de données pour l'IA si elle n'existe pas
SELECT 'CREATE DATABASE tarl_ai'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'tarl_ai')\gexec

-- Créer la base de données pour les analytics si elle n'existe pas
SELECT 'CREATE DATABASE tarl_analytics'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'tarl_analytics')\gexec

-- Afficher les bases de données créées
SELECT datname FROM pg_database WHERE datname LIKE 'tarl_%';