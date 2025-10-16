package com.tarl.contentservice;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * Application principale pour le service Content de la plateforme TARL.
 * Ce service gère le contenu éducatif, les questions et les ressources
 * pédagogiques de la plateforme.
 */
@SpringBootApplication
public class ContentServiceApplication {

    public static void main(String[] args) {
        SpringApplication.run(ContentServiceApplication.class, args);
    }

}
