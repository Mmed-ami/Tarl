package com.tarl.assessmentservice.service;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.tarl.assessmentservice.dto.QuestionAnswerDTO;
import com.tarl.assessmentservice.dto.TestSubmissionDTO;
import com.tarl.assessmentservice.dto.TestResultSummaryDTO;
import com.tarl.assessmentservice.dto.StudentFeatureDTO;
import com.tarl.assessmentservice.dto.TestResultDTO;
import com.tarl.assessmentservice.dto.TestStatsDTO;
import com.tarl.assessmentservice.dto.StudentAnswerDetailDTO;
import com.tarl.assessmentservice.entity.StudentAnswerDetail;
import com.tarl.assessmentservice.entity.TestResultSummary;
import com.tarl.assessmentservice.entity.Question;
import com.tarl.assessmentservice.entity.PlacementTest;
import com.tarl.assessmentservice.repository.StudentAnswerDetailRepository;
import com.tarl.assessmentservice.repository.TestResultSummaryRepository;
import com.tarl.assessmentservice.repository.QuestionRepository;
import com.tarl.assessmentservice.repository.PlacementTestRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.fasterxml.jackson.core.JsonProcessingException;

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
    private final QuestionRepository questionRepository;
    private final PlacementTestRepository testRepository;
    private final JdbcTemplate jdbcTemplate; // Pour insertion JDBC native
    private final ObjectMapper objectMapper = new ObjectMapper(); // Pour parser les champs JSONB
    
    /**
     * Enregistre et analyse toutes les réponses d'un test
     * 
     * @param testId ID du test
     * @param submission Soumission du test avec toutes les réponses
     * @return Résumé du test avec analyse complète
     */
    @Transactional
    public TestResultSummaryDTO saveAndAnalyzeTest(Long testId, TestSubmissionDTO submission) {
        try {
            log.info("📊 Analyse du test {} pour l'élève {}", testId, submission.getStudentId());
            
            // Validation des données d'entrée
            if (submission == null) {
                throw new IllegalArgumentException("La soumission ne peut pas être null");
            }
            if (submission.getStudentId() == null) {
                throw new IllegalArgumentException("L'ID de l'élève est requis");
            }
            if (submission.getAnswers() == null || submission.getAnswers().isEmpty()) {
                throw new IllegalArgumentException("Aucune réponse fournie");
            }
            
            // S'assurer que testId est dans submission
            if (submission.getTestId() == null) {
                submission.setTestId(testId);
            }
            
            // Récupérer le test pour obtenir le niveau et la matière si non fournis
            PlacementTest test = testRepository.findById(testId)
                .orElseThrow(() -> new RuntimeException("Test non trouvé: " + testId));
            
            if (submission.getLevel() == null || submission.getLevel().isEmpty()) {
                submission.setLevel(test.getLevel());
                log.info("📝 Niveau récupéré depuis le test: {}", test.getLevel());
            }
            
            if (submission.getSubject() == null || submission.getSubject().isEmpty()) {
                submission.setSubject(test.getSubject());
                log.info("📝 Matière récupérée depuis le test: {}", test.getSubject());
            }
            
            log.info("✅ Validation réussie: {} réponses à traiter", submission.getAnswers().size());
            
            // 1. Enregistrer chaque réponse avec analyse détaillée
            List<StudentAnswerDetail> answerDetails = saveDetailedAnswers(submission);
            log.info("✅ {} réponses détaillées enregistrées", answerDetails.size());
            
            // 2. Calculer le résumé du test
            TestResultSummary summary = calculateTestSummary(submission, answerDetails, test);
            log.info("✅ Résumé calculé avec succès");
            
            // 3. Sauvegarder le résumé via JDBC (bypass Hibernate pour éviter erreurs JSONB/arrays)
            Long resultId = saveTestResultViaJdbc(summary);
            summary.setId(resultId);
            TestResultSummary savedSummary = summary;
            log.info("✅ Résumé sauvegardé avec ID: {} via JDBC native", savedSummary.getId());
            
            log.info("🎉 Test analysé avec succès. Score global: {}%", summary.getScoreGlobal());
            
            // 4. Convertir en TestResultSummaryDTO complet
            TestResultSummaryDTO fullDTO = convertToDTO(savedSummary, answerDetails);
            
            // 5. Renvoyer le DTO complet avec tous les champs (correctAnswers, totalErrors, etc.)
            return fullDTO;
            
        } catch (IllegalArgumentException e) {
            log.error("❌ Erreur de validation: {}", e.getMessage());
            throw e;
        } catch (Exception e) {
            log.error("❌ Erreur lors de l'analyse du test {}: {}", testId, e.getMessage(), e);
            throw new RuntimeException("Erreur lors de l'analyse du test: " + e.getMessage(), e);
        }
    }
    
    // Méthode convertToTestResultDTO supprimée car on renvoie désormais TestResultSummaryDTO complet
    
    /**
     * Enregistre les réponses détaillées avec analyse d'erreurs
     */
    private List<StudentAnswerDetail> saveDetailedAnswers(TestSubmissionDTO submission) {
        List<StudentAnswerDetail> details = new ArrayList<>();
        
        for (QuestionAnswerDTO answer : submission.getAnswers()) {
            try {
                // Récupérer la question avec son objectif (évite LazyInitializationException)
                Question question = questionRepository.findByIdWithObjective(answer.getQuestionId())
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
                .objectiveId(question.getObjective() != null ? question.getObjective().getId() : null)
                .objectiveCode(question.getObjective() != null ? question.getObjective().getCode() : null)
                .questionText(question.getQuestionText())
                .studentAnswer(answer.getStudentAnswer())
                .correctAnswer(question.getCorrectAnswer())
                .isCorrect(isCorrect)
                .errorType(isCorrect ? null : (question.getObjective() != null ? question.getObjective().getCompetencyDomain() : null))  // Basé sur objectif (1-b)
                .errorAnalysis(errorAnalysis)                            // Analyse fine (1-c + 6-b)
                .difficultyLevel(question.getDifficultyLevel())
                .timeSpentSeconds(answer.getTimeSpentSeconds())
                .pointsEarned(isCorrect ? question.getPoints() : 0.0)
                .maxPoints(question.getPoints())
                .createdAt(LocalDateTime.now())
                .build();
            
            details.add(detail);
            answerDetailRepository.save(detail);
            
            } catch (Exception e) {
                log.error("❌ Erreur lors du traitement de la réponse pour la question {}: {}", 
                    answer.getQuestionId(), e.getMessage());
                throw new RuntimeException("Erreur lors du traitement de la réponse: " + e.getMessage(), e);
            }
        }
        
        return details;
    }
    
    /**
     * Vérifie si la réponse est correcte
     * Une question sans réponse (null ou vide) est considérée comme fausse
     */
    private boolean checkAnswer(String studentAnswer, String correctAnswer) {
        // Vérifier si la réponse correcte existe
        if (correctAnswer == null) {
            return false;
        }
        
        // Vérifier si l'élève a donné une réponse
        // Une réponse null ou vide est considérée comme FAUSSE
        if (studentAnswer == null || studentAnswer.trim().isEmpty()) {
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
     * Calcule le résumé complet du test avec tous les champs JSONB
     */
    private TestResultSummary calculateTestSummary(
        TestSubmissionDTO submission, 
        List<StudentAnswerDetail> answerDetails,
        PlacementTest test
    ) {
        // 🐛 FIX: Utiliser le nombre total de questions du test au lieu de answerDetails.size()
        // Cela garantit que totalQuestions = 30 même si l'élève n'a pas répondu à toutes les questions
        int totalQuestions = test.getTotalQuestions();
        int correctAnswers = (int) answerDetails.stream().filter(StudentAnswerDetail::getIsCorrect).count();
        double scoreGlobal = (correctAnswers * 100.0) / totalQuestions;
        
        // ========== SCORES PAR DIFFICULTÉ ==========
        Map<String, Double> scoresByDifficulty = calculateScoresByDifficulty(answerDetails);
        Map<String, Integer> countsByDifficulty = calculateCountsByDifficulty(answerDetails);
        
        // ========== TEMPS ==========
        int totalTime = answerDetails.stream()
            .mapToInt(StudentAnswerDetail::getTimeSpentSeconds)
            .sum();
        double avgTime = totalTime / (double) totalQuestions;
        Map<String, Integer> timesByDifficulty = calculateTimesByDifficulty(answerDetails);
        
        // ========== ERREURS ==========
        List<Map<String, Object>> questionsAvecErreurs = buildQuestionsAvecErreurs(answerDetails);
        Map<String, Long> errorsByObjective = answerDetails.stream()
            .filter(a -> !a.getIsCorrect())
            .filter(a -> a.getObjectiveCode() != null)  // Filtrer les réponses sans objectif
            .collect(Collectors.groupingBy(
                StudentAnswerDetail::getObjectiveCode,
                Collectors.counting()
            ));
        
        String dominantErrorType = answerDetails.stream()
            .filter(a -> !a.getIsCorrect())
            .filter(a -> a.getErrorType() != null)  // Filtrer les erreurs sans type
            .collect(Collectors.groupingBy(
                StudentAnswerDetail::getErrorType,
                Collectors.counting()
            ))
            .entrySet().stream()
            .max(Map.Entry.comparingByValue())
            .map(Map.Entry::getKey)
            .orElse(null);
        
        // ========== OBJECTIFS PÉDAGOGIQUES ==========
        Map<String, Map<String, Object>> performanceParObjectif = new HashMap<>();
        List<String> objectifsMaitrises = new ArrayList<>();
        List<String> objectifsARenforcer = new ArrayList<>();
        
        try {
            performanceParObjectif = calculatePerformanceParObjectif(answerDetails);
            
            for (Map.Entry<String, Map<String, Object>> entry : performanceParObjectif.entrySet()) {
                Double score = (Double) entry.getValue().get("score");
                if (score != null) {
                    if (score >= 70.0) {
                        objectifsMaitrises.add(entry.getKey());
                    } else if (score < 50.0) {
                        objectifsARenforcer.add(entry.getKey());
                    }
                }
            }
        } catch (Exception e) {
            log.warn("Erreur lors du calcul des objectifs pédagogiques: {}", e.getMessage());
            // Continuer avec des listes vides
        }
        
        // ========== NIVEAU RECOMMANDÉ ==========
        String recommendedLevel = calculateRecommendedLevel(scoreGlobal, submission.getLevel());
        
        // Construire le résumé complet
        try {
            return TestResultSummary.builder()
                // Identifiants
                .studentId(submission.getStudentId())
                .testId(submission.getTestId())
                .subject(submission.getSubject())
                .level(submission.getLevel())
                
                // Scores globaux
                .scoreGlobal(scoreGlobal)
                .pourcentageReussite(scoreGlobal) // Alias
                .totalQuestions(totalQuestions)
                .correctAnswers(correctAnswers)
                .totalErrors(totalQuestions - correctAnswers)
                
                // Scores par difficulté
                .scoreEasy(scoresByDifficulty.get("easy"))
                .scoreMedium(scoresByDifficulty.get("medium"))
                .scoreHard(scoresByDifficulty.get("hard"))
                .nombreFacilesCorrectes(countsByDifficulty.get("easy_correct"))
                .nombreMoyennesCorrectes(countsByDifficulty.get("medium_correct"))
                .nombreDifficilesCorrectes(countsByDifficulty.get("hard_correct"))
                .totalFaciles(countsByDifficulty.get("easy_total"))
                .totalMoyennes(countsByDifficulty.get("medium_total"))
                .totalDifficiles(countsByDifficulty.get("hard_total"))
                
                // Erreurs (JSONB)
                .questionsAvecErreurs(objectMapper.writeValueAsString(questionsAvecErreurs))
                .errorsByObjective(convertToJsonb(errorsByObjective))
                .dominantErrorType(dominantErrorType)
                
                // Objectifs pédagogiques (JSONB) - Gérer le cas où c'est vide
                .performanceParObjectif(performanceParObjectif.isEmpty() ? "{}" : objectMapper.writeValueAsString(performanceParObjectif))
                .objectifsMaitrises(objectifsMaitrises) // Maintenant List<String> directement
                .objectifsARenforcer(objectifsARenforcer) // Maintenant List<String> directement
                
                // Temps
                .totalTimeSeconds(totalTime)
                .averageTimePerQuestion(avgTime)
                .tempsParDifficulte(objectMapper.writeValueAsString(timesByDifficulty))
                
                // Recommandation
                .recommendedLevel(recommendedLevel)
                
                // Métadonnées
                .testDate(LocalDateTime.now())
                .completed(true)
                .completedAt(LocalDateTime.now())
                .createdAt(LocalDateTime.now())
                .updatedAt(LocalDateTime.now())
                .build();
        } catch (Exception e) {
            log.error("Erreur lors de la conversion JSON: {}", e.getMessage());
            throw new RuntimeException("Erreur lors de la création du résumé", e);
        }
    }
    
    /**
     * Calcule les compteurs par difficulté (correct + total)
     */
    private Map<String, Integer> calculateCountsByDifficulty(List<StudentAnswerDetail> answers) {
        Map<String, Integer> counts = new HashMap<>();
        
        for (String difficulty : Arrays.asList("easy", "medium", "hard")) {
            List<StudentAnswerDetail> filtered = answers.stream()
                .filter(a -> difficulty.equals(a.getDifficultyLevel()))
                .collect(Collectors.toList());
            
            int total = filtered.size();
            int correct = (int) filtered.stream().filter(StudentAnswerDetail::getIsCorrect).count();
            
            counts.put(difficulty + "_total", total);
            counts.put(difficulty + "_correct", correct);
        }
        
        return counts;
    }
    
    /**
     * Calcule le temps moyen par difficulté
     */
    private Map<String, Integer> calculateTimesByDifficulty(List<StudentAnswerDetail> answers) {
        Map<String, Integer> times = new HashMap<>();
        
        for (String difficulty : Arrays.asList("easy", "medium", "hard")) {
            List<StudentAnswerDetail> filtered = answers.stream()
                .filter(a -> difficulty.equals(a.getDifficultyLevel()))
                .collect(Collectors.toList());
            
            if (!filtered.isEmpty()) {
                int avgTime = (int) filtered.stream()
                    .mapToInt(StudentAnswerDetail::getTimeSpentSeconds)
                    .average()
                    .orElse(0.0);
                String key = difficulty.equals("easy") ? "facile" : 
                             difficulty.equals("medium") ? "moyenne" : "difficile";
                times.put(key, avgTime);
            }
        }
        
        return times;
    }
    
    /**
     * Construit la liste des questions avec erreurs en format JSONB
     */
    private List<Map<String, Object>> buildQuestionsAvecErreurs(List<StudentAnswerDetail> answers) {
        return answers.stream()
            .filter(a -> !a.getIsCorrect())
            .map(a -> {
                Map<String, Object> error = new HashMap<>();
                error.put("question_id", a.getQuestionId());
                error.put("question_text", a.getQuestionText());
                error.put("student_answer", a.getStudentAnswer());
                error.put("correct_answer", a.getCorrectAnswer());
                error.put("difficulty_level", a.getDifficultyLevel());
                error.put("objective_code", a.getObjectiveCode());
                error.put("error_type", a.getErrorType());
                error.put("error_analysis", a.getErrorAnalysis());
                return error;
            })
            .collect(Collectors.toList());
    }
    
    /**
     * Calcule la performance par objectif pédagogique
     */
    private Map<String, Map<String, Object>> calculatePerformanceParObjectif(List<StudentAnswerDetail> answers) {
        return answers.stream()
            .filter(a -> a.getObjectiveCode() != null)  // Filtrer les réponses sans objectif
            .collect(Collectors.groupingBy(StudentAnswerDetail::getObjectiveCode))
            .entrySet().stream()
            .collect(Collectors.toMap(
                Map.Entry::getKey,
                entry -> {
                    List<StudentAnswerDetail> list = entry.getValue();
                    int total = list.size();
                    int correct = (int) list.stream().filter(StudentAnswerDetail::getIsCorrect).count();
                    double score = (correct * 100.0) / total;
                    
                    Map<String, Object> perf = new HashMap<>();
                    perf.put("correct", correct);
                    perf.put("total", total);
                    perf.put("score", Math.round(score * 10.0) / 10.0);
                    perf.put("titre", entry.getKey()); // Utiliser le code comme titre par défaut
                    
                    return perf;
                }
            ));
    }
    
    /**
     * Calcule le niveau recommandé basé sur le score
     */
    private String calculateRecommendedLevel(double score, String currentLevel) {
        if (currentLevel == null || currentLevel.isEmpty()) {
            log.warn("⚠️ Niveau actuel null ou vide, impossible de calculer le niveau recommandé");
            return null;
        }
        
        if (score >= 90.0) {
            // Excellent score -> niveau supérieur
            return suggestNextLevel(currentLevel);
        } else if (score < 50.0) {
            // Score faible -> niveau inférieur
            return suggestPreviousLevel(currentLevel);
        }
        // Score moyen -> même niveau
        return currentLevel;
    }
    
    /**
     * Suggère le niveau supérieur
     */
    private String suggestNextLevel(String level) {
        if (level == null || level.isEmpty()) {
            return null;
        }
        // Extraction du chiffre du niveau (ex: CE6 -> 6)
        String numStr = level.replaceAll("[^0-9]", "");
        if (!numStr.isEmpty()) {
            int num = Integer.parseInt(numStr);
            if (num < 9) {
                return level.replaceAll("[0-9]+", String.valueOf(num + 1));
            }
        }
        return level; // Si on ne peut pas déterminer, garder le même
    }
    
    /**
     * Suggère le niveau inférieur
     */
    private String suggestPreviousLevel(String level) {
        if (level == null || level.isEmpty()) {
            return null;
        }
        String numStr = level.replaceAll("[^0-9]", "");
        if (!numStr.isEmpty()) {
            int num = Integer.parseInt(numStr);
            if (num > 1) {
                return level.replaceAll("[0-9]+", String.valueOf(num - 1));
            }
        }
        return level;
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
     * Convertit entity en DTO complet avec parsing des champs JSONB
     */
    private TestResultSummaryDTO convertToDTO(TestResultSummary summary, List<StudentAnswerDetail> details) {
        return TestResultSummaryDTO.builder()
            // Identifiants
            .id(summary.getId())
            .studentId(summary.getStudentId())
            .testId(summary.getTestId())
            .subject(summary.getSubject())
            .level(summary.getLevel())
            
            // Scores globaux
            .scoreGlobal(summary.getScoreGlobal())
            .pourcentageReussite(summary.getPourcentageReussite())
            .totalQuestions(summary.getTotalQuestions())
            .correctAnswers(summary.getCorrectAnswers())
            .totalErrors(summary.getTotalErrors())
            
            // Scores par difficulté (mapper les noms pour le frontend)
            .scoreFacile(summary.getScoreEasy())
            .scoreMoyenne(summary.getScoreMedium())
            .scoreDifficile(summary.getScoreHard())
            .nombreFacilesCorrectes(summary.getNombreFacilesCorrectes())
            .nombreMoyennesCorrectes(summary.getNombreMoyennesCorrectes())
            .nombreDifficilesCorrectes(summary.getNombreDifficilesCorrectes())
            .totalFaciles(summary.getTotalFaciles())
            .totalMoyennes(summary.getTotalMoyennes())
            .totalDifficiles(summary.getTotalDifficiles())
            
            // Erreurs (parser JSONB)
            .questionsAvecErreurs(parseJsonToList(summary.getQuestionsAvecErreurs()))
            .errorsByObjective(parseJsonToMapInteger(summary.getErrorsByObjective()))
            .dominantErrorType(summary.getDominantErrorType())
            
            // Objectifs pédagogiques (parser JSONB et arrays)
            .performanceParObjectif(parseJsonToNestedMap(summary.getPerformanceParObjectif()))
            .objectifsMaitrises(summary.getObjectifsMaitrises()) // Déjà List<String> avec converter
            .objectifsARenforcer(summary.getObjectifsARenforcer()) // Déjà List<String> avec converter
            
            // Temps
            .totalTimeSeconds(summary.getTotalTimeSeconds())
            .averageTimePerQuestion(summary.getAverageTimePerQuestion())
            .tempsParDifficulte(parseJsonToMapInteger(summary.getTempsParDifficulte()))
            
            // Recommandation
            .recommendedLevel(summary.getRecommendedLevel())
            
            // Métadonnées
            .testDate(summary.getTestDate())
            .completedAt(summary.getCompletedAt())
            .completed(summary.getCompleted())
            .createdAt(summary.getCreatedAt())
            .updatedAt(summary.getUpdatedAt())
            
            // Détails
            .answerDetails(details)
            .build();
    }
    
    /**
     * Parse une chaîne JSON en List<Map<String, Object>>
     */
    private List<Map<String, Object>> parseJsonToList(String json) {
        if (json == null || json.trim().isEmpty()) {
            return new ArrayList<>();
        }
        try {
            return objectMapper.readValue(json, new TypeReference<List<Map<String, Object>>>() {});
        } catch (Exception e) {
            log.warn("Erreur lors du parsing JSON en List: {}", e.getMessage());
            return new ArrayList<>();
        }
    }
    
    /**
     * Parse une chaîne JSON en Map<String, Integer>
     */
    private Map<String, Integer> parseJsonToMapInteger(String json) {
        if (json == null || json.trim().isEmpty()) {
            return new HashMap<>();
        }
        try {
            return objectMapper.readValue(json, new TypeReference<Map<String, Integer>>() {});
        } catch (Exception e) {
            log.warn("Erreur lors du parsing JSON en Map<String, Integer>: {}", e.getMessage());
            return new HashMap<>();
        }
    }
    
    /**
     * Parse une chaîne JSON en Map<String, Map<String, Object>>
     */
    private Map<String, Map<String, Object>> parseJsonToNestedMap(String json) {
        if (json == null || json.trim().isEmpty()) {
            return new HashMap<>();
        }
        try {
            return objectMapper.readValue(json, new TypeReference<Map<String, Map<String, Object>>>() {});
        } catch (Exception e) {
            log.warn("Erreur lors du parsing JSON en Map imbriqué: {}", e.getMessage());
            return new HashMap<>();
        }
    }
    
    /**
     * Parse une chaîne JSON en List<String>
     */
    private List<String> parseJsonToListString(String json) {
        if (json == null || json.trim().isEmpty() || json.equals("[]")) {
            return new ArrayList<>();
        }
        try {
            return objectMapper.readValue(json, new TypeReference<List<String>>() {});
        } catch (Exception e) {
            log.warn("Erreur lors du parsing JSON en List<String>: {}", e.getMessage());
            return new ArrayList<>();
        }
    }
    
    /**
     * 🎯 MÉTHODE DÉFINITIVE pour sauvegarder test_results via JDBC
     * Utilise SQL natif pour garantir l'enregistrement de TOUTES les colonnes
     * ESSENTIEL pour le clustering IA qui nécessite toutes les données
     */
    private Long saveTestResultViaJdbc(TestResultSummary summary) throws JsonProcessingException {
        String sql = """
            INSERT INTO test_results (
                test_id, student_id, subject, level,
                score_global, pourcentage_reussite,
                total_questions, correct_answers, total_errors,
                score_facile, score_moyenne, score_difficile,
                nombre_faciles_correctes, nombre_moyennes_correctes, nombre_difficiles_correctes,
                total_faciles, total_moyennes, total_difficiles,
                questions_avec_erreurs, errors_by_objective, dominant_error_type,
                performance_par_objectif, objectifs_maitrises, objectifs_a_renforcer,
                total_time_seconds, average_time_per_question, temps_par_difficulte,
                recommended_level, test_date, completed, completed_at,
                created_at, updated_at, session_id
            ) VALUES (
                ?, ?, ?, ?,
                ?, ?,
                ?, ?, ?,
                ?, ?, ?,
                ?, ?, ?,
                ?, ?, ?,
                ?::jsonb, ?::jsonb, ?,
                ?::jsonb, ?::text, ?::text,
                ?, ?, ?::jsonb,
                ?, ?, ?, ?,
                ?, ?, ?
            ) RETURNING id
        """;
        
        // Conversion des listes en JSON pour les colonnes text
        String objectifsMaitrisesJson = summary.getObjectifsMaitrises() != null && !summary.getObjectifsMaitrises().isEmpty()
            ? objectMapper.writeValueAsString(summary.getObjectifsMaitrises())
            : "[]";
            
        String objectifsARenforcerJson = summary.getObjectifsARenforcer() != null && !summary.getObjectifsARenforcer().isEmpty()
            ? objectMapper.writeValueAsString(summary.getObjectifsARenforcer())
            : "[]";
        
        Long resultId = jdbcTemplate.queryForObject(sql, Long.class,
            // IDs et infos de base (4)
            summary.getTestId(),
            summary.getStudentId(),
            summary.getSubject(),
            summary.getLevel(),
            
            // Scores globaux (2)
            summary.getScoreGlobal(),
            summary.getPourcentageReussite(),
            
            // Questions (3)
            summary.getTotalQuestions(),
            summary.getCorrectAnswers(),
            summary.getTotalErrors(),
            
            // Scores par difficulté (3)
            summary.getScoreEasy(),
            summary.getScoreMedium(),
            summary.getScoreHard(),
            
            // Compteurs par difficulté (6)
            summary.getNombreFacilesCorrectes(),
            summary.getNombreMoyennesCorrectes(),
            summary.getNombreDifficilesCorrectes(),
            summary.getTotalFaciles(),
            summary.getTotalMoyennes(),
            summary.getTotalDifficiles(),
            
            // Erreurs JSONB (3)
            summary.getQuestionsAvecErreurs(),
            summary.getErrorsByObjective(),
            summary.getDominantErrorType(),
            
            // Objectifs JSONB + arrays (3)
            summary.getPerformanceParObjectif(),
            objectifsMaitrisesJson,
            objectifsARenforcerJson,
            
            // Temps (3)
            summary.getTotalTimeSeconds(),
            summary.getAverageTimePerQuestion(),
            summary.getTempsParDifficulte(),
            
            // Autres (6)
            summary.getRecommendedLevel(),
            summary.getTestDate(),
            summary.getCompleted(),
            summary.getCompletedAt(),
            LocalDateTime.now(),
            LocalDateTime.now(),
            summary.getSession() != null ? summary.getSession().getId() : null
        );
        
        log.info("✅ Test result sauvegardé via JDBC avec ID: {} - TOUTES les 33 colonnes enregistrées", resultId);
        return resultId;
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
            .filter(a -> a.getObjectiveCode() != null)  // Filtrer les réponses sans objectif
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
    
    /**
     * Récupère le résultat d'un test spécifique pour un étudiant
     */
    public TestResultDTO getTestResult(Long testId, Long studentId) {
        log.info("📊 Récupération du résultat du test {} pour l'étudiant {}", testId, studentId);
        
        Optional<TestResultSummary> resultOpt = resultSummaryRepository.findByTestIdAndStudentId(testId, studentId);
        
        if (resultOpt.isEmpty()) {
            log.warn("⚠️ Aucun résultat trouvé pour le test {} et l'étudiant {}", testId, studentId);
            return null;
        }
        
        TestResultSummary summary = resultOpt.get();
        return mapToTestResultDTO(summary);
    }
    
    /**
     * Récupère l'historique complet des tests d'un étudiant
     */
    public List<TestResultDTO> getStudentTestHistory(Long studentId) {
        log.info("📚 Récupération de l'historique des tests pour l'étudiant {}", studentId);
        
        List<TestResultSummary> summaries = resultSummaryRepository.findByStudentId(studentId);
        
        log.info("✅ {} test(s) trouvé(s) dans l'historique de l'étudiant {}", summaries.size(), studentId);
        
        return summaries.stream()
                .map(this::mapToTestResultDTO)
                .collect(Collectors.toList());
    }
    
    /**
     * Convertit une entité TestResultSummary en DTO
     */
    private TestResultDTO mapToTestResultDTO(TestResultSummary summary) {
        return TestResultDTO.builder()
                .id(summary.getId())
                .testId(summary.getTestId())
                .studentId(summary.getStudentId())
                .studentName(null) // Sera récupéré par le frontend si nécessaire
                .subject(summary.getSubject())
                .level(summary.getLevel())
                .scoreGlobal(summary.getScoreGlobal())
                .totalQuestions(summary.getTotalQuestions())
                .correctAnswers(summary.getCorrectAnswers())
                .totalErrors(summary.getTotalErrors())
                .totalTimeSeconds(summary.getTotalTimeSeconds())
                .recommendedLevel(summary.getRecommendedLevel())
                .completedAt(summary.getCompletedAt())
                .build();
    }
    
    public TestStatsDTO getTestStats(Long testId) {
        return TestStatsDTO.builder().build();
    }
    
    public List<StudentAnswerDetailDTO> getStudentAnswerDetails(Long testId, Long studentId) {
        List<StudentAnswerDetail> details = answerDetailRepository.findByStudentIdAndTestId(studentId, testId);
        
        return details.stream()
            .map(detail -> StudentAnswerDetailDTO.builder()
                .id(detail.getId())
                .studentId(detail.getStudentId())
                .testId(detail.getTestId())
                .questionId(detail.getQuestionId())
                .objectiveId(detail.getObjectiveId())
                .objectiveCode(detail.getObjectiveCode())
                .questionText(detail.getQuestionText())
                .studentAnswer(detail.getStudentAnswer())
                .correctAnswer(detail.getCorrectAnswer())
                .isCorrect(detail.getIsCorrect())
                .errorType(detail.getErrorType())
                .errorAnalysis(detail.getErrorAnalysis())
                .difficultyLevel(detail.getDifficultyLevel())
                .timeSpentSeconds(detail.getTimeSpentSeconds())
                .pointsEarned(detail.getPointsEarned())
                .maxPoints(detail.getMaxPoints())
                .createdAt(detail.getCreatedAt())
                .build())
            .collect(Collectors.toList());
    }
    
    /**
     * Vérifie si un élève a déjà passé un test spécifique
     * 
     * @param testId ID du test
     * @param studentId ID de l'élève
     * @return true si le test a déjà été complété, false sinon
     */
    public boolean hasStudentCompletedTest(Long testId, Long studentId) {
        try {
            if (testId == null || studentId == null) {
                log.warn("⚠️ hasStudentCompletedTest appelé avec testId={} ou studentId={} null", testId, studentId);
                return false;
            }
            
            boolean isPresent = resultSummaryRepository.findByTestIdAndStudentId(testId, studentId).isPresent();
            log.debug("✅ Test {} - Student {} : complété={}", testId, studentId, isPresent);
            return isPresent;
        } catch (Exception e) {
            log.error("❌ Erreur lors de la vérification de complétion du test {} pour l'élève {}: {}", 
                     testId, studentId, e.getMessage(), e);
            return false;
        }
    }
    
    /**
     * Récupère tous les résultats de tests avec les informations des élèves
     * Utilisé par le directeur pour voir tous les élèves qui ont passé des tests
     */
    public List<TestResultDTO> getAllTestResults() {
        List<TestResultSummary> results = resultSummaryRepository.findAllOrderByTestDateDesc();
        return results.stream()
            .map(this::convertSummaryToDTO)
            .collect(Collectors.toList());
    }
    
    /**
     * Récupère les résultats filtrés par matière
     */
    public List<TestResultDTO> getResultsBySubject(String subject) {
        List<TestResultSummary> results = resultSummaryRepository.findBySubjectOrderByTestDateDesc(subject);
        return results.stream()
            .map(this::convertSummaryToDTO)
            .collect(Collectors.toList());
    }
    
    /**
     * Récupère les résultats filtrés par niveau
     */
    public List<TestResultDTO> getResultsByLevel(String level) {
        List<TestResultSummary> results = resultSummaryRepository.findByLevelOrderByTestDateDesc(level);
        return results.stream()
            .map(this::convertSummaryToDTO)
            .collect(Collectors.toList());
    }
    
    /**
     * Convertit TestResultSummary en TestResultDTO
     */
    private TestResultDTO convertSummaryToDTO(TestResultSummary summary) {
        return TestResultDTO.builder()
            .id(summary.getId())
            .testId(summary.getTestId())
            .studentId(summary.getStudentId())
            .subject(summary.getSubject())
            .level(summary.getLevel())
            .scoreGlobal(summary.getScoreGlobal())
            .totalQuestions(summary.getTotalQuestions())
            .correctAnswers(summary.getCorrectAnswers())
            .totalErrors(summary.getTotalErrors())
            .totalTimeSeconds(summary.getTotalTimeSeconds())
            .recommendedLevel(summary.getRecommendedLevel())
            .completedAt(summary.getTestDate())
            .build();
    }
}

