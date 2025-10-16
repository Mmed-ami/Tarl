package com.tarl.authservice.dto;

/**
 * DTO pour le résumé d'un élève (utilisé dans le dashboard enseignant)
 */
public class StudentSummaryDto {
    private Long id;
    private String name;
    private String email;
    private String className;
    private String classLevel;
    private String currentLevel; // Niveau TARL : Débutant, Intermédiaire, Avancé
    private Double progress;
    private Boolean needsAttention;
    private String lastActivity;

    // Constructeurs
    public StudentSummaryDto() {}

    public StudentSummaryDto(Long id, String name, String email, String className, 
                            String classLevel, String currentLevel, Double progress) {
        this.id = id;
        this.name = name;
        this.email = email;
        this.className = className;
        this.classLevel = classLevel;
        this.currentLevel = currentLevel;
        this.progress = progress;
        this.needsAttention = progress != null && progress < 50.0;
    }

    // Getters et Setters
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getClassName() {
        return className;
    }

    public void setClassName(String className) {
        this.className = className;
    }

    public String getClassLevel() {
        return classLevel;
    }

    public void setClassLevel(String classLevel) {
        this.classLevel = classLevel;
    }

    public String getCurrentLevel() {
        return currentLevel;
    }

    public void setCurrentLevel(String currentLevel) {
        this.currentLevel = currentLevel;
    }

    public Double getProgress() {
        return progress;
    }

    public void setProgress(Double progress) {
        this.progress = progress;
        // Mettre à jour automatiquement needsAttention
        this.needsAttention = progress != null && progress < 50.0;
    }

    public Boolean getNeedsAttention() {
        return needsAttention;
    }

    public void setNeedsAttention(Boolean needsAttention) {
        this.needsAttention = needsAttention;
    }

    public String getLastActivity() {
        return lastActivity;
    }

    public void setLastActivity(String lastActivity) {
        this.lastActivity = lastActivity;
    }
}

