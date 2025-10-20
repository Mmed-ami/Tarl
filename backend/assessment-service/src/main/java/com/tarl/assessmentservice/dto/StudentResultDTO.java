package com.tarl.assessmentservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO pour les résultats d'un élève dans une liste
 * Version simplifiée de TestResultSummaryDTO pour l'affichage liste
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class StudentResultDTO {
    
    private Long id;                  // ID du résultat
    private Long studentId;           // ID de l'élève
    private String studentName;       // Nom complet de l'élève
    private Long testId;              // ID du test
    private String testName;          // Nom du test
    private String subject;           // Matière
    private String level;             // Niveau
    private Double scoreGlobal;       // Score global (%)
    private Integer correctAnswers;   // Nombre de bonnes réponses
    private Integer totalQuestions;   // Total questions (toujours 30)
    private String recommendedLevel;  // Niveau recommandé
    private String testDate;          // Date du test formatée (DD/MM/YYYY HH:mm)
}

