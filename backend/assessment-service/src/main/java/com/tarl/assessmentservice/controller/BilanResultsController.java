package com.tarl.assessmentservice.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

/**
 * Controller pour la gestion des bilans de résultats (table test_results)
 * Endpoint : /api/bilans
 */
@RestController
@RequestMapping("/api/bilans")
public class BilanResultsController {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    /**
     * Récupère tous les bilans d'un élève
     * GET /api/bilans/student/{studentId}
     */
    @GetMapping("/student/{studentId}")
    public ResponseEntity<List<Map<String, Object>>> getStudentBilans(@PathVariable Long studentId) {
        String sql = """
            SELECT 
                id,
                student_id as "studentId",
                level AS niveau,
                subject AS matiere,
                score_global as "scoreGlobal",
                correct_answers AS bonnes_reponses,
                correct_answers as "correctAnswers",
                total_questions,
                total_questions as "totalQuestions",
                score_global AS score_pct,
                total_errors AS erreurs,
                total_errors as "totalErrors",
                score_facile,
                score_facile as "scoreFacile",
                score_moyenne,
                score_moyenne as "scoreMoyenne",
                score_difficile,
                score_difficile as "scoreDifficile",
                questions_avec_erreurs,
                questions_avec_erreurs as "questionsAvecErreurs",
                performance_par_objectif,
                performance_par_objectif as "performanceParObjectif",
                objectifs_maitrises,
                objectifs_maitrises as "objectifsMaitrises",
                objectifs_a_renforcer,
                objectifs_a_renforcer as "objectifsARenforcer",
                total_time_seconds AS temps_sec,
                total_time_seconds as "totalTimeSeconds",
                ROUND((total_time_seconds::NUMERIC / 60)::NUMERIC, 1) AS temps_min,
                average_time_per_question AS temps_moyen,
                average_time_per_question as "averageTimePerQuestion",
                test_date,
                test_date as "testDate",
                completed_at,
                completed_at as "completedAt"
            FROM test_results
            WHERE student_id = ?
            ORDER BY test_date DESC
        """;
        
        List<Map<String, Object>> bilans = jdbcTemplate.queryForList(sql, studentId);
        return ResponseEntity.ok(bilans);
    }

    /**
     * Récupère un bilan spécifique par ID
     * GET /api/bilans/{bilanId}
     */
    @GetMapping("/{bilanId}")
    public ResponseEntity<Map<String, Object>> getBilanById(@PathVariable Long bilanId) {
        String sql = """
            SELECT 
                id,
                student_id,
                student_id as "studentId",
                session_id,
                session_id as "sessionId",
                test_id,
                test_id as "testId",
                level AS niveau,
                subject AS matiere,
                score_global as "scoreGlobal",
                correct_answers AS bonnes_reponses,
                correct_answers as "correctAnswers",
                total_questions,
                total_questions as "totalQuestions",
                score_global AS score_pct,
                total_errors AS erreurs,
                total_errors as "totalErrors",
                score_facile,
                score_facile as "scoreFacile",
                score_moyenne,
                score_moyenne as "scoreMoyenne",
                score_difficile,
                score_difficile as "scoreDifficile",
                questions_avec_erreurs,
                questions_avec_erreurs as "questionsAvecErreurs",
                performance_par_objectif,
                performance_par_objectif as "performanceParObjectif",
                objectifs_maitrises,
                objectifs_maitrises as "objectifsMaitrises",
                objectifs_a_renforcer,
                objectifs_a_renforcer as "objectifsARenforcer",
                total_time_seconds AS temps_sec,
                total_time_seconds as "totalTimeSeconds",
                average_time_per_question AS temps_moyen,
                average_time_per_question as "averageTimePerQuestion",
                temps_par_difficulte,
                temps_par_difficulte as "tempsParDifficulte",
                test_date,
                test_date as "testDate",
                completed_at,
                completed_at as "completedAt"
            FROM test_results
            WHERE id = ?
        """;
        
        List<Map<String, Object>> result = jdbcTemplate.queryForList(sql, bilanId);
        if (result.isEmpty()) {
            return ResponseEntity.notFound().build();
        }
        
        return ResponseEntity.ok(result.get(0));
    }

    /**
     * Récupère les bilans par niveau et matière
     * GET /api/bilans/level/{level}/subject/{subject}
     */
    @GetMapping("/level/{level}/subject/{subject}")
    public ResponseEntity<List<Map<String, Object>>> getBilansByLevelAndSubject(
            @PathVariable String level,
            @PathVariable String subject) {
        
        String sql = """
            SELECT 
                id,
                student_id,
                correct_answers AS bonnes_reponses,
                total_questions,
                score_global AS score_pct,
                total_errors AS erreurs,
                total_time_seconds AS temps_sec,
                test_date
            FROM test_results
            WHERE level = ? AND subject = ?
            ORDER BY test_date DESC
        """;
        
        List<Map<String, Object>> bilans = jdbcTemplate.queryForList(sql, level, subject);
        return ResponseEntity.ok(bilans);
    }

    /**
     * Récupère les statistiques des bilans pour un niveau
     * GET /api/bilans/level/{level}/stats
     */
    @GetMapping("/level/{level}/stats")
    public ResponseEntity<Map<String, Object>> getLevelStats(@PathVariable String level) {
        String sql = """
            SELECT 
                COUNT(*) as total_bilans,
                AVG(score_global) as moyenne_score,
                AVG(total_errors) as moyenne_erreurs,
                AVG(total_time_seconds) as temps_moyen
            FROM test_results
            WHERE level = ?
        """;
        
        List<Map<String, Object>> result = jdbcTemplate.queryForList(sql, level);
        if (result.isEmpty()) {
            return ResponseEntity.notFound().build();
        }
        
        return ResponseEntity.ok(result.get(0));
    }

    /**
     * Récupère le dernier bilan d'un élève pour une matière
     * GET /api/bilans/student/{studentId}/subject/{subject}/latest
     */
    @GetMapping("/student/{studentId}/subject/{subject}/latest")
    public ResponseEntity<Map<String, Object>> getLatestBilan(
            @PathVariable Long studentId,
            @PathVariable String subject) {
        
        String sql = """
            SELECT 
                id,
                student_id,
                level AS niveau,
                subject AS matiere,
                correct_answers AS bonnes_reponses,
                total_questions,
                score_global AS score_pct,
                total_errors AS erreurs,
                score_facile,
                score_moyenne,
                score_difficile,
                questions_avec_erreurs,
                total_time_seconds AS temps_sec,
                test_date
            FROM test_results
            WHERE student_id = ? AND subject = ?
            ORDER BY test_date DESC
            LIMIT 1
        """;
        
        List<Map<String, Object>> result = jdbcTemplate.queryForList(sql, studentId, subject);
        if (result.isEmpty()) {
            return ResponseEntity.notFound().build();
        }
        
        return ResponseEntity.ok(result.get(0));
    }

    /**
     * Récupère les bilans de tous les élèves d'une classe
     * GET /api/bilans/class/{classId}
     */
    @GetMapping("/class/{classId}")
    public ResponseEntity<List<Map<String, Object>>> getClassBilans(@PathVariable String classId) {
        String sql = """
            SELECT 
                tr.id,
                tr.student_id,
                s.first_name,
                s.last_name,
                tr.level AS niveau,
                tr.subject AS matiere,
                tr.correct_answers AS bonnes_reponses,
                tr.total_questions,
                tr.score_global AS score_pct,
                tr.total_errors AS erreurs,
                tr.total_time_seconds AS temps_sec,
                tr.test_date
            FROM test_results tr
            JOIN students s ON tr.student_id = s.id
            WHERE s.class_level = ?
            ORDER BY tr.test_date DESC
        """;
        
        List<Map<String, Object>> bilans = jdbcTemplate.queryForList(sql, classId);
        return ResponseEntity.ok(bilans);
    }

    /**
     * Récupère les statistiques des bilans pour une classe
     * GET /api/bilans/class/{classId}/stats
     */
    @GetMapping("/class/{classId}/stats")
    public ResponseEntity<Map<String, Object>> getClassStats(@PathVariable String classId) {
        String sql = """
            SELECT 
                COUNT(DISTINCT tr.student_id) as total_eleves,
                COUNT(*) as total_bilans,
                AVG(tr.score_global) as moyenne_score,
                AVG(tr.total_errors) as moyenne_erreurs,
                AVG(tr.total_time_seconds) as temps_moyen,
                tr.subject as matiere,
                COUNT(*) as nombre_tests
            FROM test_results tr
            JOIN students s ON tr.student_id = s.id
            WHERE s.class_level = ?
            GROUP BY tr.subject
        """;
        
        List<Map<String, Object>> stats = jdbcTemplate.queryForList(sql, classId);
        
        Map<String, Object> response = new java.util.HashMap<>();
        response.put("stats_par_matiere", stats);
        
        // Stats globales
        String globalSql = """
            SELECT 
                COUNT(DISTINCT tr.student_id) as total_eleves,
                COUNT(*) as total_bilans,
                AVG(tr.score_global) as moyenne_score_global
            FROM test_results tr
            JOIN students s ON tr.student_id = s.id
            WHERE s.class_level = ?
        """;
        
        List<Map<String, Object>> globalStats = jdbcTemplate.queryForList(globalSql, classId);
        if (!globalStats.isEmpty()) {
            response.put("stats_globales", globalStats.get(0));
        }
        
        return ResponseEntity.ok(response);
    }

    /**
     * Récupère les bilans récents pour un enseignant
     * GET /api/bilans/teacher/recent?limit=10
     */
    @GetMapping("/teacher/recent")
    public ResponseEntity<List<Map<String, Object>>> getTeacherRecentBilans(
            @RequestParam(defaultValue = "10") int limit) {
        
        String sql = """
            SELECT 
                tr.id,
                tr.student_id,
                s.first_name,
                s.last_name,
                s.class_level as niveau,
                tr.subject AS matiere,
                tr.score_global AS score_pct,
                tr.total_errors AS erreurs,
                tr.test_date
            FROM test_results tr
            JOIN students s ON tr.student_id = s.id
            ORDER BY tr.test_date DESC
            LIMIT ?
        """;
        
        List<Map<String, Object>> bilans = jdbcTemplate.queryForList(sql, limit);
        return ResponseEntity.ok(bilans);
    }
}

