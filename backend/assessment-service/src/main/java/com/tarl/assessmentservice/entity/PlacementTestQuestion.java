package com.tarl.assessmentservice.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "placement_test_questions")
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PlacementTestQuestion {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "test_id")
    private Long testId;
    
    @Column(name = "question_text", columnDefinition = "TEXT")
    private String questionText;
    
    @Column(name = "correct_answer")
    private String correctAnswer;
    
    @Column(name = "difficulty")
    private String difficulty;
    
    @Column(name = "objective_code")
    private String objectiveCode;
    
    @Column(name = "objective_id")
    private Long objectiveId;
    
    @Column(name = "question_type")
    private String questionType;
    
    @Column(name = "error_type")
    private String errorType;
    
    @Column(name = "difficulty_level")
    private String difficultyLevel;
    
    @Column(name = "points")
    private Double points;
    
    @Column(name = "question_order")
    private Integer questionOrder;
}

