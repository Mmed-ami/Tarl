package com.tarl.authservice.controller;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.util.*;

/**
 * Contrôleur REST pour la gestion du système et des alertes
 */
@RestController
@RequestMapping("/api/system")
@RequiredArgsConstructor
@Slf4j
public class SystemController {
    
    /**
     * GET /api/system/alerts
     * Récupérer les alertes système
     */
    @GetMapping("/alerts")
    public ResponseEntity<List<Map<String, Object>>> getSystemAlerts() {
        log.info("GET /api/system/alerts - Récupération des alertes système");
        
        try {
            List<Map<String, Object>> alerts = new ArrayList<>();
            
            // Exemple d'alerte système - peut être étendu avec une vraie logique de monitoring
            Map<String, Object> systemHealthAlert = new HashMap<>();
            systemHealthAlert.put("id", 1);
            systemHealthAlert.put("type", "info");
            systemHealthAlert.put("severity", "low");
            systemHealthAlert.put("title", "Système opérationnel");
            systemHealthAlert.put("message", "Tous les services fonctionnent normalement");
            systemHealthAlert.put("timestamp", LocalDateTime.now().toString());
            systemHealthAlert.put("resolved", false);
            
            alerts.add(systemHealthAlert);
            
            return ResponseEntity.ok(alerts);
        } catch (Exception e) {
            log.error("Erreur lors de la récupération des alertes système", e);
            return ResponseEntity.internalServerError().build();
        }
    }
    
    /**
     * GET /api/system/health
     * Vérifier l'état de santé du système
     */
    @GetMapping("/health")
    public ResponseEntity<Map<String, Object>> getSystemHealth() {
        log.info("GET /api/system/health - Vérification de l'état du système");
        
        try {
            Map<String, Object> health = new HashMap<>();
            health.put("status", "UP");
            health.put("timestamp", LocalDateTime.now().toString());
            health.put("service", "auth-service");
            health.put("version", "1.0.0");
            
            return ResponseEntity.ok(health);
        } catch (Exception e) {
            log.error("Erreur lors de la vérification de l'état du système", e);
            return ResponseEntity.internalServerError().build();
        }
    }
    
    /**
     * GET /api/system/stats
     * Obtenir les statistiques système de base
     */
    @GetMapping("/stats")
    public ResponseEntity<Map<String, Object>> getSystemStats() {
        log.info("GET /api/system/stats - Récupération des statistiques système");
        
        try {
            Map<String, Object> stats = new HashMap<>();
            stats.put("uptime", System.currentTimeMillis());
            stats.put("timestamp", LocalDateTime.now().toString());
            stats.put("totalMemory", Runtime.getRuntime().totalMemory());
            stats.put("freeMemory", Runtime.getRuntime().freeMemory());
            stats.put("maxMemory", Runtime.getRuntime().maxMemory());
            stats.put("availableProcessors", Runtime.getRuntime().availableProcessors());
            
            return ResponseEntity.ok(stats);
        } catch (Exception e) {
            log.error("Erreur lors de la récupération des statistiques système", e);
            return ResponseEntity.internalServerError().build();
        }
    }
}

