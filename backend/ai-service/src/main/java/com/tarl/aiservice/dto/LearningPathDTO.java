package com.tarl.aiservice.dto;

import java.time.LocalDateTime;
import java.util.List;

/**
 * DTO pour représenter un parcours d'apprentissage dans les réponses API
 */
public class LearningPathDTO {
    
    private Long id;
    private Long userId;
    private Long studentId;
    private String subject;
    private String currentLevel;
    private String targetLevel;
    private Double progressPercentage;
    private String status;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
    private LocalDateTime completedAt;
    private List<PathStepDTO> steps;
    private Integer totalSteps;
    private Integer completedSteps;
    private Double averageScore;
    
    // Constructeurs
    public LearningPathDTO() {
    }
    
    // Getters et Setters
    public Long getId() {
        return id;
    }
    
    public void setId(Long id) {
        this.id = id;
    }
    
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
    
    public Double getProgressPercentage() {
        return progressPercentage;
    }
    
    public void setProgressPercentage(Double progressPercentage) {
        this.progressPercentage = progressPercentage;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    public LocalDateTime getCreatedAt() {
        return createdAt;
    }
    
    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }
    
    public LocalDateTime getUpdatedAt() {
        return updatedAt;
    }
    
    public void setUpdatedAt(LocalDateTime updatedAt) {
        this.updatedAt = updatedAt;
    }
    
    public LocalDateTime getCompletedAt() {
        return completedAt;
    }
    
    public void setCompletedAt(LocalDateTime completedAt) {
        this.completedAt = completedAt;
    }
    
    public List<PathStepDTO> getSteps() {
        return steps;
    }
    
    public void setSteps(List<PathStepDTO> steps) {
        this.steps = steps;
    }
    
    public Integer getTotalSteps() {
        return totalSteps;
    }
    
    public void setTotalSteps(Integer totalSteps) {
        this.totalSteps = totalSteps;
    }
    
    public Integer getCompletedSteps() {
        return completedSteps;
    }
    
    public void setCompletedSteps(Integer completedSteps) {
        this.completedSteps = completedSteps;
    }
    
    public Double getAverageScore() {
        return averageScore;
    }
    
    public void setAverageScore(Double averageScore) {
        this.averageScore = averageScore;
    }
}

