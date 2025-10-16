package com.tarl.authservice.dto;

/**
 * DTO pour la requête de mise à jour du niveau d'un élève
 */
public class UpdateLevelRequest {
    private String level; // Nouveau niveau : Débutant, Intermédiaire, Avancé
    private String reason; // Raison du changement
    private String updatedBy; // Qui fait la modification (teacher, admin, system)

    // Constructeurs
    public UpdateLevelRequest() {}

    public UpdateLevelRequest(String level, String reason, String updatedBy) {
        this.level = level;
        this.reason = reason;
        this.updatedBy = updatedBy;
    }

    // Getters et Setters
    public String getLevel() {
        return level;
    }

    public void setLevel(String level) {
        this.level = level;
    }

    public String getReason() {
        return reason;
    }

    public void setReason(String reason) {
        this.reason = reason;
    }

    public String getUpdatedBy() {
        return updatedBy;
    }

    public void setUpdatedBy(String updatedBy) {
        this.updatedBy = updatedBy;
    }
}

