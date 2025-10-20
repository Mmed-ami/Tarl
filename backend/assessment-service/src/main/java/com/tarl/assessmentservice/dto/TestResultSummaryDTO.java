package com.tarl.assessmentservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

/**
 * DTO complet pour les résultats de tests
 * Inclut toutes les données de la table test_results (fusion test_results + bilan_results)
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TestResultSummaryDTO {
    
    // ========== IDENTIFIANTS ==========
    private Long id;
    private Long testId;
    private Long studentId;
    private String subject;
    private String level;
    
    // ========== SCORES GLOBAUX ==========
    private Double scoreGlobal;
    private Double pourcentageReussite; // Alias de scoreGlobal pour compatibilité
    private Integer totalQuestions;
    private Integer correctAnswers;
    private Integer totalErrors;
    
    // ========== SCORES PAR DIFFICULTÉ ==========
    private Double scoreFacile; // Remplacé scoreEasy par scoreFacile pour correspondre au frontend
    private Double scoreMoyenne; // Remplacé scoreMedium par scoreMoyenne
    private Double scoreDifficile; // Remplacé scoreHard par scoreDifficile
    
    // Compteurs détaillés par difficulté
    private Integer nombreFacilesCorrectes;
    private Integer nombreMoyennesCorrectes;
    private Integer nombreDifficilesCorrectes;
    private Integer totalFaciles;
    private Integer totalMoyennes;
    private Integer totalDifficiles;
    
    // ========== ERREURS (JSONB) ==========
    private List<Map<String, Object>> questionsAvecErreurs; // JSON parsé en Liste de Maps
    private Map<String, Integer> errorsByObjective; // {"obj1": 2, "obj2": 1}
    private String dominantErrorType;
    
    // ========== OBJECTIFS PÉDAGOGIQUES (JSONB) ==========
    private Map<String, Map<String, Object>> performanceParObjectif; // {"obj1": {"correct": 2, "total": 3, "score": 66.7}}
    private List<String> objectifsMaitrises; // ["NUM_01", "GEO_02"]
    private List<String> objectifsARenforcer; // ["ALG_03"]
    
    // ========== TEMPS ==========
    private Integer totalTimeSeconds;
    private Double averageTimePerQuestion;
    private Map<String, Integer> tempsParDifficulte; // {"facile": 45, "moyenne": 67, "difficile": 89}
    
    // ========== RECOMMANDATION ==========
    private String recommendedLevel;
    
    // ========== MÉTADONNÉES ==========
    private LocalDateTime testDate;
    private LocalDateTime completedAt;
    private Boolean completed;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
    
    // ========== DÉTAILS SUPPLÉMENTAIRES ==========
    private Map<String, Double> errorRatesByObjective; // Taux d'erreur par objectif (optionnel)
    private List<com.tarl.assessmentservice.entity.StudentAnswerDetail> answerDetails; // Détails complets des réponses
}

