package com.tarl.assessmentservice.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.time.LocalDateTime;

/**
 * Entité représentant les détails d'une réponse d'élève
 * Utilisée pour l'analyse détaillée et le clustering
 */
@Entity
@Table(name = "student_answer_details")
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class StudentAnswerDetail {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "student_id", nullable = false)
    private Long studentId;
    
    @Column(name = "test_id", nullable = false)
    private Long testId;
    
    @Column(name = "question_id", nullable = false)
    private Long questionId;
    
    @Column(name = "objective_id")
    private Long objectiveId;
    
    @Column(name = "objective_code", length = 50)
    private String objectiveCode;
    
    @Column(name = "question_text", columnDefinition = "TEXT")
    private String questionText;
    
    @Column(name = "student_answer", columnDefinition = "TEXT")
    private String studentAnswer;
    
    @Column(name = "correct_answer", columnDefinition = "TEXT")
    private String correctAnswer;
    
    @Column(name = "is_correct", nullable = false)
    private Boolean isCorrect;
    
    @Column(name = "error_type", length = 100)
    private String errorType;
    
    @Column(name = "error_analysis", columnDefinition = "TEXT")
    private String errorAnalysis;
    
    @Column(name = "difficulty_level", length = 20)
    private String difficultyLevel;
    
    @Column(name = "time_spent_seconds")
    @Builder.Default
    private Integer timeSpentSeconds = 0;
    
    @Column(name = "points_earned")
    private Double pointsEarned;
    
    @Column(name = "max_points")
    private Double maxPoints;
    
    @Column(name = "created_at", nullable = false)
    @Builder.Default
    private LocalDateTime createdAt = LocalDateTime.now();
    
    // Méthodes utilitaires
    public Boolean getIsCorrect() {
        return Boolean.TRUE.equals(this.isCorrect);
    }
    
    public String getObjectiveCode() {
        return objectiveCode != null ? objectiveCode : "";
    }
    
    public String getErrorType() {
        return errorType != null ? errorType : "";
    }
    
    public String getDifficultyLevel() {
        return difficultyLevel != null ? difficultyLevel : "";
    }
    
    public Integer getTimeSpentSeconds() {
        return timeSpentSeconds != null ? timeSpentSeconds : 0;
    }
}

