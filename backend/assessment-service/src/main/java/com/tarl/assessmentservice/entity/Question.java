package com.tarl.assessmentservice.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.time.LocalDateTime;

/**
 * Entité représentant une question d'un objectif
 * Chaque objectif contient 3 questions (facile, moyenne, difficile)
 */
@Entity
@Table(name = "questions")
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class Question {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "objective_id", nullable = false)
    private Objective objective;
    
    @Column(name = "question_text", nullable = false, columnDefinition = "TEXT")
    private String questionText;
    
    @Column(name = "question_text_ar", columnDefinition = "TEXT")
    private String questionTextAr; // Question en arabe
    
    @Column(name = "question_type", nullable = false, length = 50)
    private String questionType; // MULTIPLE_CHOICE, TRUE_FALSE, SHORT_ANSWER, CALCULATION
    
    @Column(name = "difficulty_level", nullable = false, length = 20)
    private String difficultyLevel; // FACILE, MOYENNE, DIFFICILE
    
    @Column(name = "difficulty_order", nullable = false)
    private Integer difficultyOrder; // 1=Facile, 2=Moyenne, 3=Difficile
    
    @Column(name = "correct_answer", nullable = false, columnDefinition = "TEXT")
    private String correctAnswer;
    
    @Column(name = "option_a", columnDefinition = "TEXT")
    private String optionA;
    
    @Column(name = "option_b", columnDefinition = "TEXT")
    private String optionB;
    
    @Column(name = "option_c", columnDefinition = "TEXT")
    private String optionC;
    
    @Column(name = "option_d", columnDefinition = "TEXT")
    private String optionD;
    
    @Column(name = "explanation", columnDefinition = "TEXT")
    private String explanation; // Explication de la réponse
    
    @Column(name = "explanation_ar", columnDefinition = "TEXT")
    private String explanationAr; // Explication en arabe
    
    @Column(name = "points", nullable = false)
    @Builder.Default
    private Double points = 1.0;
    
    @Column(name = "time_limit_seconds")
    private Integer timeLimitSeconds;
    
    @Column(name = "image_url", length = 500)
    private String imageUrl; // URL d'une image si nécessaire
    
    @Column(name = "is_active", nullable = false)
    @Builder.Default
    private Boolean isActive = true;
    
    @Column(name = "created_at", nullable = false)
    @Builder.Default
    private LocalDateTime createdAt = LocalDateTime.now();
    
    @Column(name = "updated_at")
    private LocalDateTime updatedAt;
    
    @PreUpdate
    protected void onUpdate() {
        this.updatedAt = LocalDateTime.now();
    }
}

