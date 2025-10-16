package com.tarl.aiservice.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;

/**
 * Association entre un groupe d'apprentissage et un élève
 */
@Entity
@Table(name = "learning_group_students")
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class LearningGroupStudent {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "group_id", nullable = false)
    private Long groupId;
    
    @Column(name = "student_id", nullable = false)
    private Long studentId;
    
    @Column(name = "assigned_date")
    private LocalDateTime assignedDate;
    
    @Column(name = "assigned_at")
    private LocalDateTime assignedAt;
    
    @Column(name = "manually_assigned")
    private Boolean manuallyAssigned;
    
    @Column(name = "assigned_by_teacher_id")
    private Long assignedByTeacherId;
    
    @Column(name = "student_score")
    private Double studentScore;
    
    @Column(name = "student_errors_profile", columnDefinition = "JSONB")
    private String studentErrorsProfile;
    
    @Column(name = "created_at")
    private LocalDateTime createdAt;
}

