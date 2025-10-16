package com.tarl.authservice.controller;

import com.tarl.authservice.entity.AuditLog;
import com.tarl.authservice.repository.AuditLogRepository;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Contrôleur pour les logs d'audit
 */
@RestController
@RequestMapping("/api/audit-logs")
public class AuditLogController {

    @Autowired
    private AuditLogRepository auditLogRepository;

    /**
     * Créer un nouveau log d'audit
     */
    @PostMapping
    public ResponseEntity<?> createLog(
            @RequestBody AuditLog log,
            HttpServletRequest request
    ) {
        try {
            // Ajouter l'IP si non fournie
            if (log.getIpAddress() == null) {
                log.setIpAddress(getClientIP(request));
            }

            // Ajouter le timestamp si non fourni
            if (log.getTimestamp() == null) {
                log.setTimestamp(LocalDateTime.now());
            }

            AuditLog savedLog = auditLogRepository.save(log);
            return ResponseEntity.ok(savedLog);
        } catch (Exception e) {
            Map<String, String> error = new HashMap<>();
            error.put("error", "Erreur lors de la création du log: " + e.getMessage());
            return ResponseEntity.badRequest().body(error);
        }
    }

    /**
     * Récupérer les logs avec filtres
     */
    @GetMapping
    public ResponseEntity<?> getLogs(
            @RequestParam(required = false) String action,
            @RequestParam(required = false) String entityType,
            @RequestParam(required = false) Long userId,
            @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime startDate,
            @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime endDate,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "50") int size
    ) {
        try {
            Pageable pageable = PageRequest.of(page, size, Sort.by(Sort.Direction.DESC, "timestamp"));
            
            Page<AuditLog> logs;
            
            if (action != null || entityType != null || userId != null || startDate != null || endDate != null) {
                logs = auditLogRepository.findByFilters(action, entityType, userId, startDate, endDate, pageable);
            } else {
                logs = auditLogRepository.findAll(pageable);
            }

            Map<String, Object> response = new HashMap<>();
            response.put("content", logs.getContent());
            response.put("totalElements", logs.getTotalElements());
            response.put("totalPages", logs.getTotalPages());
            response.put("currentPage", logs.getNumber());
            response.put("pageSize", logs.getSize());

            return ResponseEntity.ok(response);
        } catch (Exception e) {
            Map<String, String> error = new HashMap<>();
            error.put("error", "Erreur lors de la récupération des logs: " + e.getMessage());
            return ResponseEntity.badRequest().body(error);
        }
    }

    /**
     * Récupérer les logs récents
     */
    @GetMapping("/recent")
    public ResponseEntity<?> getRecentLogs(
            @RequestParam(defaultValue = "50") int limit
    ) {
        try {
            Pageable pageable = PageRequest.of(0, limit, Sort.by(Sort.Direction.DESC, "timestamp"));
            Page<AuditLog> logs = auditLogRepository.findAll(pageable);
            return ResponseEntity.ok(logs.getContent());
        } catch (Exception e) {
            Map<String, String> error = new HashMap<>();
            error.put("error", "Erreur lors de la récupération des logs récents: " + e.getMessage());
            return ResponseEntity.badRequest().body(error);
        }
    }

    /**
     * Statistiques des logs
     */
    @GetMapping("/stats")
    public ResponseEntity<?> getStats() {
        try {
            Map<String, Object> stats = new HashMap<>();
            
            // Total des logs
            stats.put("total", auditLogRepository.count());
            
            // Par action
            List<Object[]> byAction = auditLogRepository.getActionStatistics();
            Map<String, Long> actionStats = new HashMap<>();
            for (Object[] row : byAction) {
                actionStats.put((String) row[0], (Long) row[1]);
            }
            stats.put("byAction", actionStats);
            
            // Par type d'entité
            List<Object[]> byEntityType = auditLogRepository.getEntityTypeStatistics();
            Map<String, Long> entityStats = new HashMap<>();
            for (Object[] row : byEntityType) {
                entityStats.put((String) row[0], (Long) row[1]);
            }
            stats.put("byEntityType", entityStats);

            return ResponseEntity.ok(stats);
        } catch (Exception e) {
            Map<String, String> error = new HashMap<>();
            error.put("error", "Erreur lors du calcul des statistiques: " + e.getMessage());
            return ResponseEntity.badRequest().body(error);
        }
    }

    /**
     * Nettoyer les anciens logs (>90 jours)
     */
    @DeleteMapping("/cleanup")
    public ResponseEntity<?> cleanupOldLogs() {
        try {
            LocalDateTime cutoffDate = LocalDateTime.now().minusDays(90);
            auditLogRepository.deleteOldLogs(cutoffDate);
            
            Map<String, String> response = new HashMap<>();
            response.put("message", "Logs de plus de 90 jours supprimés avec succès");
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            Map<String, String> error = new HashMap<>();
            error.put("error", "Erreur lors du nettoyage: " + e.getMessage());
            return ResponseEntity.badRequest().body(error);
        }
    }

    /**
     * Récupérer l'IP du client
     */
    private String getClientIP(HttpServletRequest request) {
        String xfHeader = request.getHeader("X-Forwarded-For");
        if (xfHeader == null) {
            return request.getRemoteAddr();
        }
        return xfHeader.split(",")[0];
    }
}

