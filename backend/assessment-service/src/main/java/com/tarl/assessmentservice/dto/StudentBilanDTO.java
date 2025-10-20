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
public class StudentBilanDTO {
    private Long id;
    private Long studentId;
    private Long sessionId;
    private Long testId;
    private String subject;
    private String level;
    private Double scoreGlobal;
    private Integer totalQuestions;
    private Integer correctAnswers;
    private Integer totalErrors;
    private Double scoreFacile;
    private Double scoreMoyenne;
    private Double scoreDifficile;
    private Map<String, Integer> errorsByObjective;
    private Map<String, Object> performanceParObjectif;
    private Integer totalTimeSeconds;
    private Double averageTimePerQuestion;
    private LocalDateTime testDate;
    private LocalDateTime completedAt;
}
