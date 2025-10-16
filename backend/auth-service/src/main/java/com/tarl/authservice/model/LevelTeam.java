package com.tarl.authservice.model;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import jakarta.persistence.*;
import java.time.LocalDateTime;

/**
 * Entité représentant une équipe pédagogique par niveau
 * Correspond à la table level_teams dans la base de données
 */
@Entity
@Table(name = "level_teams")
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class LevelTeam {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(nullable = false, length = 10)
    private String level;
    
    @Column(name = "math_teacher_id")
    private Long mathTeacherId;
    
    @Column(name = "french_teacher_id")
    private Long frenchTeacherId;
    
    @Column(name = "arabic_teacher_id")
    private Long arabicTeacherId;
    
    @Column(name = "academic_year", length = 20)
    private String academicYear;
    
    @Column(name = "created_at", updatable = false)
    private LocalDateTime createdAt;
    
    @Column(name = "updated_at")
    private LocalDateTime updatedAt;
    
    @PrePersist
    protected void onCreate() {
        createdAt = LocalDateTime.now();
        updatedAt = LocalDateTime.now();
        if (academicYear == null) {
            academicYear = "2024-2025";
        }
    }
    
    @PreUpdate
    protected void onUpdate() {
        updatedAt = LocalDateTime.now();
    }
}

