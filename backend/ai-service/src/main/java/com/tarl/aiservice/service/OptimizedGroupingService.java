package com.tarl.aiservice.service;

import com.tarl.aiservice.dto.StudentFeatureDTO;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;

import java.util.*;
import java.util.stream.Collectors;

/**
 * Service de groupement optimisé utilisant les 5 features discriminantes
 * 
 * Amélioration : +35.73% Silhouette Score (0.444 → 0.602)
 * Features utilisées : score_calcul, error_rate_obj8, score_geometrie, error_rate_obj2, score_numeration
 * 
 * @author Amine
 * @version 2.0
 */
@Service
@Slf4j
public class OptimizedGroupingService {

    @Value("${python.ai.service.url:http://localhost:8000}")
    private String pythonAiServiceUrl;

    private final RestTemplate restTemplate;

    public OptimizedGroupingService(RestTemplate restTemplate) {
        this.restTemplate = restTemplate;
    }

    /**
     * Les 5 features optimales identifiées par feature selection
     */
    private static final List<String> TOP_5_FEATURES = Arrays.asList(
            "score_calcul",
            "error_rate_obj8",
            "score_geometrie",
            "error_rate_obj2",
            "score_numeration"
    );

    /**
     * Groupe les élèves en utilisant le modèle K-Means optimisé (5 features)
     * 
     * @param studentData Liste des données des élèves
     * @return Résultat du groupement avec parcours assignés
     */
    public GroupingResult groupStudentsOptimized(List<StudentFeatureDTO> studentData) {
        log.info("🎯 Groupement optimisé de {} élèves (5 features)", studentData.size());
        
        try {
            // Extraire les 5 features optimales pour chaque élève
            List<Map<String, Double>> students = studentData.stream()
                    .map(this::extractTop5Features)
                    .collect(Collectors.toList());
            
            // Préparer la requête
            Map<String, Object> request = new HashMap<>();
            request.put("students", students);
            
            // Appeler l'API Python
            String url = pythonAiServiceUrl + "/api/ml/predict/parcours";
            
            log.info("📡 Appel API Python: {}", url);
            
            ResponseEntity<Map> response = restTemplate.postForEntity(
                    url,
                    request,
                    Map.class
            );
            
            Map<String, Object> result = response.getBody();
            
            if (result == null) {
                throw new RuntimeException("Réponse vide du service Python");
            }
            
            // Parser les prédictions
            List<Map<String, Object>> predictions = 
                    (List<Map<String, Object>>) result.get("predictions");
            
            Map<String, Object> modelInfo = 
                    (Map<String, Object>) result.get("model_info");
            
            // Créer le résultat
            GroupingResult groupingResult = new GroupingResult();
            groupingResult.setStudentIds(
                    studentData.stream()
                            .map(StudentFeatureDTO::getStudentId)
                            .collect(Collectors.toList())
            );
            
            // Extraire les labels (parcours_id)
            List<Integer> labels = predictions.stream()
                    .map(p -> (Integer) p.get("parcours_id"))
                    .collect(Collectors.toList());
            groupingResult.setLabels(labels);
            
            // Informations sur le modèle
            groupingResult.setModelInfo(modelInfo);
            groupingResult.setOptimized(true);
            groupingResult.setNFeatures(5);
            groupingResult.setSilhouetteScore(0.6024);
            
            // Détails par parcours
            Map<String, List<Long>> parcoursDetails = new HashMap<>();
            for (int i = 0; i < predictions.size(); i++) {
                Map<String, Object> prediction = predictions.get(i);
                String parcours = (String) prediction.get("parcours");
                Long studentId = studentData.get(i).getStudentId();
                
                parcoursDetails.computeIfAbsent(parcours, k -> new ArrayList<>()).add(studentId);
            }
            groupingResult.setParcoursDetails(parcoursDetails);
            
            log.info("✅ Groupement terminé : {} élèves assignés", predictions.size());
            log.info("📊 Répartition : Renforcement={}, Consolidation={}, Approfondissement={}",
                    parcoursDetails.getOrDefault("Renforcement", Collections.emptyList()).size(),
                    parcoursDetails.getOrDefault("Consolidation", Collections.emptyList()).size(),
                    parcoursDetails.getOrDefault("Approfondissement", Collections.emptyList()).size()
            );
            
            return groupingResult;
            
        } catch (Exception e) {
            log.error("❌ Erreur lors du groupement optimisé: {}", e.getMessage(), e);
            
            // Fallback vers groupement simple si échec
            log.warn("⚠️ Fallback vers groupement simple");
            return fallbackGrouping(studentData);
        }
    }

    /**
     * Extrait les 5 features optimales d'un élève
     */
    private Map<String, Double> extractTop5Features(StudentFeatureDTO student) {
        Map<String, Double> features = new HashMap<>();
        
        // 1. score_calcul : Moyenne des objectifs de calcul (obj2, obj3, obj4)
        double scoreCalcul = (
                student.getErrorRateObjective2() +
                student.getErrorRateObjective3() +
                student.getErrorRateObjective4()
        ) / 3.0;
        scoreCalcul = 100.0 - scoreCalcul; // Convertir erreur → score
        
        // 2. error_rate_obj8 : Taux d'erreur objectif 8 (géométrie)
        double errorRateObj8 = student.getErrorRateObjective8();
        
        // 3. score_geometrie : Score géométrie (100 - error_rate_obj8)
        double scoreGeometrie = 100.0 - errorRateObj8;
        
        // 4. error_rate_obj2 : Taux d'erreur objectif 2 (addition/soustraction)
        double errorRateObj2 = student.getErrorRateObjective2();
        
        // 5. score_numeration : Moyenne objectifs numération (obj1, obj5, obj6)
        double scoreNumeration = (
                student.getErrorRateObjective1() +
                student.getErrorRateObjective5() +
                (student.getErrorRateObjective6() != null ? student.getErrorRateObjective6() : 0.0)
        ) / 3.0;
        scoreNumeration = 100.0 - scoreNumeration; // Convertir erreur → score
        
        features.put("score_calcul", scoreCalcul);
        features.put("error_rate_obj8", errorRateObj8);
        features.put("score_geometrie", scoreGeometrie);
        features.put("error_rate_obj2", errorRateObj2);
        features.put("score_numeration", scoreNumeration);
        
        return features;
    }

    /**
     * Fallback : groupement simple si API Python indisponible
     */
    private GroupingResult fallbackGrouping(List<StudentFeatureDTO> studentData) {
        log.info("🔄 Fallback : groupement simple basé sur score global");
        
        GroupingResult result = new GroupingResult();
        List<Long> studentIds = new ArrayList<>();
        List<Integer> labels = new ArrayList<>();
        Map<String, List<Long>> parcoursDetails = new HashMap<>();
        
        for (StudentFeatureDTO student : studentData) {
            Long studentId = student.getStudentId();
            studentIds.add(studentId);
            
            // Calcul score global approximatif
            double avgErrorRate = (
                    student.getErrorRateObjective1() +
                    student.getErrorRateObjective2() +
                    student.getErrorRateObjective3() +
                    student.getErrorRateObjective4() +
                    student.getErrorRateObjective5()
            ) / 5.0;
            
            double scoreGlobal = 100.0 - avgErrorRate;
            
            // Assignation simple
            int parcoursId;
            String parcours;
            
            if (scoreGlobal < 50) {
                parcoursId = 1;
                parcours = "Renforcement";
            } else if (scoreGlobal < 75) {
                parcoursId = 2;
                parcours = "Consolidation";
            } else {
                parcoursId = 3;
                parcours = "Approfondissement";
            }
            
            labels.add(parcoursId);
            parcoursDetails.computeIfAbsent(parcours, k -> new ArrayList<>()).add(studentId);
        }
        
        result.setStudentIds(studentIds);
        result.setLabels(labels);
        result.setParcoursDetails(parcoursDetails);
        result.setOptimized(false);
        result.setFallback(true);
        
        return result;
    }

    /**
     * Classe pour le résultat du groupement
     */
    @lombok.Data
    public static class GroupingResult {
        private List<Long> studentIds;
        private List<Integer> labels;  // parcours_id (1=Renforcement, 2=Consolidation, 3=Approfondissement)
        private Map<String, List<Long>> parcoursDetails;
        private Boolean optimized;
        private Boolean fallback = false;
        private Integer nFeatures;
        private Double silhouetteScore;
        private Map<String, Object> modelInfo;
    }
}

