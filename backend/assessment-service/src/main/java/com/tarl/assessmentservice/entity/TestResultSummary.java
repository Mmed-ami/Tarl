package com.tarl.assessmentservice.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Entity
@Table(name = "test_result_summaries")
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TestResultSummary {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "test_id")
    private Long testId;
    
    @Column(name = "student_id")
    private Long studentId;
    
    @Column(name = "subject")
    private String subject;
    
    @Column(name = "level")
    private String level;
    
    @Column(name = "score_global")
    private Double scoreGlobal;
    
    @Column(name = "total_questions")
    private Integer totalQuestions;
    
    @Column(name = "correct_answers")
    private Integer correctAnswers;
    
    @Column(name = "score_easy")
    private Double scoreEasy;
    
    @Column(name = "score_medium")
    private Double scoreMedium;
    
    @Column(name = "score_hard")
    private Double scoreHard;
    
    @Column(name = "recommended_level")
    private String recommendedLevel;
    
    @Column(name = "total_time_seconds")
    private Integer totalTimeSeconds;
    
    @Column(name = "average_time_per_question")
    private Double averageTimePerQuestion;
    
    @Column(name = "total_errors")
    private Integer totalErrors;
    
    @Column(name = "errors_by_objective")
    private String errorsByObjective;
    
    @Column(name = "dominant_error_type")
    private String dominantErrorType;
    
    @Column(name = "test_date")
    private LocalDateTime testDate;
    
    @Column(name = "completed")
    private Boolean completed;
    
    @Column(name = "completed_at")
    private LocalDateTime completedAt;
    
    @Column(name = "created_at")
    private LocalDateTime createdAt;
    
    @Column(name = "updated_at")
    private LocalDateTime updatedAt;
}

