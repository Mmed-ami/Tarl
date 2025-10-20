package com.tarl.assessmentservice.service;

import com.tarl.assessmentservice.dto.ClusteringAnalysisDTO;
import com.tarl.assessmentservice.entity.ClusteringAnalysis;
import com.tarl.assessmentservice.entity.TestResultSummary;
import com.tarl.assessmentservice.repository.ClusteringAnalysisRepository;
import com.tarl.assessmentservice.repository.TestResultSummaryRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.*;
import java.util.stream.Collectors;

/**
 * Service pour l'analyse K-means et l'affectation aux parcours
 */
@Service
@RequiredArgsConstructor
@Slf4j
public class ClusteringService {
    
    private final ClusteringAnalysisRepository clusteringRepository;
    private final TestResultSummaryRepository testResultRepository;
    private final LearningPathService learningPathService;
    
    /**
     * Analyser un résultat de test et affecter l'élève à un parcours
     */
    @Transactional
    public ClusteringAnalysisDTO analyzeAndAssign(Long testResultId) {
        log.info("Analyse K-means pour le résultat de test {}", testResultId);
        
        TestResultSummary testResult = testResultRepository.findById(testResultId)
                .orElseThrow(() -> new RuntimeException("Résultat de test introuvable: " + testResultId));
        
        // Extraire les features
        Map<String, Object> features = extractFeatures(testResult);
        
        // Appliquer l'algorithme K-means
        int cluster = performKMeansClustering(features);
        
        // Calculer le niveau de confiance
        double confidence = calculateConfidence(features, cluster);
        
        // Sauvegarder l'analyse
        ClusteringAnalysis analysis = ClusteringAnalysis.builder()
                .testResult(testResult)
                .studentId(testResult.getStudentId())
                .subject(testResult.getSubject())
                .level(testResult.getLevel())
                .features(features)
                .clusterAssigned(cluster)
                .confidenceScore(confidence)
                .algorithmVersion("kmeans-v1")
                .build();
        
        analysis = clusteringRepository.save(analysis);
        log.info("Analyse sauvegardée: élève {} assigné au cluster {}", testResult.getStudentId(), cluster);
        
        // Affecter l'élève au parcours correspondant
        learningPathService.assignStudentToPath(
                testResult.getStudentId(),
                testResult.getSubject(),
                testResult.getLevel(),
                cluster, // Le cluster correspond directement au numéro de parcours
                testResultId,
                analysis.getId()
        );
        
        return convertToDTO(analysis);
    }
    
    /**
     * Extraire les features d'un résultat de test
     */
    private Map<String, Object> extractFeatures(TestResultSummary testResult) {
        Map<String, Object> features = new HashMap<>();
        
        features.put("score_global", testResult.getScoreGlobal() != null ? testResult.getScoreGlobal() : 0.0);
        features.put("score_facile", testResult.getScoreEasy() != null ? testResult.getScoreEasy() : 0.0);
        features.put("score_moyenne", testResult.getScoreMedium() != null ? testResult.getScoreMedium() : 0.0);
        features.put("score_difficile", testResult.getScoreHard() != null ? testResult.getScoreHard() : 0.0);
        features.put("temps_moyen", testResult.getAverageTimePerQuestion() != null ? testResult.getAverageTimePerQuestion() : 0.0);
        features.put("erreurs_totales", testResult.getTotalErrors() != null ? testResult.getTotalErrors() : 0);
        features.put("total_questions", testResult.getTotalQuestions());
        features.put("correct_answers", testResult.getCorrectAnswers());
        
        return features;
    }
    
    /**
     * Algorithme K-means simplifié pour 3 clusters
     * Basé sur le score global et la distribution des scores par difficulté
     */
    private int performKMeansClustering(Map<String, Object> features) {
        double scoreGlobal = getDoubleValue(features, "score_global");
        double scoreFacile = getDoubleValue(features, "score_facile");
        double scoreMoyenne = getDoubleValue(features, "score_moyenne");
        double scoreDifficile = getDoubleValue(features, "score_difficile");
        
        // Logique de clustering basée sur les seuils
        // Cluster 1 (Renforcement): Score global < 50% OU score facile < 60%
        if (scoreGlobal < 50.0 || scoreFacile < 60.0) {
            return 1;
        }
        
        // Cluster 3 (Maîtrise): Score global >= 80% ET score difficile >= 60%
        if (scoreGlobal >= 80.0 && scoreDifficile >= 60.0) {
            return 3;
        }
        
        // Cluster 2 (Consolidation): Tous les autres cas
        return 2;
    }
    
    /**
     * Calculer le niveau de confiance de l'affectation
     */
    private double calculateConfidence(Map<String, Object> features, int cluster) {
        double scoreGlobal = getDoubleValue(features, "score_global");
        double scoreFacile = getDoubleValue(features, "score_facile");
        double scoreMoyenne = getDoubleValue(features, "score_moyenne");
        double scoreDifficile = getDoubleValue(features, "score_difficile");
        
        double confidence;
        
        switch (cluster) {
            case 1: // Renforcement
                // Haute confiance si score global très bas
                if (scoreGlobal < 40.0) {
                    confidence = 0.9;
                } else if (scoreGlobal < 50.0) {
                    confidence = 0.7;
                } else {
                    confidence = 0.5;
                }
                break;
                
            case 3: // Maîtrise
                // Haute confiance si tous les scores sont élevés
                if (scoreGlobal >= 90.0 && scoreDifficile >= 70.0) {
                    confidence = 0.95;
                } else if (scoreGlobal >= 80.0 && scoreDifficile >= 60.0) {
                    confidence = 0.8;
                } else {
                    confidence = 0.6;
                }
                break;
                
            case 2: // Consolidation
            default:
                // Confiance moyenne pour le groupe intermédiaire
                double ecartType = calculateStandardDeviation(scoreFacile, scoreMoyenne, scoreDifficile);
                if (ecartType < 15.0) {
                    confidence = 0.8; // Scores homogènes
                } else {
                    confidence = 0.6; // Scores hétérogènes
                }
                break;
        }
        
        return confidence;
    }
    
    /**
     * Calculer l'écart-type des scores par difficulté
     */
    private double calculateStandardDeviation(double... values) {
        double mean = Arrays.stream(values).average().orElse(0.0);
        double variance = Arrays.stream(values)
                .map(v -> Math.pow(v - mean, 2))
                .average()
                .orElse(0.0);
        return Math.sqrt(variance);
    }
    
    /**
     * Récupérer l'analyse pour un résultat de test
     */
    public Optional<ClusteringAnalysisDTO> getAnalysisByTestResult(Long testResultId) {
        return clusteringRepository.findByTestResultId(testResultId)
                .map(this::convertToDTO);
    }
    
    /**
     * Récupérer les analyses d'un élève
     */
    public List<ClusteringAnalysisDTO> getAnalysesByStudent(Long studentId) {
        return clusteringRepository.findByStudentId(studentId).stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
    }
    
    /**
     * Obtenir la distribution des clusters
     */
    public Map<Integer, Long> getClusterDistribution(String subject, String level) {
        List<Object[]> distribution = clusteringRepository.getClusterDistribution(subject, level);
        
        Map<Integer, Long> result = new HashMap<>();
        result.put(1, 0L);
        result.put(2, 0L);
        result.put(3, 0L);
        
        for (Object[] row : distribution) {
            Integer cluster = (Integer) row[0];
            Long count = (Long) row[1];
            result.put(cluster, count);
        }
        
        return result;
    }
    
    // Méthodes utilitaires
    
    private double getDoubleValue(Map<String, Object> map, String key) {
        Object value = map.get(key);
        if (value instanceof Number) {
            return ((Number) value).doubleValue();
        }
        return 0.0;
    }
    
    private ClusteringAnalysisDTO convertToDTO(ClusteringAnalysis analysis) {
        return ClusteringAnalysisDTO.builder()
                .id(analysis.getId())
                .testResultId(analysis.getTestResult().getId())
                .studentId(analysis.getStudentId())
                .subject(analysis.getSubject())
                .level(analysis.getLevel())
                .features(analysis.getFeatures())
                .clusterAssigned(analysis.getClusterAssigned())
                .confidenceScore(analysis.getConfidenceScore())
                .confidenceLevel(analysis.getConfidenceLevel())
                .algorithmVersion(analysis.getAlgorithmVersion())
                .analysisDate(analysis.getAnalysisDate())
                .scoreGlobal(analysis.getFeatureValue("score_global"))
                .scoreFacile(analysis.getFeatureValue("score_facile"))
                .scoreMoyenne(analysis.getFeatureValue("score_moyenne"))
                .scoreDifficile(analysis.getFeatureValue("score_difficile"))
                .tempsMoyen(analysis.getFeatureValue("temps_moyen"))
                .erreursTotales(analysis.getFeatureValue("erreurs_totales") != null 
                    ? analysis.getFeatureValue("erreurs_totales").intValue() : 0)
                .build();
    }
}

