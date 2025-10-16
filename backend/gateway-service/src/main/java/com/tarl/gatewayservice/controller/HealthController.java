package com.tarl.gatewayservice.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import reactor.core.publisher.Mono;

import java.util.HashMap;
import java.util.Map;

/**
 * Contrôleur pour les endpoints de santé et de vérification de l'API Gateway.
 * Permet de vérifier que le service est opérationnel.
 */
@RestController
public class HealthController {

    /**
     * Endpoint de santé pour vérifier que l'API Gateway est en cours d'exécution.
     * 
     * @return Message de statut et informations sur le service
     */
    @GetMapping("/api/health")
    public Mono<Map<String, String>> health() {
        Map<String, String> response = new HashMap<>();
        response.put("status", "OK");
        response.put("service", "TARL API Gateway");
        response.put("message", "Gateway is running and ready to route requests");
        return Mono.just(response);
    }

    /**
     * Endpoint de vérification détaillée avec des informations supplémentaires.
     * 
     * @return Informations détaillées sur l'état du service
     */
    @GetMapping("/api/health/details")
    public Mono<Map<String, Object>> healthDetails() {
        Map<String, Object> response = new HashMap<>();
        response.put("status", "OK");
        response.put("service", "TARL API Gateway");
        response.put("version", "1.0.0");
        response.put("timestamp", System.currentTimeMillis());

        // Informations sur les routes configurées
        Map<String, String> routes = new HashMap<>();
        routes.put("user-service", "/api/users/** → http://user-service:8081");
        routes.put("assessment-service", "/api/assessments/** → http://assessment-service:8082");
        routes.put("ai-service", "/api/ai/** → http://ai-service:8083");
        routes.put("content-service", "/api/content/** → http://content-service:8084");
        routes.put("analytics-service", "/api/analytics/** → http://analytics-service:8085");

        response.put("routes", routes);
        return Mono.just(response);
    }
}