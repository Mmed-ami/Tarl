package com.tarl.aiservice.entity;

import jakarta.persistence.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

/**
 * Entité représentant un parcours d'apprentissage personnalisé pour un étudiant
 */
@Entity
@Table(name = "learning_paths")
public class LearningPath {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "user_id", nullable = false)
    private Long userId;
    
    @Column(name = "student_id")
    private Long studentId;
    
    @Column(nullable = false, length = 100)
    private String subject;
    
    @Column(name = "current_level", length = 50)
    private String currentLevel;
    
    @Column(name = "target_level", length = 50)
    private String targetLevel;
    
    @Column(name = "progress_percentage")
    private Double progressPercentage = 0.0;
    
    @Column(length = 20)
    private String status = "ACTIVE"; // ACTIVE, COMPLETED, PAUSED
    
    @Column(name = "created_at")
    private LocalDateTime createdAt;
    
    @Column(name = "updated_at")
    private LocalDateTime updatedAt;
    
    @Column(name = "completed_at")
    private LocalDateTime completedAt;
    
    @OneToMany(mappedBy = "learningPath", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<PathStep> steps = new ArrayList<>();
    
    @PrePersist
    protected void onCreate() {
        createdAt = LocalDateTime.now();
        updatedAt = LocalDateTime.now();
    }
    
    @PreUpdate
    protected void onUpdate() {
        updatedAt = LocalDateTime.now();
    }
    
    // Constructeurs
    public LearningPath() {
    }
    
    public LearningPath(Long userId, Long studentId, String subject, String currentLevel, String targetLevel) {
        this.userId = userId;
        this.studentId = studentId;
        this.subject = subject;
        this.currentLevel = currentLevel;
        this.targetLevel = targetLevel;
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
    
    public List<PathStep> getSteps() {
        return steps;
    }
    
    public void setSteps(List<PathStep> steps) {
        this.steps = steps;
    }
    
    // Méthodes utilitaires
    public void addStep(PathStep step) {
        steps.add(step);
        step.setLearningPath(this);
    }
    
    public void removeStep(PathStep step) {
        steps.remove(step);
        step.setLearningPath(null);
    }
    
    public void calculateProgress() {
        if (steps.isEmpty()) {
            this.progressPercentage = 0.0;
            return;
        }
        
        long completedSteps = steps.stream()
            .filter(step -> "COMPLETED".equals(step.getStatus()))
            .count();
        
        this.progressPercentage = (completedSteps * 100.0) / steps.size();
        
        if (this.progressPercentage >= 100.0) {
            this.status = "COMPLETED";
            this.completedAt = LocalDateTime.now();
        }
    }
}

