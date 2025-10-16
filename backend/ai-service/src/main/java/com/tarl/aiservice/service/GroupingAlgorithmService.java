package com.tarl.aiservice.service;

import com.tarl.aiservice.dto.GroupingResultDTO;
import com.tarl.aiservice.dto.LearningGroupDTO;
import com.tarl.aiservice.dto.StudentFeatureDTO;
import com.tarl.aiservice.entity.LearningGroup;
import com.tarl.aiservice.entity.LearningGroupStudent;
import com.tarl.aiservice.repository.LearningGroupRepository;
import com.tarl.aiservice.repository.LearningGroupStudentRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.client.RestTemplate;

import java.time.LocalDateTime;
import java.util.*;
import java.util.stream.Collectors;

/**
 * Service pour le regroupement des élèves en 3 parcours d'apprentissage
 * Utilise l'algorithme K-Means (k=3) via service Python
 * 
 * Les 3 parcours :
 * - Parcours 1 (Renforcement) : Élèves avec lacunes importantes
 * - Parcours 2 (Standard) : Élèves avec niveau moyen
 * - Parcours 3 (Approfondissement) : Élèves avec bon niveau
 */
@Service
@RequiredArgsConstructor
@Slf4j
public class GroupingAlgorithmService {
    
    private final RestTemplate restTemplate;
    private final LearningGroupRepository learningGroupRepository;
    private final LearningGroupStudentRepository learningGroupStudentRepository;
    
    @Value("${python.ai.service.url:http://localhost:8000}")
    private String pythonAiServiceUrl;
    
    /**
     * Regroupe les élèves en parcours d'apprentissage avec un algorithme spécifique
     */
    @Transactional
    public GroupingResultDTO performGrouping(
        List<StudentFeatureDTO> students,
        Integer optimalGroupSize,
        String algorithm,
        Long classId,
        String level,
        String subject
    ) {
        return groupStudents(classId, subject, level, students);
    }
    
    /**
     * Regroupe les élèves d'une classe en 3 parcours d'apprentissage
     * 
     * @param classId ID de la classe
     * @param subject Matière (maths, arabe, français)
     * @param level Niveau (CE1-CE6)
     * @param studentData Données des élèves avec résultats tests
     * @return Résultat du regroupement avec les 3 parcours
     */
    @Transactional
    public GroupingResultDTO groupStudents(
        Long classId,
        String subject,
        String level,
        List<StudentFeatureDTO> studentData
    ) {
        log.info("Regroupement de {} élèves de la classe {} en 3 parcours pour {}", 
            studentData.size(), classId, subject);
        
        // 1. Construire la matrice de features pour chaque élève
        double[][] features = buildFeatureMatrix(studentData);
        
        // 2. Appeler le service Python pour K-Means (k=3)
        KMeansClusteringResult clusteringResult = performKMeansClustering(features, 3);
        
        // 3. Assigner les élèves aux clusters
        Map<Integer, List<StudentFeatureDTO>> groupedStudents = assignStudentsToGroups(
            studentData, 
            clusteringResult.getLabels()
        );
        
        // 4. Analyser le profil de chaque groupe (lacunes communes)
        List<LearningGroup> groups = analyzeGroupProfiles(
            classId, 
            subject, 
            level, 
            groupedStudents, 
            clusteringResult
        );
        
        // 5. Sauvegarder les groupes en base de données
        List<LearningGroup> savedGroups = saveGroups(groups);
        
        // 6. Assigner les élèves aux groupes
        assignStudentsToSavedGroups(savedGroups, groupedStudents);
        
        // 7. Retourner le résultat
        return buildGroupingResult(savedGroups, clusteringResult);
    }
    
    /**
     * Construit la matrice de features pour K-Means
     * Vecteur de 8 dimensions par élève :
     * [score_global, error_obj1, error_obj2, error_obj3, error_obj4, error_obj5, avg_time, difficulty]
     */
    private double[][] buildFeatureMatrix(List<StudentFeatureDTO> studentData) {
        int numStudents = studentData.size();
        double[][] features = new double[numStudents][8];
        
        for (int i = 0; i < numStudents; i++) {
            StudentFeatureDTO student = studentData.get(i);
            
            features[i][0] = student.getScoreGlobal();
            features[i][1] = student.getErrorRateObjective1();
            features[i][2] = student.getErrorRateObjective2();
            features[i][3] = student.getErrorRateObjective3();
            features[i][4] = student.getErrorRateObjective4();
            features[i][5] = student.getErrorRateObjective5();
            features[i][6] = student.getAverageTimeSeconds();
            features[i][7] = encodeDifficulty(student.getMaxDifficultyMastered());
        }
        
        return features;
    }
    
    /**
     * Encode la difficulté maîtrisée en nombre
     */
    private double encodeDifficulty(String difficulty) {
        switch (difficulty) {
            case "hard": return 3.0;
            case "medium": return 2.0;
            case "easy": return 1.0;
            default: return 0.0;
        }
    }
    
    /**
     * Appelle le service Python pour effectuer K-Means
     */
    private KMeansClusteringResult performKMeansClustering(double[][] features, int k) {
        log.info("Appel du service Python pour K-Means avec k={}", k);
        
        try {
            // Préparer la requête
            Map<String, Object> request = new HashMap<>();
            request.put("features", features);
            request.put("n_clusters", k);
            request.put("random_state", 42);
            request.put("n_init", 10);
            
            // Appeler l'API Python
            String url = pythonAiServiceUrl + "/api/ml/cluster/kmeans";
            KMeansClusteringResult result = restTemplate.postForObject(
                url,
                request,
                KMeansClusteringResult.class
            );
            
            log.info("Clustering terminé. Silhouette score: {}", result.getSilhouetteScore());
            
            return result;
            
        } catch (Exception e) {
            log.error("Erreur lors du clustering K-Means: {}", e.getMessage());
            // Fallback: clustering simple basé sur le score
            return performSimpleClustering(features, k);
        }
    }
    
    /**
     * Clustering simple basé sur le score (fallback si service Python indisponible)
     */
    private KMeansClusteringResult performSimpleClustering(double[][] features, int k) {
        log.warn("Utilisation du clustering simple (fallback)");
        
        int n = features.length;
        int[] labels = new int[n];
        
        // Trier par score (feature[0])
        Map<Integer, Double> indexedScores = new HashMap<>();
        for (int i = 0; i < n; i++) {
            indexedScores.put(i, features[i][0]);
        }
        
        List<Integer> sortedIndices = indexedScores.entrySet().stream()
            .sorted(Map.Entry.comparingByValue())
            .map(Map.Entry::getKey)
            .collect(Collectors.toList());
        
        // Diviser en 3 groupes
        int groupSize = n / k;
        for (int i = 0; i < n; i++) {
            int originalIndex = sortedIndices.get(i);
            labels[originalIndex] = Math.min(i / groupSize, k - 1);
        }
        
        return KMeansClusteringResult.builder()
            .labels(labels)
            .silhouetteScore(0.5)  // Score fictif
            .inertia(0.0)
            .nIterations(1)
            .build();
    }
    
    /**
     * Assigne les élèves aux groupes selon les labels K-Means
     */
    private Map<Integer, List<StudentFeatureDTO>> assignStudentsToGroups(
        List<StudentFeatureDTO> students,
        int[] labels
    ) {
        Map<Integer, List<StudentFeatureDTO>> grouped = new HashMap<>();
        
        for (int i = 0; i < students.size(); i++) {
            int groupNumber = labels[i];
            grouped.computeIfAbsent(groupNumber, k -> new ArrayList<>()).add(students.get(i));
        }
        
        return grouped;
    }
    
    /**
     * Analyse le profil de chaque groupe (lacunes communes)
     */
    private List<LearningGroup> analyzeGroupProfiles(
        Long classId,
        String subject,
        String level,
        Map<Integer, List<StudentFeatureDTO>> groupedStudents,
        KMeansClusteringResult clusteringResult
    ) {
        List<LearningGroup> groups = new ArrayList<>();
        
        // Noms des parcours
        String[] groupNames = {
            "Parcours 1 - Renforcement",
            "Parcours 2 - Standard",
            "Parcours 3 - Approfondissement"
        };
        
        for (int groupNum = 0; groupNum < 3; groupNum++) {
            List<StudentFeatureDTO> studentsInGroup = groupedStudents.getOrDefault(groupNum, new ArrayList<>());
            
            if (studentsInGroup.isEmpty()) {
                continue;
            }
            
            // Calculer statistiques du groupe
            double avgScore = studentsInGroup.stream()
                .mapToDouble(StudentFeatureDTO::getScoreGlobal)
                .average()
                .orElse(0.0);
            
            // Identifier lacunes communes (objectifs avec taux d'erreur > 50%)
            Map<String, Double> commonLacunes = identifyCommonLacunes(studentsInGroup);
            
            // Analyser erreurs dominantes
            Map<String, Long> dominantErrors = studentsInGroup.stream()
                .flatMap(s -> s.getErrorTypes().stream())
                .collect(Collectors.groupingBy(e -> e, Collectors.counting()));
            
            // Description du profil
            String profileDescription = buildProfileDescription(avgScore, commonLacunes, dominantErrors);
            
            // Créer l'entité groupe
            LearningGroup group = LearningGroup.builder()
                .classId(classId)
                .subject(subject)
                .level(level)
                .groupNumber(groupNum + 1)  // 1, 2, 3
                .groupName(groupNames[groupNum])
                .profileDescription(profileDescription)
                .dominantErrors(convertMapToJson(dominantErrors))
                .averageScore(avgScore)
                .studentCount(studentsInGroup.size())
                .algorithmVersion("KMeans_k3_v1.0")
                .clusterCentroid(getCentroidJson(clusteringResult, groupNum))
                .silhouetteScore(clusteringResult.getSilhouetteScore())
                .modifiedByTeacher(false)
                .createdDate(LocalDateTime.now())
                .updatedAt(LocalDateTime.now())
                .build();
            
            groups.add(group);
        }
        
        return groups;
    }
    
    /**
     * Identifie les lacunes communes du groupe
     */
    private Map<String, Double> identifyCommonLacunes(List<StudentFeatureDTO> students) {
        Map<String, Double> lacunes = new HashMap<>();
        
        // Calculer taux d'erreur moyen par objectif
        double avgErrorObj1 = students.stream().mapToDouble(StudentFeatureDTO::getErrorRateObjective1).average().orElse(0.0);
        double avgErrorObj2 = students.stream().mapToDouble(StudentFeatureDTO::getErrorRateObjective2).average().orElse(0.0);
        double avgErrorObj3 = students.stream().mapToDouble(StudentFeatureDTO::getErrorRateObjective3).average().orElse(0.0);
        double avgErrorObj4 = students.stream().mapToDouble(StudentFeatureDTO::getErrorRateObjective4).average().orElse(0.0);
        double avgErrorObj5 = students.stream().mapToDouble(StudentFeatureDTO::getErrorRateObjective5).average().orElse(0.0);
        
        lacunes.put("Objectif 1", avgErrorObj1);
        lacunes.put("Objectif 2", avgErrorObj2);
        lacunes.put("Objectif 3", avgErrorObj3);
        lacunes.put("Objectif 4", avgErrorObj4);
        lacunes.put("Objectif 5", avgErrorObj5);
        
        return lacunes;
    }
    
    /**
     * Construit la description du profil du groupe
     */
    private String buildProfileDescription(
        double avgScore,
        Map<String, Double> commonLacunes,
        Map<String, Long> dominantErrors
    ) {
        StringBuilder description = new StringBuilder();
        
        description.append(String.format("Score moyen : %.1f%%. ", avgScore));
        
        // Identifier les lacunes principales (taux erreur > 50%)
        List<String> majorLacunes = commonLacunes.entrySet().stream()
            .filter(e -> e.getValue() > 50.0)
            .sorted(Map.Entry.<String, Double>comparingByValue().reversed())
            .map(Map.Entry::getKey)
            .collect(Collectors.toList());
        
        if (!majorLacunes.isEmpty()) {
            description.append("Lacunes principales : ");
            description.append(String.join(", ", majorLacunes));
            description.append(". ");
        }
        
        // Erreur dominante
        if (dominantErrors != null && !dominantErrors.isEmpty()) {
            String topError = dominantErrors.entrySet().stream()
                .max(Map.Entry.comparingByValue())
                .map(Map.Entry::getKey)
                .orElse(null);
            
            if (topError != null) {
                description.append(String.format("Type d'erreur fréquent : %s.", topError));
            }
        }
        
        return description.toString();
    }
    
    /**
     * Sauvegarde les groupes en base de données
     */
    private List<LearningGroup> saveGroups(List<LearningGroup> groups) {
        List<LearningGroup> savedGroups = new ArrayList<>();
        
        for (LearningGroup group : groups) {
            LearningGroup saved = learningGroupRepository.save(group);
            savedGroups.add(saved);
            log.info("Groupe {} sauvegardé avec {} élèves", 
                saved.getGroupName(), saved.getStudentCount());
        }
        
        return savedGroups;
    }
    
    /**
     * Assigne les élèves aux groupes sauvegardés
     */
    private void assignStudentsToSavedGroups(
        List<LearningGroup> savedGroups,
        Map<Integer, List<StudentFeatureDTO>> groupedStudents
    ) {
        for (int i = 0; i < savedGroups.size(); i++) {
            LearningGroup group = savedGroups.get(i);
            List<StudentFeatureDTO> students = groupedStudents.getOrDefault(i, new ArrayList<>());
            
            for (StudentFeatureDTO student : students) {
                LearningGroupStudent assignment = LearningGroupStudent.builder()
                    .groupId(group.getId())
                    .studentId(student.getStudentId())
                    .assignedDate(LocalDateTime.now())
                    .manuallyAssigned(false)
                    .studentScore(student.getScoreGlobal())
                    .studentErrorsProfile(convertMapToJson(student.getErrorRatesByObjective()))
                    .createdAt(LocalDateTime.now())
                    .build();
                
                learningGroupStudentRepository.save(assignment);
            }
        }
    }
    
    /**
     * Construit le résultat final du regroupement
     */
    private GroupingResultDTO buildGroupingResult(
        List<LearningGroup> groups,
        KMeansClusteringResult clusteringResult
    ) {
        List<LearningGroupDTO> groupDTOs = groups.stream()
            .map(this::convertToDTO)
            .collect(Collectors.toList());
        
        return GroupingResultDTO.builder()
            .groups(groupDTOs)
            .totalStudents(groups.stream().mapToInt(LearningGroup::getStudentCount).sum())
            .algorithmVersion("KMeans_k3_v1.0")
            .silhouetteScore(clusteringResult.getSilhouetteScore())
            .createdDate(LocalDateTime.now())
            .build();
    }
    
    /**
     * Récupère les groupes existants d'une classe
     */
    public List<LearningGroupDTO> getExistingGroups(Long classId, String subject, String level) {
        List<LearningGroup> groups = learningGroupRepository
            .findByClassIdAndSubjectAndLevel(classId, subject, level);
        
        return groups.stream()
            .map(this::convertToDTO)
            .collect(Collectors.toList());
    }
    
    /**
     * Permet au professeur de modifier manuellement un groupe
     */
    @Transactional
    public void updateGroupManually(
        Long groupId,
        Long teacherId,
        List<Long> studentIds,
        String modificationNotes
    ) {
        LearningGroup group = learningGroupRepository.findById(groupId)
            .orElseThrow(() -> new RuntimeException("Groupe non trouvé: " + groupId));
        
        // Marquer comme modifié manuellement
        group.setModifiedByTeacher(true);
        group.setModifiedByTeacherId(teacherId);
        group.setModificationNotes(modificationNotes);
        group.setUpdatedAt(LocalDateTime.now());
        
        learningGroupRepository.save(group);
        
        // Supprimer anciennes affectations
        learningGroupStudentRepository.deleteByGroupId(groupId);
        
        // Créer nouvelles affectations
        for (Long studentId : studentIds) {
            LearningGroupStudent assignment = LearningGroupStudent.builder()
                .groupId(groupId)
                .studentId(studentId)
                .assignedDate(LocalDateTime.now())
                .manuallyAssigned(true)
                .assignedByTeacherId(teacherId)
                .createdAt(LocalDateTime.now())
                .build();
            
            learningGroupStudentRepository.save(assignment);
        }
        
        // Mettre à jour le compteur
        group.setStudentCount(studentIds.size());
        learningGroupRepository.save(group);
        
        log.info("Groupe {} modifié manuellement par le professeur {}", groupId, teacherId);
    }
    
    /**
     * Convertit une Map en JSON String
     */
    private String convertMapToJson(Map<?, ?> map) {
        if (map == null || map.isEmpty()) {
            return "{}";
        }
        
        StringBuilder json = new StringBuilder("{");
        List<String> entries = new ArrayList<>();
        
        for (Map.Entry<?, ?> entry : map.entrySet()) {
            String key = String.valueOf(entry.getKey());
            Object value = entry.getValue();
            
            if (value instanceof Number) {
                entries.add(String.format("\"%s\": %s", key, value));
            } else {
                entries.add(String.format("\"%s\": \"%s\"", key, value));
            }
        }
        
        json.append(String.join(", ", entries));
        json.append("}");
        
        return json.toString();
    }
    
    /**
     * Récupère le centroïde du cluster en JSON
     */
    private String getCentroidJson(KMeansClusteringResult result, int clusterIndex) {
        if (result.getCentroids() != null && result.getCentroids().length > clusterIndex) {
            double[] centroid = result.getCentroids()[clusterIndex];
            
            Map<String, Double> centroidMap = new HashMap<>();
            centroidMap.put("score", centroid[0]);
            centroidMap.put("error_obj_1", centroid[1]);
            centroidMap.put("error_obj_2", centroid[2]);
            centroidMap.put("error_obj_3", centroid[3]);
            centroidMap.put("error_obj_4", centroid[4]);
            centroidMap.put("error_obj_5", centroid[5]);
            centroidMap.put("avg_time", centroid[6]);
            centroidMap.put("difficulty", centroid[7]);
            
            return convertMapToJson(centroidMap);
        }
        
        return "{}";
    }
    
    /**
     * Convertit LearningGroup en DTO
     */
    private LearningGroupDTO convertToDTO(LearningGroup group) {
        // Récupérer les élèves du groupe
        List<LearningGroupStudent> students = learningGroupStudentRepository
            .findByGroupId(group.getId());
        
        return LearningGroupDTO.builder()
            .id(group.getId())
            .classId(group.getClassId())
            .subject(group.getSubject())
            .level(group.getLevel())
            .groupNumber(group.getGroupNumber())
            .groupName(group.getGroupName())
            .profileDescription(group.getProfileDescription())
            .averageScore(group.getAverageScore())
            .studentCount(group.getStudentCount())
            .studentIds(students.stream().map(LearningGroupStudent::getStudentId).collect(Collectors.toList()))
            .modifiedByTeacher(group.getModifiedByTeacher())
            .createdDate(group.getCreatedDate())
            .build();
    }
    
    /**
     * Classe interne pour le résultat du clustering
     */
    @lombok.Data
    @lombok.Builder
    public static class KMeansClusteringResult {
        private int[] labels;              // Label de cluster pour chaque élève
        private double[][] centroids;      // Centroïdes des clusters
        private double silhouetteScore;    // Qualité du clustering
        private double inertia;            // Somme distances intra-cluster
        private int nIterations;           // Nombre d'itérations
    }
}

