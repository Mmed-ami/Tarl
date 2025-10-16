package com.tarl.aiservice.dto;

/**
 * DTO pour mettre à jour un parcours d'apprentissage
 */
public class UpdateLearningPathRequest {
    
    private String currentLevel;
    private String targetLevel;
    private String status;
    
    // Constructeurs
    public UpdateLearningPathRequest() {
    }
    
    // Getters et Setters
    public String getCurrentLevel() {
        return currentLevel;
    }
    
    public void setCurrentLevel(String currentLevel) {
        this.currentLevel = currentLevel;
    }
    
    public String getTargetLevel() {
        return targetLevel;
    }
    
    public void setTargetLevel(String targetLevel) {
        this.targetLevel = targetLevel;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
}

