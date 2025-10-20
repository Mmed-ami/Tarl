package com.tarl.assessmentservice.service;

import com.tarl.assessmentservice.dto.SubjectStatsDTO;
import com.tarl.assessmentservice.dto.StudentResultDTO;
import com.tarl.assessmentservice.dto.StudentDetailedReportDTO;
import com.tarl.assessmentservice.entity.TestResultSummary;
import com.tarl.assessmentservice.repository.TestResultSummaryRepository;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.format.DateTimeFormatter;
import java.util.*;

/**
 * Service pour les rapports et statistiques de l'admin
 * Fournit les données pour AdminReportsPage.jsx
 */
@Service
@RequiredArgsConstructor
@Slf4j
public class AdminReportsService {

    private final TestResultSummaryRepository testResultRepository;
    private final JdbcTemplate jdbcTemplate;
    private final ObjectMapper objectMapper = new ObjectMapper();
    
    private static final DateTimeFormatter DATE_FORMATTER = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");

    /**
     * Récupère les statistiques par matière pour un niveau donné
     */
    @Transactional(readOnly = true)
    public List<SubjectStatsDTO> getStatsBySubject(String level) {
        log.info("Récupération des stats par matière pour le niveau: {}", level);
        
        String sql = """
            SELECT 
                subject,
                COUNT(*) as nb_tests,
                ROUND(AVG(score_global)::numeric, 2) as score_moyen,
                ROUND(AVG(correct_answers)::numeric, 2) as moy_bonnes,
                COUNT(DISTINCT student_id) as nb_eleves,
                MIN(score_global) as score_min,
                MAX(score_global) as score_max
            FROM test_results
            WHERE level = ? AND total_questions = 30
            GROUP BY subject
            ORDER BY subject
        """;
        
        try {
            List<SubjectStatsDTO> stats = jdbcTemplate.query(sql, 
                (rs, rowNum) -> SubjectStatsDTO.builder()
                    .subject(rs.getString("subject"))
                    .nbTests(rs.getInt("nb_tests"))
                    .scoreMoyen(rs.getDouble("score_moyen"))
                    .moyBonnes(rs.getDouble("moy_bonnes"))
                    .nbEleves(rs.getInt("nb_eleves"))
                    .scoreMin(rs.getDouble("score_min"))
                    .scoreMax(rs.getDouble("score_max"))
                    .level(level)
                    .build(),
                level
            );
            
            log.info("✅ {} matières trouvées pour {}", stats.size(), level);
            return stats;
            
        } catch (Exception e) {
            log.error("Erreur lors de la récupération des stats par matière: {}", e.getMessage(), e);
            return new ArrayList<>();
        }
    }

    /**
     * Récupère la liste des élèves ayant passé un test dans une matière donnée
     */
    @Transactional(readOnly = true)
    public List<StudentResultDTO> getResultsBySubject(String subject, String level) {
        log.info("Récupération des résultats pour {} {}", subject, level);
        
        String sql = """
            SELECT 
                tr.id,
                tr.student_id,
                tr.test_id,
                pt.test_name,
                tr.subject,
                tr.level,
                CAST(tr.score_global AS DECIMAL(10,2)) as score_global,
                tr.correct_answers,
                tr.total_questions,
                tr.recommended_level,
                TO_CHAR(tr.test_date, 'DD/MM/YYYY HH24:MI') as test_date
            FROM test_results tr
            JOIN placement_tests pt ON tr.test_id = pt.id
            WHERE tr.subject = ? 
              AND tr.level = ? 
              AND tr.total_questions = 30
            ORDER BY tr.test_date DESC
        """;
        
        try {
            List<StudentResultDTO> results = jdbcTemplate.query(sql,
                (rs, rowNum) -> StudentResultDTO.builder()
                    .id(rs.getLong("id"))
                    .studentId(rs.getLong("student_id"))
                    .studentName("Élève " + rs.getLong("student_id")) // Nom par défaut
                    .testId(rs.getLong("test_id"))
                    .testName(rs.getString("test_name"))
                    .subject(rs.getString("subject"))
                    .level(rs.getString("level"))
                    .scoreGlobal(rs.getDouble("score_global"))
                    .correctAnswers(rs.getInt("correct_answers"))
                    .totalQuestions(rs.getInt("total_questions"))
                    .recommendedLevel(rs.getString("recommended_level"))
                    .testDate(rs.getString("test_date"))
                    .build(),
                subject, level
            );
            
            log.info("✅ {} résultats trouvés pour {} {}", results.size(), subject, level);
            return results;
            
        } catch (Exception e) {
            log.error("Erreur lors de la récupération des résultats par matière: {}", e.getMessage(), e);
            return new ArrayList<>();
        }
    }

    /**
     * Récupère le rapport détaillé d'un élève pour une matière donnée
     */
    @Transactional(readOnly = true)
    public StudentDetailedReportDTO getStudentReport(Long studentId, String subject, String level) {
        log.info("Génération du rapport pour élève {} - {} {}", studentId, subject, level);
        
        String sql = """
            SELECT 
                tr.id,
                tr.student_id,
                tr.test_id,
                pt.test_name,
                tr.subject,
                tr.level,
                CAST(tr.score_global AS DECIMAL(10,2)) as score_global,
                tr.correct_answers,
                tr.total_questions,
                tr.recommended_level,
                TO_CHAR(tr.test_date, 'DD/MM/YYYY HH24:MI') as test_date,
                tr.objectifs_maitrises,
                tr.objectifs_a_renforcer,
                tr.score_facile,
                tr.score_moyenne,
                tr.score_difficile,
                tr.total_time_seconds,
                tr.average_time_per_question
            FROM test_results tr
            JOIN placement_tests pt ON tr.test_id = pt.id
            WHERE tr.student_id = ? 
              AND tr.subject = ? 
              AND tr.level = ?
              AND tr.total_questions = 30
            ORDER BY tr.test_date DESC
            LIMIT 1
        """;
        
        try {
            List<StudentDetailedReportDTO> reports = jdbcTemplate.query(sql,
                (rs, rowNum) -> {
                    // Parser les objectifs JSONB
                    List<String> objectifsMaitrises = parseJsonArray(rs.getString("objectifs_maitrises"));
                    List<String> objectifsARenforcer = parseJsonArray(rs.getString("objectifs_a_renforcer"));
                    
                    // Générer les recommandations
                    String recommendation = generateRecommendation(rs.getDouble("score_global"), objectifsARenforcer.size());
                    String parcoursSuggere = rs.getString("recommended_level");
                    
                    return StudentDetailedReportDTO.builder()
                        .studentId(rs.getLong("student_id"))
                        .studentName("Élève " + rs.getLong("student_id"))
                        .studentFirstName("Élève")
                        .studentLastName(String.valueOf(rs.getLong("student_id")))
                        .classLevel(rs.getString("level"))
                        .testId(rs.getLong("test_id"))
                        .testName(rs.getString("test_name"))
                        .subject(rs.getString("subject"))
                        .level(rs.getString("level"))
                        .testDate(rs.getString("test_date"))
                        .scoreGlobal(rs.getDouble("score_global"))
                        .correctAnswers(rs.getInt("correct_answers"))
                        .totalQuestions(rs.getInt("total_questions"))
                        .totalErrors(rs.getInt("total_questions") - rs.getInt("correct_answers"))
                        .recommendedLevel(parcoursSuggere)
                        .objectifsMaitrises(objectifsMaitrises)
                        .objectifsARenforcer(objectifsARenforcer)
                        .scoreFacile(rs.getObject("score_facile") != null ? rs.getDouble("score_facile") : null)
                        .scoreMoyenne(rs.getObject("score_moyenne") != null ? rs.getDouble("score_moyenne") : null)
                        .scoreDifficile(rs.getObject("score_difficile") != null ? rs.getDouble("score_difficile") : null)
                        .totalTimeSeconds(rs.getObject("total_time_seconds") != null ? rs.getInt("total_time_seconds") : null)
                        .avgTimePerQuestion(rs.getObject("average_time_per_question") != null ? rs.getDouble("average_time_per_question") : null)
                        .recommendation(recommendation)
                        .parcoursSuggere(parcoursSuggere)
                        .build();
                },
                studentId, subject, level
            );
            
            if (reports.isEmpty()) {
                log.warn("⚠️ Aucun rapport trouvé pour élève {} - {} {}", studentId, subject, level);
                return null;
            }
            
            log.info("✅ Rapport généré pour élève {}", studentId);
            return reports.get(0);
            
        } catch (Exception e) {
            log.error("Erreur lors de la génération du rapport élève: {}", e.getMessage(), e);
            return null;
        }
    }

    /**
     * Parse un tableau JSON depuis PostgreSQL
     */
    private List<String> parseJsonArray(String jsonString) {
        if (jsonString == null || jsonString.trim().isEmpty()) {
            return new ArrayList<>();
        }
        
        try {
            // Nettoyer le JSON (PostgreSQL retourne parfois avec des guillemets supplémentaires)
            String cleaned = jsonString.trim();
            if (cleaned.startsWith("\"") && cleaned.endsWith("\"")) {
                cleaned = cleaned.substring(1, cleaned.length() - 1);
            }
            
            // Parser avec Jackson
            return objectMapper.readValue(cleaned, objectMapper.getTypeFactory()
                .constructCollectionType(List.class, String.class));
                
        } catch (Exception e) {
            log.warn("Impossible de parser le JSON: {} - Erreur: {}", jsonString, e.getMessage());
            return new ArrayList<>();
        }
    }

    /**
     * Génère des recommandations personnalisées basées sur le score
     */
    private String generateRecommendation(Double score, int nbObjectifsARenforcer) {
        if (score >= 85) {
            return "Excellent niveau ! Cet élève peut suivre un parcours avancé avec des défis enrichissants.";
        } else if (score >= 70) {
            return "Bon niveau. Continuer le programme normal avec un suivi régulier.";
        } else if (score >= 50) {
            return "Niveau moyen. Renforcement ciblé nécessaire sur " + nbObjectifsARenforcer + " objectifs.";
        } else {
            return "Difficultés importantes. Soutien intensif et parcours de remédiation personnalisé recommandés.";
        }
    }
}

