package com.tarl.aiservice.dto;

/**
 * DTO pour représenter la progression d'un étudiant
 */
public class ProgressDTO {
    
    private Long learningPathId;
    private String subject;
    private Double progressPercentage;
    private Integer totalSteps;
    private Integer completedSteps;
    private Integer inProgressSteps;
    private Integer notStartedSteps;
    private Double averageScore;
    private String currentStepTitle;
    private String status;
    
    // Constructeurs
    public ProgressDTO() {
    }
    
    // Getters et Setters
    public Long getLearningPathId() {
        return learningPathId;
    }
    
    public void setLearningPathId(Long learningPathId) {
        this.learningPathId = learningPathId;
    }
    
    public String getSubject() {
        return subject;
    }
    
    public void setSubject(String subject) {
        this.subject = subject;
    }
    
    public Double getProgressPercentage() {
        return progressPercentage;
    }
    
    public void setProgressPercentage(Double progressPercentage) {
        this.progressPercentage = progressPercentage;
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
    
    public Integer getInProgressSteps() {
        return inProgressSteps;
    }
    
    public void setInProgressSteps(Integer inProgressSteps) {
        this.inProgressSteps = inProgressSteps;
    }
    
    public Integer getNotStartedSteps() {
        return notStartedSteps;
    }
    
    public void setNotStartedSteps(Integer notStartedSteps) {
        this.notStartedSteps = notStartedSteps;
    }
    
    public Double getAverageScore() {
        return averageScore;
    }
    
    public void setAverageScore(Double averageScore) {
        this.averageScore = averageScore;
    }
    
    public String getCurrentStepTitle() {
        return currentStepTitle;
    }
    
    public void setCurrentStepTitle(String currentStepTitle) {
        this.currentStepTitle = currentStepTitle;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
}

