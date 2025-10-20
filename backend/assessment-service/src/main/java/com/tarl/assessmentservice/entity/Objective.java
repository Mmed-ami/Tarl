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
 * Entité représentant un objectif pédagogique d'un test
 * Chaque test contient plusieurs objectifs (domaines de compétence)
 */
@Entity
@Table(name = "objectives")
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class Objective {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "placement_test_id", nullable = false)
    private PlacementTest placementTest;
    
    @Column(name = "objective_number", nullable = false)
    private Integer objectiveNumber; // Numéro d'ordre dans le test (1-10)
    
    @Column(name = "title", nullable = false, length = 500)
    private String title; // Titre de l'objectif
    
    @Column(name = "title_ar", length = 500)
    private String titleAr; // Titre en arabe
    
    @Column(name = "description", columnDefinition = "TEXT")
    private String description;
    
    @Column(name = "code", nullable = false, length = 50, unique = true)
    private String code; // Code unique (ex: CE2-MATH-OBJ-01)
    
    @Column(name = "competency_domain", length = 100)
    private String competencyDomain; // Domaine de compétence
    
    @Column(name = "created_at", nullable = false)
    @Builder.Default
    private LocalDateTime createdAt = LocalDateTime.now();
    
    @Column(name = "updated_at")
    private LocalDateTime updatedAt;
    
    // Relations
    @OneToMany(mappedBy = "objective", cascade = CascadeType.ALL, orphanRemoval = true)
    @OrderBy("difficultyOrder ASC")
    @Builder.Default
    private List<Question> questions = new ArrayList<>();
    
    @PreUpdate
    protected void onUpdate() {
        this.updatedAt = LocalDateTime.now();
    }
    
    // Méthodes utilitaires
    public void addQuestion(Question question) {
        questions.add(question);
        question.setObjective(this);
    }
    
    public void removeQuestion(Question question) {
        questions.remove(question);
        question.setObjective(null);
    }
}

