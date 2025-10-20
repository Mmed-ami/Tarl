package com.tarl.aiservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;
import java.util.Map;

/**
 * DTO contenant les features d'un élève pour le clustering
 * Vecteur de 8 dimensions utilisé pour K-Means
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class StudentFeatureDTO {
    
    private Long studentId;
    private String studentName;
    
    // Score global
    private Double scoreGlobal;
    
    // Taux d'erreur par objectif (en %)
    private Double errorRateObjective1;
    private Double errorRateObjective2;
    private Double errorRateObjective3;
    private Double errorRateObjective4;
    private Double errorRateObjective5;
    private Double errorRateObjective6;
    private Double errorRateObjective7;
    private Double errorRateObjective8;
    private Double errorRateObjective9;
    private Double errorRateObjective10;
    
    // Temps moyen par question (en secondes)
    private Double averageTimeSeconds;
    
    // Difficulté maximale maîtrisée
    private String maxDifficultyMastered;  // "easy", "medium", "hard", "none"
    
    // Données supplémentaires (optionnelles)
    private Map<String, Double> errorRatesByObjective;
    private List<String> errorTypes;
    private Integer totalQuestions;
    private Integer totalErrors;
}

