package com.tarl.assessmentservice.config;

import org.springframework.boot.autoconfigure.orm.jpa.HibernatePropertiesCustomizer;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.util.Map;

@Configuration
public class HibernateConfig {

    @Bean
    public HibernatePropertiesCustomizer hibernatePropertiesCustomizer() {
        return (Map<String, Object> hibernateProperties) -> {
            // Désactiver complètement toute tentative de Hibernate d'accéder aux métadonnées
            hibernateProperties.put("hibernate.hbm2ddl.auto", "none");
            hibernateProperties.put("hibernate.validator.apply_to_ddl", false);
            hibernateProperties.put("hibernate.check_nullability", false);
            
            // Empêcher Hibernate de valider le schéma au démarrage
            hibernateProperties.put("hibernate.boot.allow_jdbc_metadata_access", false);
            
            // Désactiver la génération et la validation du schéma
            hibernateProperties.put("jakarta.persistence.schema-generation.database.action", "none");
            hibernateProperties.put("jakarta.persistence.validation.mode", "none");
            
            // Configuration pour éviter les problèmes de connexion
            hibernateProperties.put("hibernate.jdbc.lob.non_contextual_creation", true);
            hibernateProperties.put("hibernate.temp.use_jdbc_metadata_defaults", false);
        };
    }
}

