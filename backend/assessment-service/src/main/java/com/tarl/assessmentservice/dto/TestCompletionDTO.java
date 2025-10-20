package com.tarl.assessmentservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.util.Map;

/**
 * DTO pour les résultats complets d'un test terminé
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TestCompletionDTO {
    private Long sessionId;
    private Long studentId;
    private Long testId;
    private String subject;
    private String level;
    
    // Résultats globaux
    private Double scoreGlobal;
    private Integer totalQuestions;
    private Integer correctAnswers;
    private Integer totalTimeSeconds;
    
    // Résultats par difficulté
    private Double scoreFacile;
    private Double scoreMoyenne;
    private Double scoreDifficile;
    
    // Résultats par objectif
    private Map<Integer, Double> scoresByObjective; // {1: 66.7, 2: 100.0, ...}
    
    // Analyse et recommandation
    private Integer clusterAssigned; // 1, 2, ou 3
    private Integer pathAssigned; // Parcours recommandé (1, 2, ou 3)
    private String pathName;
    private String pathDescription;
    private Double confidenceScore;
    
    // Détails pour l'élève
    private String feedback; // Message de feedback personnalisé
    private Map<Integer, String> weakObjectives; // Objectifs à renforcer
    private Map<Integer, String> strongObjectives; // Objectifs maîtrisés
}

