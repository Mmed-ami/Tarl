package com.tarl.aiservice.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;

/**
 * Entité représentant un groupe d'apprentissage (parcours TARL)
 * Les élèves sont regroupés en 3 parcours selon leurs profils
 */
@Entity
@Table(name = "learning_groups")
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class LearningGroup {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "class_id", nullable = false)
    private Long classId;
    
    @Column(name = "subject", nullable = false, length = 50)
    private String subject;  // maths, arabe, français
    
    @Column(name = "level", nullable = false, length = 10)
    private String level;    // CE1-CE6
    
    @Column(name = "group_number", nullable = false)
    private Integer groupNumber;  // 1, 2, 3
    
    @Column(name = "group_name", length = 100)
    private String groupName;     // Ex: "Parcours 1 - Renforcement"
    
    @Column(name = "profile_description", columnDefinition = "TEXT")
    private String profileDescription;
    
    @Column(name = "dominant_errors", columnDefinition = "JSONB")
    private String dominantErrors;
    
    @Column(name = "average_score")
    private Double averageScore;
    
    @Column(name = "student_count")
    private Integer studentCount;
    
    @Column(name = "algorithm_version", length = 50)
    private String algorithmVersion;
    
    @Column(name = "cluster_centroid", columnDefinition = "JSONB")
    private String clusterCentroid;
    
    @Column(name = "silhouette_score")
    private Double silhouetteScore;
    
    @Column(name = "homogeneity_score")
    private Double homogeneityScore;
    
    @Column(name = "modified_by_teacher")
    private Boolean modifiedByTeacher;
    
    @Column(name = "modified_by_teacher_id")
    private Long modifiedByTeacherId;
    
    @Column(name = "modification_notes", columnDefinition = "TEXT")
    private String modificationNotes;
    
    @Column(name = "created_date")
    private LocalDateTime createdDate;
    
    @Column(name = "created_at")
    private LocalDateTime createdAt;
    
    @Column(name = "updated_at")
    private LocalDateTime updatedAt;
}

