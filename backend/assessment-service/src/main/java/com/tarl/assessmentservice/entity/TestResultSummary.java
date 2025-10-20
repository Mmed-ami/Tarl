package com.tarl.assessmentservice.entity;

import com.tarl.assessmentservice.converter.StringListConverter;
import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;

import java.time.LocalDateTime;
import java.util.List;

/**
 * Entité unifiée pour les résultats de tests
 * Fusion de test_results et bilan_results
 */
@Entity
@Table(name = "test_results")
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TestResultSummary {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @OneToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "session_id", unique = true)
    private TestSession session;
    
    @Column(name = "test_id")
    private Long testId;
    
    @Column(name = "student_id")
    private Long studentId;
    
    @Column(name = "subject")
    private String subject;
    
    @Column(name = "level")
    private String level;
    
    // ========== SCORES GLOBAUX ==========
    
    @Column(name = "score_global")
    private Double scoreGlobal;
    
    @Column(name = "pourcentage_reussite")
    private Double pourcentageReussite; // Alias de score_global
    
    @Column(name = "total_questions")
    private Integer totalQuestions;
    
    @Column(name = "correct_answers")
    private Integer correctAnswers;
    
    @Column(name = "total_errors")
    private Integer totalErrors;
    
    // ========== SCORES PAR DIFFICULTÉ ==========
    
    @Column(name = "score_facile")
    private Double scoreEasy;
    
    @Column(name = "score_moyenne")
    private Double scoreMedium;
    
    @Column(name = "score_difficile")
    private Double scoreHard;
    
    @Column(name = "nombre_faciles_correctes")
    private Integer nombreFacilesCorrectes;
    
    @Column(name = "nombre_moyennes_correctes")
    private Integer nombreMoyennesCorrectes;
    
    @Column(name = "nombre_difficiles_correctes")
    private Integer nombreDifficilesCorrectes;
    
    @Column(name = "total_faciles")
    private Integer totalFaciles;
    
    @Column(name = "total_moyennes")
    private Integer totalMoyennes;
    
    @Column(name = "total_difficiles")
    private Integer totalDifficiles;
    
    // ========== DÉTAILS DES ERREURS (JSONB) ==========
    
    @Column(name = "questions_avec_erreurs", columnDefinition = "jsonb")
    private String questionsAvecErreurs; // JSON: [{question_id, question_text, student_answer, correct_answer, ...}]
    
    @Column(name = "errors_by_objective", columnDefinition = "jsonb")
    private String errorsByObjective; // JSON: {"obj1": 2, "obj2": 1, ...}
    
    @Column(name = "dominant_error_type")
    private String dominantErrorType;
    
    // ========== PERFORMANCE PAR OBJECTIF (JSONB) ==========
    
    @Column(name = "performance_par_objectif", columnDefinition = "jsonb")
    private String performanceParObjectif; // JSON: {"obj1": {"correct": 2, "total": 3, "score": 66.7}, ...}
    
    @Convert(converter = StringListConverter.class)
    @Column(name = "objectifs_maitrises")
    private List<String> objectifsMaitrises; // JSON Array: ["NUM.1", "CALC.2", ...]
    
    @Convert(converter = StringListConverter.class)
    @Column(name = "objectifs_a_renforcer")
    private List<String> objectifsARenforcer; // JSON Array: ["GEO.1", "MES.3", ...]
    
    // ========== TEMPS ==========
    
    @Column(name = "total_time_seconds")
    private Integer totalTimeSeconds;
    
    @Column(name = "average_time_per_question")
    private Double averageTimePerQuestion;
    
    @Column(name = "temps_par_difficulte", columnDefinition = "jsonb")
    private String tempsParDifficulte; // JSON: {"facile": 45, "moyenne": 67, "difficile": 89}
    
    // ========== NIVEAU RECOMMANDÉ ==========
    
    @Column(name = "recommended_level")
    private String recommendedLevel;
    
    // ========== MÉTADONNÉES ==========
    
    @Column(name = "test_date")
    private LocalDateTime testDate;
    
    @Column(name = "completed")
    private Boolean completed;
    
    @Column(name = "completed_at")
    private LocalDateTime completedAt;
    
    @Column(name = "created_at")
    private LocalDateTime createdAt;
    
    @Column(name = "updated_at")
    private LocalDateTime updatedAt;
}

