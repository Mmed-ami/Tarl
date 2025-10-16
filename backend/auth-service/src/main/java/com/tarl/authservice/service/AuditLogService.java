package com.tarl.authservice.service;

import com.tarl.authservice.entity.AuditLog;
import com.tarl.authservice.repository.AuditLogRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.fasterxml.jackson.databind.ObjectMapper;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Service pour gérer les logs d'audit
 */
@Service
public class AuditLogService {

    @Autowired
    private AuditLogRepository auditLogRepository;

    @Autowired
    private ObjectMapper objectMapper;

    /**
     * Créer un log d'audit
     */
    public AuditLog createLog(
            String action,
            String entityType,
            Long entityId,
            Long userId,
            String userEmail,
            String ipAddress,
            Map<String, Object> details
    ) {
        try {
            AuditLog log = new AuditLog.Builder(action, entityType)
                    .entityId(entityId)
                    .userId(userId)
                    .userEmail(userEmail)
                    .ipAddress(ipAddress)
                    .details(objectMapper.writeValueAsString(details))
                    .build();

            return auditLogRepository.save(log);
        } catch (Exception e) {
            // Log l'erreur mais ne pas échouer l'opération principale
            System.err.println("Erreur lors de la création du log d'audit: " + e.getMessage());
            return null;
        }
    }

    /**
     * Logger une création
     */
    public void logCreate(String entityType, Long entityId, String entityName, Long userId, String userEmail, String ip) {
        Map<String, Object> details = new HashMap<>();
        details.put("entityName", entityName);
        details.put("message", "Création de " + entityType + ": " + entityName);
        
        createLog("CREATE", entityType, entityId, userId, userEmail, ip, details);
    }

    /**
     * Logger une modification
     */
    public void logUpdate(String entityType, Long entityId, String entityName, Map<String, Object> changes, Long userId, String userEmail, String ip) {
        Map<String, Object> details = new HashMap<>();
        details.put("entityName", entityName);
        details.put("changes", changes);
        details.put("message", "Modification de " + entityType + ": " + entityName);
        
        createLog("UPDATE", entityType, entityId, userId, userEmail, ip, details);
    }

    /**
     * Logger une suppression
     */
    public void logDelete(String entityType, Long entityId, String entityName, Long userId, String userEmail, String ip) {
        Map<String, Object> details = new HashMap<>();
        details.put("entityName", entityName);
        details.put("message", "Suppression de " + entityType + ": " + entityName);
        
        createLog("DELETE", entityType, entityId, userId, userEmail, ip, details);
    }

    /**
     * Logger une connexion
     */
    public void logLogin(String userEmail, String ip, boolean success) {
        try {
            Map<String, Object> details = new HashMap<>();
            details.put("message", success ? "Connexion réussie" : "Tentative de connexion échouée");
            
            AuditLog log = new AuditLog.Builder("LOGIN", "USER")
                    .userEmail(userEmail)
                    .ipAddress(ip)
                    .success(success)
                    .details(detailsToJson(details))
                    .build();

            auditLogRepository.save(log);
        } catch (Exception e) {
            // Log l'erreur mais ne pas échouer l'opération principale
            System.err.println("Erreur lors de l'enregistrement du log de connexion: " + e.getMessage());
        }
    }

    /**
     * Logger une déconnexion
     */
    public void logLogout(String userEmail, Long userId, String ip) {
        Map<String, Object> details = new HashMap<>();
        details.put("message", "Déconnexion de l'utilisateur");
        
        createLog("LOGOUT", "USER", null, userId, userEmail, ip, details);
    }

    /**
     * Logger un export
     */
    public void logExport(String entityType, int count, String format, Long userId, String userEmail, String ip) {
        Map<String, Object> details = new HashMap<>();
        details.put("count", count);
        details.put("format", format);
        details.put("message", "Export de " + count + " " + entityType + " au format " + format);
        
        createLog("EXPORT", entityType, null, userId, userEmail, ip, details);
    }

    /**
     * Logger un import
     */
    public void logImport(String entityType, int count, String source, Long userId, String userEmail, String ip) {
        Map<String, Object> details = new HashMap<>();
        details.put("count", count);
        details.put("source", source);
        details.put("message", "Import de " + count + " " + entityType + " depuis " + source);
        
        createLog("IMPORT", entityType, null, userId, userEmail, ip, details);
    }

    /**
     * Logger une action en lot
     */
    public void logBulkAction(String action, String entityType, List<Long> entityIds, Long userId, String userEmail, String ip) {
        Map<String, Object> details = new HashMap<>();
        details.put("count", entityIds.size());
        details.put("entityIds", entityIds);
        details.put("message", "Action en lot: " + action + " sur " + entityIds.size() + " " + entityType);
        
        createLog(action, entityType, null, userId, userEmail, ip, details);
    }

    /**
     * Helper pour convertir les détails en JSON
     */
    private String detailsToJson(Map<String, Object> details) {
        try {
            return objectMapper.writeValueAsString(details);
        } catch (Exception e) {
            return "{}";
        }
    }

    /**
     * Nettoyer les logs anciens (à appeler périodiquement)
     */
    public void cleanupOldLogs(int daysToKeep) {
        LocalDateTime cutoffDate = LocalDateTime.now().minusDays(daysToKeep);
        auditLogRepository.deleteOldLogs(cutoffDate);
    }
}

