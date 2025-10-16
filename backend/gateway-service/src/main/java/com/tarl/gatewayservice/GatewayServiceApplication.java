package com.tarl.gatewayservice;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * Point d'entrée principal de l'API Gateway.
 * Cette application agit comme un point d'entrée unique pour tous les services
 * du système TARL.
 * Elle gère le routage, l'authentification JWT, le contrôle d'accès et le CORS.
 */
@SpringBootApplication
public class GatewayServiceApplication {

    public static void main(String[] args) {
        SpringApplication.run(GatewayServiceApplication.class, args);
    }

}