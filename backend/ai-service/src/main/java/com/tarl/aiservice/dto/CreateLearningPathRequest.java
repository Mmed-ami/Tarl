package com.tarl.aiservice.dto;

/**
 * DTO pour créer un nouveau parcours d'apprentissage
 */
public class CreateLearningPathRequest {
    
    private Long userId;
    private Long studentId;
    private String subject;
    private String currentLevel;
    private String targetLevel;
    
    // Constructeurs
    public CreateLearningPathRequest() {
    }
    
    public CreateLearningPathRequest(Long userId, Long studentId, String subject, String currentLevel, String targetLevel) {
        this.userId = userId;
        this.studentId = studentId;
        this.subject = subject;
        this.currentLevel = currentLevel;
        this.targetLevel = targetLevel;
    }
    
    // Getters et Setters
    public Long getUserId() {
        return userId;
    }
    
    public void setUserId(Long userId) {
        this.userId = userId;
    }
    
    public Long getStudentId() {
        return studentId;
    }
    
    public void setStudentId(Long studentId) {
        this.studentId = studentId;
    }
    
    public String getSubject() {
        return subject;
    }
    
    public void setSubject(String subject) {
        this.subject = subject;
    }
    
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
}

