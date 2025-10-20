package com.tarl.assessmentservice.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;
import java.time.LocalDateTime;
import java.util.Map;

/**
 * Entité représentant l'analyse K-means des résultats de test
 * Permet l'affectation intelligente aux parcours différenciés
 */
@Entity
@Table(name = "clustering_analysis")
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ClusteringAnalysis {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "test_result_id", nullable = false)
    private TestResultSummary testResult;
    
    @Column(name = "student_id", nullable = false)
    private Long studentId;
    
    @Column(name = "subject", nullable = false, length = 50)
    private String subject; // maths, arabe, francais
    
    @Column(name = "level", nullable = false, length = 10)
    private String level; // CE1-CE6
    
    /**
     * Features utilisées pour le clustering (format JSON)
     * Exemple: {
     *   "score_global": 75.5,
     *   "score_facile": 90.0,
     *   "score_moyenne": 70.0,
     *   "score_difficile": 50.0,
     *   "temps_moyen": 45.5,
     *   "erreurs_totales": 8,
     *   "scores_objectifs": [66.7, 100, 33.3, ...]
     * }
     */
    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "features", columnDefinition = "jsonb", nullable = false)
    private Map<String, Object> features;
    
    @Column(name = "cluster_assigned", nullable = false)
    private Integer clusterAssigned; // 1, 2, ou 3 → Parcours 1, 2, ou 3
    
    @Column(name = "confidence_score")
    private Double confidenceScore; // Niveau de confiance (0.0 - 1.0)
    
    @Column(name = "algorithm_version", length = 50)
    @Builder.Default
    private String algorithmVersion = "kmeans-v1";
    
    @Column(name = "analysis_date", nullable = false)
    @Builder.Default
    private LocalDateTime analysisDate = LocalDateTime.now();
    
    @Column(name = "created_at", nullable = false)
    @Builder.Default
    private LocalDateTime createdAt = LocalDateTime.now();
    
    // Méthodes utilitaires
    public boolean isHighConfidence() {
        return confidenceScore != null && confidenceScore >= 0.8;
    }
    
    public boolean isMediumConfidence() {
        return confidenceScore != null && confidenceScore >= 0.5 && confidenceScore < 0.8;
    }
    
    public boolean isLowConfidence() {
        return confidenceScore != null && confidenceScore < 0.5;
    }
    
    public String getConfidenceLevel() {
        if (isHighConfidence()) return "HAUTE";
        if (isMediumConfidence()) return "MOYENNE";
        if (isLowConfidence()) return "BASSE";
        return "INCONNUE";
    }
    
    public Double getFeatureValue(String featureName) {
        if (features == null) return null;
        Object value = features.get(featureName);
        if (value instanceof Number) {
            return ((Number) value).doubleValue();
        }
        return null;
    }
}

