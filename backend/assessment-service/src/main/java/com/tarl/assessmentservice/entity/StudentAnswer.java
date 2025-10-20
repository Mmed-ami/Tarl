package com.tarl.assessmentservice.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.time.LocalDateTime;

/**
 * Entité représentant une réponse d'élève à une question
 * Permet le suivi détaillé des réponses pendant un test
 */
@Entity
@Table(name = "student_answers")
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class StudentAnswer {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "session_id", nullable = false)
    private TestSession session;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "question_id", nullable = false)
    private Question question;
    
    @Column(name = "student_id", nullable = false)
    private Long studentId;
    
    @Column(name = "student_answer", columnDefinition = "TEXT")
    private String studentAnswer; // Réponse donnée par l'élève
    
    @Column(name = "is_correct", nullable = false)
    private Boolean isCorrect;
    
    @Column(name = "time_spent_seconds")
    @Builder.Default
    private Integer timeSpentSeconds = 0;
    
    @Column(name = "answered_at", nullable = false)
    @Builder.Default
    private LocalDateTime answeredAt = LocalDateTime.now();
    
    @Column(name = "created_at", nullable = false)
    @Builder.Default
    private LocalDateTime createdAt = LocalDateTime.now();
    
    // Méthodes utilitaires
    public boolean isCorrect() {
        return Boolean.TRUE.equals(this.isCorrect);
    }
    
    public String getQuestionDifficulty() {
        return question != null ? question.getDifficultyLevel() : null;
    }
    
    public Long getObjectiveId() {
        return question != null && question.getObjective() != null 
            ? question.getObjective().getId() 
            : null;
    }
    
    public Integer getObjectiveNumber() {
        return question != null && question.getObjective() != null 
            ? question.getObjective().getObjectiveNumber() 
            : null;
    }
}

