package com.tarl.assessmentservice.config;

import org.hibernate.dialect.DatabaseVersion;
import org.hibernate.dialect.PostgreSQLDialect;

/**
 * Dialecte PostgreSQL personnalisé pour améliorer la gestion des types JSONB
 * Corrige les problèmes de mapping Hibernate avec les champs JSONB
 * 
 * Note: Hibernate 6.3 gère nativement les types JSONB avec @JdbcTypeCode(SqlTypes.JSON)
 * Cette classe sert principalement à spécifier la version de PostgreSQL
 */
public class CustomPostgreSQLDialect extends PostgreSQLDialect {

    /**
     * Constructeur avec version PostgreSQL 14
     * PostgreSQL 14 a un support complet et optimisé pour JSONB
     */
    public CustomPostgreSQLDialect() {
        super(DatabaseVersion.make(14, 0));
    }
}

