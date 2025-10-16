package com.tarl.gatewayservice.config;

import com.tarl.gatewayservice.security.JwtTokenUtil;
import com.tarl.gatewayservice.security.JwtAuthenticationFilter;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.reactive.EnableWebFluxSecurity;
import org.springframework.security.config.web.server.SecurityWebFiltersOrder;
import org.springframework.security.config.web.server.ServerHttpSecurity;
import org.springframework.security.web.server.SecurityWebFilterChain;
import org.springframework.web.cors.CorsConfiguration;
import org.springframework.web.cors.reactive.CorsWebFilter;
import org.springframework.web.cors.reactive.UrlBasedCorsConfigurationSource;

import java.util.Arrays;
import java.util.Collections;

/**
 * Configuration de sécurité pour l'API Gateway.
 * Gère l'authentification JWT, le contrôle d'accès basé sur les rôles et le
 * CORS.
 */
@Configuration
@EnableWebFluxSecurity
public class SecurityConfig {

    @Autowired
    private JwtTokenUtil jwtTokenUtil;

    /**
     * Configuration de la chaîne de filtres de sécurité.
     * Définit les règles d'accès pour les différentes routes de l'API.
     */
    @Bean
    public SecurityWebFilterChain securityWebFilterChain(ServerHttpSecurity http) {
        JwtAuthenticationFilter jwtFilter = new JwtAuthenticationFilter(jwtTokenUtil);
        
        return http
                .csrf().disable()
                .cors(cors -> cors.configurationSource(corsConfigurationSource()))
                .addFilterAt(jwtFilter, SecurityWebFiltersOrder.AUTHENTICATION)
                .authorizeExchange(exchanges -> exchanges
                        // Routes publiques (pas d'authentification requise)
                        .pathMatchers("/api/auth/**").permitAll()
                        .pathMatchers("/api/health").permitAll()
                        .pathMatchers("/api/public/**").permitAll()
                        .pathMatchers("/api/users/public/**").permitAll() // Endpoints publics pour les utilisateurs
                        .pathMatchers("/api/users/all").permitAll() // Endpoint public pour récupérer tous les utilisateurs

                        // Routes protégées (authentification requise)
                        .pathMatchers("/api/users/**").authenticated()
                        .pathMatchers("/api/teams/**").authenticated() // Équipes pédagogiques
                        .pathMatchers("/api/classes/**").authenticated() // Classes
                        .pathMatchers("/api/teachers/**").authenticated() // Enseignants
                        .pathMatchers("/api/assessments/**").authenticated()
                        .pathMatchers("/api/student-responses/**").authenticated()
                        .pathMatchers("/api/test-results/**").authenticated()
                        .pathMatchers("/api/test-sessions/**").authenticated()
                        .pathMatchers("/api/student-levels/**").authenticated()
                        .pathMatchers("/api/assessment/**").authenticated()
                        .pathMatchers("/api/ai/**").authenticated()
                        .pathMatchers("/api/learning-paths/**").authenticated() // Parcours d'apprentissage
                        .pathMatchers("/api/content/**").authenticated()
                        .pathMatchers("/api/analytics/**").authenticated()

                        // Autoriser toutes les autres requêtes par défaut
                        .anyExchange().permitAll())
                .httpBasic().disable()
                .formLogin().disable()
                .build();
    }

    /**
     * Configuration CORS unique pour permettre les requêtes cross-origin.
     * Nécessaire pour que le frontend React puisse communiquer avec l'API Gateway.
     */
    @Bean
    public org.springframework.web.cors.reactive.CorsConfigurationSource corsConfigurationSource() {
        CorsConfiguration configuration = new CorsConfiguration();
        // Allow all origins for development - can be restricted in production
        configuration.setAllowedOriginPatterns(Arrays.asList("*"));
        configuration.setAllowedMethods(Arrays.asList("GET", "POST", "PUT", "DELETE", "OPTIONS", "PATCH"));
        configuration.setAllowedHeaders(Arrays.asList("*"));
        configuration.setAllowCredentials(true);
        configuration.setMaxAge(3600L);
        configuration.setExposedHeaders(Arrays.asList("Authorization", "Content-Type", "X-Requested-With"));

        org.springframework.web.cors.reactive.UrlBasedCorsConfigurationSource source = 
            new org.springframework.web.cors.reactive.UrlBasedCorsConfigurationSource();
        source.registerCorsConfiguration("/**", configuration);
        return source;
    }
}