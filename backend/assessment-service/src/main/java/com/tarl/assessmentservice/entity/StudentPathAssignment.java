package com.tarl.assessmentservice.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.time.LocalDateTime;

/**
 * Entité représentant l'affectation d'un élève à un parcours d'apprentissage
 * Basée sur l'analyse K-means des résultats de test
 */
@Entity
@Table(name = "student_path_assignments")
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class StudentPathAssignment {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "student_id", nullable = false)
    private Long studentId;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "learning_path_id", nullable = false)
    private LearningPath learningPath;
    
    @Column(name = "test_result_id", insertable = false, updatable = false)
    private Long testResultId;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "test_result_id")
    private TestResultSummary testResult; // Résultat ayant déclenché l'affectation
    
    @Column(name = "clustering_analysis_id", insertable = false, updatable = false)
    private Long clusteringAnalysisId;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "clustering_analysis_id")
    private ClusteringAnalysis clusteringAnalysis; // Analyse K-means associée
    
    @Column(name = "subject", nullable = false, length = 50)
    private String subject; // maths, arabe, francais
    
    @Column(name = "level", nullable = false, length = 10)
    private String level; // CE1-CE6
    
    @Column(name = "path_number", nullable = false)
    private Integer pathNumber; // 1, 2, ou 3
    
    @Column(name = "assigned_at", nullable = false)
    @Builder.Default
    private LocalDateTime assignedAt = LocalDateTime.now();
    
    @Column(name = "is_current")
    @Builder.Default
    private Boolean isCurrent = true; // Affectation actuelle
    
    @Column(name = "created_at", nullable = false)
    @Builder.Default
    private LocalDateTime createdAt = LocalDateTime.now();
    
    @Column(name = "updated_at")
    private LocalDateTime updatedAt;
    
    @PreUpdate
    protected void onUpdate() {
        this.updatedAt = LocalDateTime.now();
    }
    
    // Méthodes utilitaires
    public void deactivate() {
        this.isCurrent = false;
    }
    
    public boolean isActive() {
        return Boolean.TRUE.equals(this.isCurrent);
    }
    
    public String getPathType() {
        return learningPath != null ? learningPath.getPathType() : "Inconnu";
    }
}

