package com.tarl.assessmentservice.service;

import com.tarl.assessmentservice.dto.StudentBilanDTO;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;

/**
 * Service pour la gestion des bilans de résultats
 */
@Service
@RequiredArgsConstructor
@Slf4j
public class BilanResultsService {

    private final JdbcTemplate jdbcTemplate;

    /**
     * Récupère tous les bilans d'un étudiant
     */
    public List<StudentBilanDTO> getStudentBilans(Long studentId) {
        String sql = """
            SELECT 
                id,
                student_id,
                session_id,
                test_id,
                level,
                subject,
                score_global,
                correct_answers,
                total_questions,
                total_errors,
                score_facile,
                score_moyenne,
                score_difficile,
                errors_by_objective,
                scores_by_objective,
                total_time_seconds,
                average_time_per_question,
                test_date,
                completed_at
            FROM test_results
            WHERE student_id = ?
            ORDER BY test_date DESC
        """;
        
        return jdbcTemplate.query(sql, this::mapRowToStudentBilan, studentId);
    }

    /**
     * Récupère un bilan spécifique par ID
     */
    public StudentBilanDTO getBilanById(Long bilanId) {
        String sql = """
            SELECT 
                id,
                student_id,
                session_id,
                test_id,
                level,
                subject,
                score_global,
                correct_answers,
                total_questions,
                total_errors,
                score_facile,
                score_moyenne,
                score_difficile,
                errors_by_objective,
                scores_by_objective,
                total_time_seconds,
                average_time_per_question,
                test_date,
                completed_at
            FROM test_results
            WHERE id = ?
        """;
        
        List<StudentBilanDTO> results = jdbcTemplate.query(sql, this::mapRowToStudentBilan, bilanId);
        return results.isEmpty() ? null : results.get(0);
    }

    /**
     * Récupère les bilans par niveau et matière
     */
    public List<StudentBilanDTO> getBilansByLevelAndSubject(String level, String subject) {
        String sql = """
            SELECT 
                id,
                student_id,
                session_id,
                test_id,
                level,
                subject,
                score_global,
                correct_answers,
                total_questions,
                total_errors,
                score_facile,
                score_moyenne,
                score_difficile,
                errors_by_objective,
                scores_by_objective,
                total_time_seconds,
                average_time_per_question,
                test_date,
                completed_at
            FROM test_results
            WHERE level = ? AND subject = ?
            ORDER BY test_date DESC
        """;
        
        return jdbcTemplate.query(sql, this::mapRowToStudentBilan, level, subject);
    }

    /**
     * Récupère les bilans d'une classe
     */
    public List<StudentBilanDTO> getClassBilans(String classLevel) {
        String sql = """
            SELECT 
                tr.id,
                tr.student_id,
                tr.session_id,
                tr.test_id,
                tr.level,
                tr.subject,
                tr.score_global,
                tr.correct_answers,
                tr.total_questions,
                tr.total_errors,
                tr.score_facile,
                tr.score_moyenne,
                tr.score_difficile,
                tr.errors_by_objective,
                tr.scores_by_objective,
                tr.total_time_seconds,
                tr.average_time_per_question,
                tr.test_date,
                tr.completed_at
            FROM test_results tr
            JOIN students s ON tr.student_id = s.id
            WHERE s.class_level = ?
            ORDER BY tr.test_date DESC
        """;
        
        return jdbcTemplate.query(sql, this::mapRowToStudentBilan, classLevel);
    }

    /**
     * Mappe une ligne de résultat vers un StudentBilanDTO
     */
    private StudentBilanDTO mapRowToStudentBilan(ResultSet rs, int rowNum) throws SQLException {
        return StudentBilanDTO.builder()
                .id(rs.getLong("id"))
                .studentId(rs.getLong("student_id"))
                .sessionId(rs.getLong("session_id"))
                .testId(rs.getLong("test_id"))
                .subject(rs.getString("subject"))
                .level(rs.getString("level"))
                .scoreGlobal(rs.getDouble("score_global"))
                .totalQuestions(rs.getInt("total_questions"))
                .correctAnswers(rs.getInt("correct_answers"))
                .totalErrors(rs.getInt("total_errors"))
                .scoreFacile(rs.getDouble("score_facile"))
                .scoreMoyenne(rs.getDouble("score_moyenne"))
                .scoreDifficile(rs.getDouble("score_difficile"))
                .errorsByObjective(parseJsonToMap(rs.getString("errors_by_objective")))
                .performanceParObjectif(parseJsonToObjectMap(rs.getString("scores_by_objective")))
                .totalTimeSeconds(rs.getInt("total_time_seconds"))
                .averageTimePerQuestion(rs.getDouble("average_time_per_question"))
                .testDate(rs.getTimestamp("test_date").toLocalDateTime())
                .completedAt(rs.getTimestamp("completed_at") != null ? 
                    rs.getTimestamp("completed_at").toLocalDateTime() : null)
                .build();
    }

    /**
     * Parse une chaîne JSON vers une Map<String, Integer>
     */
    @SuppressWarnings("unchecked")
    private Map<String, Integer> parseJsonToMap(String json) {
        if (json == null || json.trim().isEmpty()) {
            return Map.of();
        }
        try {
            // Simple parsing - dans un vrai projet, utiliser Jackson ou Gson
            return Map.of(); // Placeholder
        } catch (Exception e) {
            log.warn("Erreur lors du parsing JSON: {}", json, e);
            return Map.of();
        }
    }

    /**
     * Parse une chaîne JSON vers une Map<String, Object>
     */
    @SuppressWarnings("unchecked")
    private Map<String, Object> parseJsonToObjectMap(String json) {
        if (json == null || json.trim().isEmpty()) {
            return Map.of();
        }
        try {
            // Simple parsing - dans un vrai projet, utiliser Jackson ou Gson
            return Map.of(); // Placeholder
        } catch (Exception e) {
            log.warn("Erreur lors du parsing JSON: {}", json, e);
            return Map.of();
        }
    }
}
