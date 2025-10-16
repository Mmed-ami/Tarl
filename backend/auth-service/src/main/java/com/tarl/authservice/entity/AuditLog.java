package com.tarl.authservice.entity;

import jakarta.persistence.*;
import java.time.LocalDateTime;

/**
 * Entité pour les logs d'audit
 * Enregistre toutes les actions importantes pour la traçabilité
 */
@Entity
@Table(name = "audit_logs", indexes = {
    @Index(name = "idx_action", columnList = "action"),
    @Index(name = "idx_entity_type", columnList = "entity_type"),
    @Index(name = "idx_user_id", columnList = "user_id"),
    @Index(name = "idx_timestamp", columnList = "timestamp")
})
public class AuditLog {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "action", nullable = false, length = 50)
    private String action; // CREATE, UPDATE, DELETE, LOGIN, LOGOUT, EXPORT, IMPORT

    @Column(name = "entity_type", nullable = false, length = 50)
    private String entityType; // USER, STUDENT, TEACHER, ADMIN, ASSESSMENT, CONTENT

    @Column(name = "entity_id")
    private Long entityId;

    @Column(name = "user_id")
    private Long userId;

    @Column(name = "user_email", length = 255)
    private String userEmail;

    @Column(name = "details", columnDefinition = "TEXT")
    private String details; // JSON avec les détails de l'action

    @Column(name = "ip_address", length = 45)
    private String ipAddress;

    @Column(name = "timestamp", nullable = false)
    private LocalDateTime timestamp;

    @Column(name = "success")
    private Boolean success;

    @Column(name = "error_message", columnDefinition = "TEXT")
    private String errorMessage;

    // Constructeurs
    public AuditLog() {
        this.timestamp = LocalDateTime.now();
        this.success = true;
    }

    public AuditLog(String action, String entityType) {
        this();
        this.action = action;
        this.entityType = entityType;
    }

    // Getters et Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getAction() { return action; }
    public void setAction(String action) { this.action = action; }

    public String getEntityType() { return entityType; }
    public void setEntityType(String entityType) { this.entityType = entityType; }

    public Long getEntityId() { return entityId; }
    public void setEntityId(Long entityId) { this.entityId = entityId; }

    public Long getUserId() { return userId; }
    public void setUserId(Long userId) { this.userId = userId; }

    public String getUserEmail() { return userEmail; }
    public void setUserEmail(String userEmail) { this.userEmail = userEmail; }

    public String getDetails() { return details; }
    public void setDetails(String details) { this.details = details; }

    public String getIpAddress() { return ipAddress; }
    public void setIpAddress(String ipAddress) { this.ipAddress = ipAddress; }

    public LocalDateTime getTimestamp() { return timestamp; }
    public void setTimestamp(LocalDateTime timestamp) { this.timestamp = timestamp; }

    public Boolean getSuccess() { return success; }
    public void setSuccess(Boolean success) { this.success = success; }

    public String getErrorMessage() { return errorMessage; }
    public void setErrorMessage(String errorMessage) { this.errorMessage = errorMessage; }

    // Builder pattern pour faciliter la création
    public static class Builder {
        private AuditLog log;

        public Builder(String action, String entityType) {
            log = new AuditLog(action, entityType);
        }

        public Builder entityId(Long entityId) {
            log.setEntityId(entityId);
            return this;
        }

        public Builder userId(Long userId) {
            log.setUserId(userId);
            return this;
        }

        public Builder userEmail(String userEmail) {
            log.setUserEmail(userEmail);
            return this;
        }

        public Builder details(String details) {
            log.setDetails(details);
            return this;
        }

        public Builder ipAddress(String ipAddress) {
            log.setIpAddress(ipAddress);
            return this;
        }

        public Builder success(Boolean success) {
            log.setSuccess(success);
            return this;
        }

        public Builder errorMessage(String errorMessage) {
            log.setErrorMessage(errorMessage);
            return this;
        }

        public AuditLog build() {
            return log;
        }
    }

    @Override
    public String toString() {
        return "AuditLog{" +
                "id=" + id +
                ", action='" + action + '\'' +
                ", entityType='" + entityType + '\'' +
                ", entityId=" + entityId +
                ", userId=" + userId +
                ", userEmail='" + userEmail + '\'' +
                ", timestamp=" + timestamp +
                ", success=" + success +
                '}';
    }
}

