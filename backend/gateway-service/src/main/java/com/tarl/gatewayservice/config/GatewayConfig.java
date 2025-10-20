package com.tarl.gatewayservice.config;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.cloud.gateway.route.RouteLocator;
import org.springframework.cloud.gateway.route.builder.RouteLocatorBuilder;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/**
 * Configuration du routage pour l'API Gateway.
 * Définit les routes vers les différents microservices du système TARL.
 */
@Configuration
public class GatewayConfig {

        @Value("${services.auth.url:http://localhost:8081}")
        private String authServiceUrl;

        @Value("${services.assessment.url:http://localhost:8082}")
        private String assessmentServiceUrl;

        @Value("${services.ai.url:http://localhost:8083}")
        private String aiServiceUrl;

        @Value("${services.content.url:http://localhost:8084}")
        private String contentServiceUrl;

        @Value("${services.analytics.url:http://localhost:8085}")
        private String analyticsServiceUrl;

        /**
         * Configuration des routes de l'API Gateway.
         * Chaque route est associée à un service spécifique selon le chemin de l'URL.
         * 
         * Routes définies :
         * - /api/users/** → Auth Service (localhost:8081)
         * - /api/auth/** → Auth Service (localhost:8081)
         * - /api/assessments/** → Assessment Service (localhost:8082)
         * - /api/ai/** → AI Service (localhost:8083)
         * - /api/content/** → Content Service (localhost:8084)
         * - /api/analytics/** → Analytics Service (localhost:8085)
         * 
         * @param builder Constructeur de routes
         * @return RouteLocator configuré
         */
        @Bean
        public RouteLocator customRouteLocator(RouteLocatorBuilder builder) {
                return builder.routes()
                                // Route vers le User Service
                                .route("user-service", r -> r
                                                .path("/api/users/**")
                                                .uri(authServiceUrl))
                                // Route vers le Auth Service pour l'authentification
                                .route("auth-service", r -> r
                                                .path("/api/auth/**")
                                                .uri(authServiceUrl))
                                
                                // Route vers le Auth Service pour les équipes
                                .route("teams-service", r -> r
                                                .path("/api/teams/**")
                                                .uri(authServiceUrl))
                                
                                // Route vers le Auth Service pour le système
                                .route("system-service", r -> r
                                                .path("/api/system/**")
                                                .uri(authServiceUrl))
                                
                                // Route vers le Auth Service pour les classes
                                .route("classes-service", r -> r
                                                .path("/api/classes/**")
                                                .uri(authServiceUrl))

                                // Route vers le Assessment Service
                                .route("assessment-service", r -> r
                                                .path("/api/assessments/**")
                                                .uri(assessmentServiceUrl))

                                // Route vers le Assessment Service - Student Levels
                                .route("student-levels", r -> r
                                                .path("/api/student-levels/**")
                                                .uri(assessmentServiceUrl))

                                // Route vers le Assessment Service - Test Results
                                .route("test-results", r -> r
                                                .path("/api/test-results/**")
                                                .uri(assessmentServiceUrl))

                                // Route vers le Assessment Service - Results (Statistics & Analytics)
                                .route("results-service", r -> r
                                                .path("/api/results/**")
                                                .uri(assessmentServiceUrl))

                                // Route vers le Assessment Service - Bilans
                                .route("bilans-service", r -> r
                                                .path("/api/bilans/**")
                                                .uri(assessmentServiceUrl))

                                // Route vers le Assessment Service - Test Sessions
                                .route("test-sessions", r -> r
                                                .path("/api/test-sessions/**")
                                                .uri(assessmentServiceUrl))

                                // Route vers le Assessment Service - Main Assessment endpoints
                                .route("assessment-main", r -> r
                                                .path("/api/assessment/**")
                                                .uri(assessmentServiceUrl))

                                // Route vers le Assessment Service - Student Responses
                                .route("student-responses", r -> r
                                                .path("/api/student-responses/**")
                                                .uri(assessmentServiceUrl))

                                // Route vers le Assessment Service - Placement Tests Direct (JDBC)
                                .route("positionnement-tests-direct", r -> r
                                                .path("/api/positionnement-tests-direct/**")
                                                .uri(assessmentServiceUrl))

                                // Route vers le Assessment Service - Placement Tests
                                .route("placement-tests", r -> r
                                                .path("/api/placement-tests/**")
                                                .uri(assessmentServiceUrl))

                                // Route vers le Assessment Service - Positionnement Tests (français)
                                .route("positionnement-tests", r -> r
                                                .path("/api/positionnement-tests/**")
                                                .uri(assessmentServiceUrl))

                                // Route vers le Assessment Service - Tests endpoint (NOUVEAU)
                                .route("tests-service", r -> r
                                                .path("/api/tests/**")
                                                .uri(assessmentServiceUrl))

                                // Route vers le Assessment Service - Bilans (résultats détaillés)
                                .route("bilans-service", r -> r
                                                .path("/api/bilans/**")
                                                .uri(assessmentServiceUrl))

                                // Route vers le AI Service
                                .route("ai-service", r -> r
                                                .path("/api/ai/**")
                                                .uri(aiServiceUrl))
                                
                                // Route vers le AI Service pour les parcours d'apprentissage
                                .route("learning-paths-service", r -> r
                                                .path("/api/learning-paths/**")
                                                .uri(aiServiceUrl))

                                // Route vers le Content Service
                                .route("content-service", r -> r
                                                .path("/api/content/**")
                                                .uri(contentServiceUrl))

                                // Route vers le Analytics Service
                                .route("analytics-service", r -> r
                                                .path("/api/analytics/**")
                                                .uri(analyticsServiceUrl))

                                .build();
        }
}