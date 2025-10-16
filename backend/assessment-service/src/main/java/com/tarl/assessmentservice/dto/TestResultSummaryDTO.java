package com.tarl.assessmentservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.Map;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TestResultSummaryDTO {
    private Long id;
    private Long testId;
    private Long studentId;
    private String subject;
    private String level;
    private Double scoreGlobal;
    private Integer totalQuestions;
    private Integer correctAnswers;
    private Double scoreEasy;
    private Double scoreMedium;
    private Double scoreHard;
    private Integer totalTimeSeconds;
    private Double averageTimePerQuestion;
    private Integer totalErrors;
    private Map<String, Double> errorRatesByObjective;
    private String errorsByObjective;
    private String dominantErrorType;
    private LocalDateTime testDate;
    private String recommendedLevel;
    private LocalDateTime completedAt;
    private java.util.List<com.tarl.assessmentservice.entity.StudentAnswerDetail> answerDetails;
}

