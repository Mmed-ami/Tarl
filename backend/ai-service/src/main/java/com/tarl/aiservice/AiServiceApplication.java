package com.tarl.aiservice;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * Application principale pour le service AI de la plateforme TARL.
 * Ce service gère les fonctionnalités d'intelligence artificielle
 * pour l'analyse et l'évaluation des tests.
 */
@SpringBootApplication
public class AiServiceApplication {

    public static void main(String[] args) {
        SpringApplication.run(AiServiceApplication.class, args);
    }

}
