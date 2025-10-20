package com.tarl.assessmentservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO pour soumettre une réponse à une question
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AnswerSubmissionDTO {
    private Long sessionId;
    private Long questionId;
    private String answer; // Réponse de l'élève
    private Integer timeSpentSeconds; // Temps passé sur la question
}

