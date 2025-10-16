package com.tarl.assessmentservice.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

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
    
    @Column(name = "test_id")
    private Long testId;
    
    @Column(name = "student_id")
    private Long studentId;
    
    @Column(name = "question_id")
    private Long questionId;
    
    @Column(name = "objective_id")
    private Long objectiveId;
    
    @Column(name = "objective_code")
    private String objectiveCode;
    
    @Column(name = "question_text", columnDefinition = "TEXT")
    private String questionText;
    
    @Column(name = "student_answer")
    private String studentAnswer;
    
    @Column(name = "correct_answer")
    private String correctAnswer;
    
    @Column(name = "is_correct")
    private Boolean isCorrect;
    
    @Column(name = "error_type")
    private String errorType;
    
    @Column(name = "error_analysis", columnDefinition = "TEXT")
    private String errorAnalysis;
    
    @Column(name = "difficulty_level")
    private String difficultyLevel;
    
    @Column(name = "time_spent_seconds")
    private Integer timeSpentSeconds;
    
    @Column(name = "points_earned")
    private Double pointsEarned;
    
    @Column(name = "max_points")
    private Double maxPoints;
    
    @Column(name = "created_at")
    private LocalDateTime createdAt;
}

