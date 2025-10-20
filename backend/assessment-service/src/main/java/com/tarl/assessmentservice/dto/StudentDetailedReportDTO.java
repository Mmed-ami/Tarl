package com.tarl.assessmentservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.util.List;

/**
 * DTO pour le rapport détaillé d'un élève
 * Inclut toutes les informations pour le rapport PDF
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class StudentDetailedReportDTO {
    
    // Informations élève
    private Long studentId;
    private String studentName;
    private String studentFirstName;
    private String studentLastName;
    private String classLevel;
    
    // Informations test
    private Long testId;
    private String testName;
    private String subject;
    private String level;
    private String testDate;
    
    // Performance
    private Double scoreGlobal;
    private Integer correctAnswers;
    private Integer totalQuestions;
    private Integer totalErrors;
    private String recommendedLevel;
    
    // Objectifs
    private List<String> objectifsMaitrises;
    private List<String> objectifsARenforcer;
    
    // Détails supplémentaires
    private Double scoreFacile;
    private Double scoreMoyenne;
    private Double scoreDifficile;
    private Integer totalTimeSeconds;
    private Double avgTimePerQuestion;
    
    // Recommandations
    private String recommendation;
    private String parcoursSuggere;
}

