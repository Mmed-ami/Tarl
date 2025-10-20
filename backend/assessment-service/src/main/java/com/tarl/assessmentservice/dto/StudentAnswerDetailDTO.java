package com.tarl.assessmentservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.time.LocalDateTime;

/**
 * DTO pour transférer les détails des réponses d'un élève
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class StudentAnswerDetailDTO {
    private Long id;
    private Long studentId;
    private Long testId;
    private Long questionId;
    private Long objectiveId;
    private String objectiveCode;
    private String questionText;
    private String studentAnswer;
    private String correctAnswer;
    private Boolean isCorrect;
    private String errorType;
    private String errorAnalysis;
    private String difficultyLevel;
    private Integer timeSpentSeconds;
    private Double pointsEarned;
    private Double maxPoints;
    private LocalDateTime createdAt;
}

