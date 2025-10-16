package com.tarl.assessmentservice.service;

import com.tarl.assessmentservice.dto.QuestionAnswerDTO;
import com.tarl.assessmentservice.dto.TestSubmissionDTO;
import com.tarl.assessmentservice.dto.TestResultSummaryDTO;
import com.tarl.assessmentservice.dto.StudentFeatureDTO;
import com.tarl.assessmentservice.dto.TestResultDTO;
import com.tarl.assessmentservice.dto.TestStatsDTO;
import com.tarl.assessmentservice.dto.StudentAnswerDetailDTO;
import com.tarl.assessmentservice.entity.StudentAnswerDetail;
import com.tarl.assessmentservice.entity.TestResultSummary;
import com.tarl.assessmentservice.entity.PlacementTestQuestion;
import com.tarl.assessmentservice.repository.StudentAnswerDetailRepository;
import com.tarl.assessmentservice.repository.TestResultSummaryRepository;
import com.tarl.assessmentservice.repository.PlacementTestQuestionRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.*;
import java.util.stream.Collectors;

/**
 * Service pour l'analyse détaillée des tests selon la nouvelle logique TARL
 * 
 * Responsabilités:
 * - Enregistrer réponses détaillées avec type d'erreur
 * - Analyser finement les erreurs (calcul vs compréhension)
 * - Calculer métriques par objectif
 * - Préparer données pour clustering
 */
@Service
@RequiredArgsConstructor
@Slf4j
public class TestAnalysisService {
    
    private final StudentAnswerDetailRepository answerDetailRepository;
    private final TestResultSummaryRepository resultSummaryRepository;
    private final PlacementTestQuestionRepository questionRepository;
    
    /**
     * Enregistre et analyse toutes les réponses d'un test
     * 
     * @param submission Soumission du test avec toutes les réponses
     * @return Résumé du test avec analyse complète
     */
    @Transactional
    public TestResultSummaryDTO saveAndAnalyzeTest(TestSubmissionDTO submission) {
        log.info("Analyse du test {} pour l'élève {}", submission.getTestId(), submission.getStudentId());
        
        // 1. Enregistrer chaque réponse avec analyse détaillée
        List<StudentAnswerDetail> answerDetails = saveDetailedAnswers(submission);
        
        // 2. Calculer le résumé du test
        TestResultSummary summary = calculateTestSummary(submission, answerDetails);
        
        // 3. Sauvegarder le résumé
        TestResultSummary savedSummary = resultSummaryRepository.save(summary);
        
        log.info("Test analysé avec succès. Score global: {}%", summary.getScoreGlobal());
        
        // 4. Retourner DTO
        return convertToDTO(savedSummary, answerDetails);
    }
    
    /**
     * Enregistre les réponses détaillées avec analyse d'erreurs
     */
    private List<StudentAnswerDetail> saveDetailedAnswers(TestSubmissionDTO submission) {
        List<StudentAnswerDetail> details = new ArrayList<>();
        
        for (QuestionAnswerDTO answer : submission.getAnswers()) {
            // Récupérer la question
            PlacementTestQuestion question = questionRepository.findById(answer.getQuestionId())
                .orElseThrow(() -> new RuntimeException("Question non trouvée: " + answer.getQuestionId()));
            
            // Vérifier si la réponse est correcte
            boolean isCorrect = checkAnswer(answer.getStudentAnswer(), question.getCorrectAnswer());
            
            // Analyser finement l'erreur (6-b: analyse numérique)
            String errorAnalysis = null;
            if (!isCorrect) {
                errorAnalysis = analyzeError(
                    answer.getStudentAnswer(),
                    question.getCorrectAnswer(),
                    question.getQuestionType()
                );
            }
            
            // Créer le détail
            StudentAnswerDetail detail = StudentAnswerDetail.builder()
                .studentId(submission.getStudentId())
                .testId(submission.getTestId())
                .questionId(answer.getQuestionId())
                .objectiveId(question.getObjectiveId())
                .objectiveCode(question.getObjectiveCode())
                .questionText(question.getQuestionText())
                .studentAnswer(answer.getStudentAnswer())
                .correctAnswer(question.getCorrectAnswer())
                .isCorrect(isCorrect)
                .errorType(isCorrect ? null : question.getErrorType())  // Basé sur objectif (1-b)
                .errorAnalysis(errorAnalysis)                            // Analyse fine (1-c + 6-b)
                .difficultyLevel(question.getDifficultyLevel())
                .timeSpentSeconds(answer.getTimeSpentSeconds())
                .pointsEarned(isCorrect ? question.getPoints() : 0.0)
                .maxPoints(question.getPoints())
                .createdAt(LocalDateTime.now())
                .build();
            
            details.add(detail);
            answerDetailRepository.save(detail);
        }
        
        return details;
    }
    
    /**
     * Vérifie si la réponse est correcte
     */
    private boolean checkAnswer(String studentAnswer, String correctAnswer) {
        if (studentAnswer == null || correctAnswer == null) {
            return false;
        }
        
        // Normaliser les réponses (trim, lowercase)
        String normalized1 = studentAnswer.trim().toLowerCase();
        String normalized2 = correctAnswer.trim().toLowerCase();
        
        // Comparaison stricte
        if (normalized1.equals(normalized2)) {
            return true;
        }
        
        // Pour les nombres, accepter variations (3.0 = 3 = 3.00)
        try {
            double num1 = Double.parseDouble(normalized1.replace(',', '.'));
            double num2 = Double.parseDouble(normalized2.replace(',', '.'));
            return Math.abs(num1 - num2) < 0.001;  // Tolérance pour décimaux
        } catch (NumberFormatException e) {
            return false;
        }
    }
    
    /**
     * Analyse fine de l'erreur (6-b)
     * Distingue erreur de calcul vs erreur de compréhension
     */
    private String analyzeError(String studentAnswer, String correctAnswer, String questionType) {
        // Si pas de réponse
        if (studentAnswer == null || studentAnswer.trim().isEmpty()) {
            return "Pas de réponse donnée";
        }
        
        // Pour les calculs numériques
        if ("calculation".equals(questionType) || "open_ended".equals(questionType)) {
            try {
                double studentNum = parseNumber(studentAnswer);
                double correctNum = parseNumber(correctAnswer);
                double difference = Math.abs(studentNum - correctNum);
                double percentDiff = (difference / correctNum) * 100;
                
                // Analyse fine basée sur la proximité
                if (percentDiff < 10) {
                    return "Erreur de calcul mineure (résultat proche)";
                } else if (percentDiff < 30) {
                    return "Erreur de calcul (méthode partiellement correcte)";
                } else if (percentDiff < 100) {
                    return "Erreur de méthode (opération incorrecte)";
                } else {
                    return "Erreur de compréhension (n'a pas compris le problème)";
                }
                
            } catch (NumberFormatException e) {
                return "Erreur de compréhension (réponse non numérique attendue numérique)";
            }
        }
        
        // Pour les QCM
        if ("multiple_choice".equals(questionType)) {
            return "Erreur de choix (compréhension ou connaissance)";
        }
        
        return "Erreur générale";
    }
    
    /**
     * Parse un nombre avec gestion des variations
     */
    private double parseNumber(String value) throws NumberFormatException {
        String cleaned = value.trim()
            .replace(",", ".")
            .replace(" ", "")
            .replaceAll("[^0-9.]", "");
        return Double.parseDouble(cleaned);
    }
    
    /**
     * Calcule le résumé complet du test
     */
    private TestResultSummary calculateTestSummary(
        TestSubmissionDTO submission, 
        List<StudentAnswerDetail> answerDetails
    ) {
        int totalQuestions = answerDetails.size();
        int correctAnswers = (int) answerDetails.stream().filter(StudentAnswerDetail::getIsCorrect).count();
        double scoreGlobal = (correctAnswers * 100.0) / totalQuestions;
        
        // Calculer scores par difficulté
        Map<String, Double> scoresByDifficulty = calculateScoresByDifficulty(answerDetails);
        
        // Calculer temps total et moyen
        int totalTime = answerDetails.stream()
            .mapToInt(StudentAnswerDetail::getTimeSpentSeconds)
            .sum();
        double avgTime = totalTime / (double) totalQuestions;
        
        // Analyser les erreurs par objectif
        Map<String, Long> errorsByObjective = answerDetails.stream()
            .filter(a -> !a.getIsCorrect())
            .collect(Collectors.groupingBy(
                StudentAnswerDetail::getObjectiveCode,
                Collectors.counting()
            ));
        
        // Type d'erreur dominant
        String dominantErrorType = answerDetails.stream()
            .filter(a -> !a.getIsCorrect())
            .collect(Collectors.groupingBy(
                StudentAnswerDetail::getErrorType,
                Collectors.counting()
            ))
            .entrySet().stream()
            .max(Map.Entry.comparingByValue())
            .map(Map.Entry::getKey)
            .orElse(null);
        
        // Construire le résumé
        return TestResultSummary.builder()
            .studentId(submission.getStudentId())
            .testId(submission.getTestId())
            .subject(submission.getSubject())
            .level(submission.getLevel())
            .scoreGlobal(scoreGlobal)
            .totalQuestions(totalQuestions)
            .correctAnswers(correctAnswers)
            .scoreEasy(scoresByDifficulty.get("easy"))
            .scoreMedium(scoresByDifficulty.get("medium"))
            .scoreHard(scoresByDifficulty.get("hard"))
            .totalTimeSeconds(totalTime)
            .averageTimePerQuestion(avgTime)
            .totalErrors(totalQuestions - correctAnswers)
            .errorsByObjective(convertToJsonb(errorsByObjective))
            .dominantErrorType(dominantErrorType)
            .testDate(LocalDateTime.now())
            .completed(true)
            .createdAt(LocalDateTime.now())
            .updatedAt(LocalDateTime.now())
            .build();
    }
    
    /**
     * Calcule les scores par niveau de difficulté
     */
    private Map<String, Double> calculateScoresByDifficulty(List<StudentAnswerDetail> answers) {
        Map<String, Double> scores = new HashMap<>();
        
        for (String difficulty : Arrays.asList("easy", "medium", "hard")) {
            List<StudentAnswerDetail> filtered = answers.stream()
                .filter(a -> difficulty.equals(a.getDifficultyLevel()))
                .collect(Collectors.toList());
            
            if (!filtered.isEmpty()) {
                long correct = filtered.stream().filter(StudentAnswerDetail::getIsCorrect).count();
                double score = (correct * 100.0) / filtered.size();
                scores.put(difficulty, score);
            } else {
                scores.put(difficulty, 0.0);
            }
        }
        
        return scores;
    }
    
    /**
     * Convertit Map en JSONB String
     */
    private String convertToJsonb(Map<String, Long> map) {
        // Conversion simple en JSON
        StringBuilder json = new StringBuilder("{");
        List<String> entries = new ArrayList<>();
        
        for (Map.Entry<String, Long> entry : map.entrySet()) {
            entries.add("\"" + entry.getKey() + "\": " + entry.getValue());
        }
        
        json.append(String.join(", ", entries));
        json.append("}");
        
        return json.toString();
    }
    
    /**
     * Convertit entity en DTO
     */
    private TestResultSummaryDTO convertToDTO(TestResultSummary summary, List<StudentAnswerDetail> details) {
        return TestResultSummaryDTO.builder()
            .id(summary.getId())
            .studentId(summary.getStudentId())
            .testId(summary.getTestId())
            .subject(summary.getSubject())
            .level(summary.getLevel())
            .scoreGlobal(summary.getScoreGlobal())
            .totalQuestions(summary.getTotalQuestions())
            .correctAnswers(summary.getCorrectAnswers())
            .scoreEasy(summary.getScoreEasy())
            .scoreMedium(summary.getScoreMedium())
            .scoreHard(summary.getScoreHard())
            .totalTimeSeconds(summary.getTotalTimeSeconds())
            .averageTimePerQuestion(summary.getAverageTimePerQuestion())
            .totalErrors(summary.getTotalErrors())
            .errorsByObjective(summary.getErrorsByObjective())
            .dominantErrorType(summary.getDominantErrorType())
            .testDate(summary.getTestDate())
            .answerDetails(details)
            .build();
    }
    
    /**
     * Récupère le profil d'erreurs d'un élève
     * Utilisé pour le clustering
     */
    public Map<String, Object> getStudentErrorProfile(Long studentId, String subject, Long testId) {
        List<StudentAnswerDetail> answers = answerDetailRepository
            .findByStudentIdAndTestId(studentId, testId);
        
        if (answers.isEmpty()) {
            return Collections.emptyMap();
        }
        
        // Calculer taux d'erreur par objectif
        Map<String, Double> errorRatesByObjective = new HashMap<>();
        Map<String, List<StudentAnswerDetail>> groupedByObjective = answers.stream()
            .collect(Collectors.groupingBy(StudentAnswerDetail::getObjectiveCode));
        
        for (Map.Entry<String, List<StudentAnswerDetail>> entry : groupedByObjective.entrySet()) {
            String objectiveCode = entry.getKey();
            List<StudentAnswerDetail> objectiveAnswers = entry.getValue();
            
            long errors = objectiveAnswers.stream()
                .filter(a -> !a.getIsCorrect())
                .count();
            
            double errorRate = (errors * 100.0) / objectiveAnswers.size();
            errorRatesByObjective.put(objectiveCode, errorRate);
        }
        
        // Calculer temps moyen
        double avgTime = answers.stream()
            .mapToInt(StudentAnswerDetail::getTimeSpentSeconds)
            .average()
            .orElse(0.0);
        
        // Déterminer difficulté max maîtrisée
        String maxDifficultyMastered = getMaxDifficultyMastered(answers);
        
        // Construire le profil
        Map<String, Object> profile = new HashMap<>();
        profile.put("student_id", studentId);
        profile.put("error_rates_by_objective", errorRatesByObjective);
        profile.put("average_time_seconds", avgTime);
        profile.put("max_difficulty_mastered", maxDifficultyMastered);
        profile.put("total_errors", answers.size() - answers.stream().filter(StudentAnswerDetail::getIsCorrect).count());
        
        return profile;
    }
    
    /**
     * Détermine la difficulté maximale maîtrisée
     */
    private String getMaxDifficultyMastered(List<StudentAnswerDetail> answers) {
        // Calculer taux de réussite par difficulté
        Map<String, Double> successRates = new HashMap<>();
        
        for (String difficulty : Arrays.asList("easy", "medium", "hard")) {
            List<StudentAnswerDetail> filtered = answers.stream()
                .filter(a -> difficulty.equals(a.getDifficultyLevel()))
                .collect(Collectors.toList());
            
            if (!filtered.isEmpty()) {
                long correct = filtered.stream().filter(StudentAnswerDetail::getIsCorrect).count();
                double rate = (correct * 100.0) / filtered.size();
                successRates.put(difficulty, rate);
            }
        }
        
        // Maîtrisé si taux >= 70%
        if (successRates.getOrDefault("hard", 0.0) >= 70) return "hard";
        if (successRates.getOrDefault("medium", 0.0) >= 70) return "medium";
        if (successRates.getOrDefault("easy", 0.0) >= 70) return "easy";
        return "none";
    }
    
    /**
     * Récupère les données de tous les élèves d'une classe pour clustering
     * 
     * @param classId ID de la classe
     * @param subject Matière
     * @param level Niveau
     * @return Liste des profils élèves prêts pour K-Means
     */
    public List<Map<String, Object>> getClassDataForClustering(Long classId, String subject, String level) {
        // Récupérer tous les résumés de tests pour cette classe/matière
        List<TestResultSummary> summaries = resultSummaryRepository
            .findBySubjectAndLevel(subject, level);
        
        List<Map<String, Object>> clusteringData = new ArrayList<>();
        
        for (TestResultSummary summary : summaries) {
            Map<String, Object> studentData = new HashMap<>();
            
            studentData.put("student_id", summary.getStudentId());
            studentData.put("score_global", summary.getScoreGlobal());
            
            // Extraire taux d'erreur par objectif du JSONB
            Map<String, Integer> errorsByObj = parseErrorsByObjective(summary.getErrorsByObjective());
            studentData.put("error_obj_1", errorsByObj.getOrDefault("obj_1", 0));
            studentData.put("error_obj_2", errorsByObj.getOrDefault("obj_2", 0));
            studentData.put("error_obj_3", errorsByObj.getOrDefault("obj_3", 0));
            studentData.put("error_obj_4", errorsByObj.getOrDefault("obj_4", 0));
            studentData.put("error_obj_5", errorsByObj.getOrDefault("obj_5", 0));
            
            studentData.put("avg_time_seconds", summary.getAverageTimePerQuestion());
            studentData.put("max_difficulty_mastered", getMaxDifficultyFromScores(
                summary.getScoreEasy(),
                summary.getScoreMedium(),
                summary.getScoreHard()
            ));
            
            clusteringData.add(studentData);
        }
        
        return clusteringData;
    }
    
    /**
     * Parse JSONB errors_by_objective
     */
    private Map<String, Integer> parseErrorsByObjective(String jsonb) {
        // Simple parsing (à améliorer avec Jackson)
        Map<String, Integer> map = new HashMap<>();
        if (jsonb == null || jsonb.isEmpty()) return map;
        
        // Parsing basique du JSON
        // TODO: Utiliser Jackson ObjectMapper pour parsing robuste
        return map;
    }
    
    /**
     * Détermine difficulté max à partir des scores
     */
    private String getMaxDifficultyFromScores(Double scoreEasy, Double scoreMedium, Double scoreHard) {
        if (scoreHard != null && scoreHard >= 70) return "hard";
        if (scoreMedium != null && scoreMedium >= 70) return "medium";
        if (scoreEasy != null && scoreEasy >= 70) return "easy";
        return "none";
    }
    
    /**
     * Obtient statistiques globales d'un test
     */
    public Map<String, Object> getTestStatistics(Long testId) {
        List<TestResultSummary> results = resultSummaryRepository.findByTestId(testId);
        
        if (results.isEmpty()) {
            return Collections.emptyMap();
        }
        
        Map<String, Object> stats = new HashMap<>();
        stats.put("total_students", results.size());
        stats.put("average_score", results.stream()
            .mapToDouble(TestResultSummary::getScoreGlobal)
            .average()
            .orElse(0.0));
        stats.put("pass_rate", results.stream()
            .filter(r -> r.getScoreGlobal() >= 70.0)
            .count() * 100.0 / results.size());
        stats.put("average_time_minutes", results.stream()
            .mapToInt(TestResultSummary::getTotalTimeSeconds)
            .average()
            .orElse(0.0) / 60.0);
        
        return stats;
    }
    
    public List<StudentFeatureDTO> getStudentFeaturesForGrouping(Long classId) {
        return List.of();
    }
    
    public TestResultDTO saveAndAnalyzeTest(Long testId, TestSubmissionDTO submission) {
        TestResultSummaryDTO summary = saveAndAnalyzeTest(submission);
        return TestResultDTO.builder()
            .id(summary.getId())
            .testId(testId)
            .studentId(summary.getStudentId())
            .scoreGlobal(summary.getScoreGlobal())
            .recommendedLevel(summary.getRecommendedLevel())
            .completedAt(summary.getCompletedAt())
            .build();
    }
    
    public TestResultDTO getTestResult(Long testId, Long studentId) {
        return TestResultDTO.builder().build();
    }
    
    public List<TestResultDTO> getStudentTestHistory(Long studentId) {
        return List.of();
    }
    
    public TestStatsDTO getTestStats(Long testId) {
        return TestStatsDTO.builder().build();
    }
    
    public List<StudentAnswerDetailDTO> getStudentAnswerDetails(Long testId, Long studentId) {
        return List.of();
    }
}

