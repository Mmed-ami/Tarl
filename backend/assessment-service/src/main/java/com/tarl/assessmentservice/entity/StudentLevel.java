package com.tarl.assessmentservice.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

/**
 * Entité pour stocker le niveau actuel d'un étudiant dans chaque matière.
 * Le niveau est déterminé par les résultats des tests de positionnement.
 */
@Entity
@Table(name = "student_levels")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class StudentLevel {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "student_id", nullable = false)
    private Long studentId;

    @Column(name = "subject", nullable = false, length = 50)
    private String subject; // maths, français, arabe

    @Column(name = "administrative_level", nullable = false, length = 10)
    private String administrativeLevel; // Niveau de classe réelle: CE1, CE2, CE3, CE4, CE5, CE6

    @Column(name = "pedagogical_level", length = 10)
    private String pedagogicalLevel; // Niveau pédagogique basé sur les tests: CE1, CE2, CE3, CE4, CE5, CE6

    @Column(name = "last_updated")
    private LocalDateTime lastUpdated;

    @Column(name = "created_at")
    private LocalDateTime createdAt;

    @Column(name = "updated_at")
    private LocalDateTime updatedAt;

    @PrePersist
    protected void onCreate() {
        createdAt = LocalDateTime.now();
        updatedAt = LocalDateTime.now();
        lastUpdated = LocalDateTime.now();
    }

    @PreUpdate
    protected void onUpdate() {
        updatedAt = LocalDateTime.now();
        lastUpdated = LocalDateTime.now();
    }
}

