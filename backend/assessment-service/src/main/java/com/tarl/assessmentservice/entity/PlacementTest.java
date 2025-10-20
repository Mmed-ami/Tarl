package com.tarl.assessmentservice.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

/**
 * Entité représentant un test de positionnement
 * Un test est spécifique à un niveau (CE1-CE6) et une matière (Mathématiques, Français, Arabe)
 */
@Entity
@Table(name = "placement_tests", 
       uniqueConstraints = @UniqueConstraint(columnNames = {"level", "subject"}))
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PlacementTest {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(nullable = false, length = 10)
    private String level; // CE1, CE2, CE3, CE4, CE5, CE6
    
    @Column(nullable = false, length = 50)
    private String subject; // Mathématiques, Français, Arabe
    
    @Column(name = "test_name", nullable = false, length = 200)
    private String testName;
    
    @Column(name = "description", columnDefinition = "TEXT")
    private String description;
    
    @Column(name = "is_active", nullable = false)
    @Builder.Default
    private Boolean isActive = true;
    
    @Column(name = "duration_minutes")
    private Integer durationMinutes; // Durée estimée en minutes
    
    @Column(name = "passing_score")
    private Double passingScore; // Score minimum de réussite (%)
    
    @Column(name = "created_at", nullable = false)
    @Builder.Default
    private LocalDateTime createdAt = LocalDateTime.now();
    
    @Column(name = "updated_at")
    private LocalDateTime updatedAt;
    
    @Column(name = "created_by")
    private Long createdBy; // ID de l'utilisateur créateur
    
    // Relations
    @OneToMany(mappedBy = "placementTest", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<Objective> objectives = new ArrayList<>();
    
    @PreUpdate
    protected void onUpdate() {
        this.updatedAt = LocalDateTime.now();
    }
    
    // Méthodes utilitaires
    public void addObjective(Objective objective) {
        objectives.add(objective);
        objective.setPlacementTest(this);
    }
    
    public void removeObjective(Objective objective) {
        objectives.remove(objective);
        objective.setPlacementTest(null);
    }
    
    public int getTotalQuestions() {
        return objectives.stream()
                .mapToInt(obj -> obj.getQuestions().size())
                .sum();
    }
}

