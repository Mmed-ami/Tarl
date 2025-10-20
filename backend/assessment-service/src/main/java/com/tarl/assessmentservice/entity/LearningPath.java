package com.tarl.assessmentservice.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.time.LocalDateTime;

/**
 * Entité représentant un parcours d'apprentissage différencié
 * 3 parcours par niveau/matière : bases, intermédiaire, avancé
 */
@Entity
@Table(name = "learning_paths",
       uniqueConstraints = @UniqueConstraint(columnNames = {"level", "subject", "path_number"}))
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class LearningPath {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "level", nullable = false, length = 10)
    private String level; // CE1-CE6
    
    @Column(name = "subject", nullable = false, length = 50)
    private String subject; // maths, arabe, francais
    
    @Column(name = "path_number", nullable = false)
    private Integer pathNumber; // 1, 2, ou 3
    
    @Column(name = "path_name", nullable = false, length = 200)
    private String pathName;
    
    @Column(name = "path_description", columnDefinition = "TEXT")
    private String pathDescription;
    
    @Column(name = "objectives", columnDefinition = "TEXT[]")
    private String[] objectives; // Tableau d'objectifs
    
    @Column(name = "recommended_activities", columnDefinition = "TEXT[]")
    private String[] recommendedActivities; // Activités recommandées
    
    @Column(name = "expected_duration_weeks")
    private Integer expectedDurationWeeks; // Durée estimée en semaines
    
    @Column(name = "is_active", nullable = false)
    @Builder.Default
    private Boolean isActive = true;
    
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
    public boolean isBasePath() {
        return pathNumber != null && pathNumber == 1;
    }
    
    public boolean isIntermediatePath() {
        return pathNumber != null && pathNumber == 2;
    }
    
    public boolean isAdvancedPath() {
        return pathNumber != null && pathNumber == 3;
    }
    
    public String getPathType() {
        if (isBasePath()) return "Renforcement des bases";
        if (isIntermediatePath()) return "Consolidation intermédiaire";
        if (isAdvancedPath()) return "Maîtrise et enrichissement";
        return "Inconnu";
    }
}

