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
 * Entité représentant une session de test
 * Une session est créée lorsqu'un élève commence un test
 */
@Entity
@Table(name = "test_sessions")
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TestSession {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "student_id", nullable = false)
    private Long studentId;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "test_id", nullable = false)
    private PlacementTest test;
    
    @Column(name = "subject", nullable = false, length = 50)
    private String subject; // maths, arabe, francais
    
    @Column(name = "level", nullable = false, length = 10)
    private String level; // CE1-CE6
    
    @Column(name = "session_status", length = 20)
    @Builder.Default
    private String sessionStatus = "in_progress"; // in_progress, completed, abandoned
    
    @Column(name = "started_at", nullable = false)
    @Builder.Default
    private LocalDateTime startedAt = LocalDateTime.now();
    
    @Column(name = "completed_at")
    private LocalDateTime completedAt;
    
    @Column(name = "total_time_seconds")
    @Builder.Default
    private Integer totalTimeSeconds = 0;
    
    @Column(name = "created_at", nullable = false)
    @Builder.Default
    private LocalDateTime createdAt = LocalDateTime.now();
    
    @Column(name = "updated_at")
    private LocalDateTime updatedAt;
    
    // Relations
    @OneToMany(mappedBy = "session", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<StudentAnswer> answers = new ArrayList<>();
    
    @OneToOne(mappedBy = "session", cascade = CascadeType.ALL, orphanRemoval = true)
    private TestResultSummary result;
    
    @PreUpdate
    protected void onUpdate() {
        this.updatedAt = LocalDateTime.now();
    }
    
    // Méthodes utilitaires
    public void addAnswer(StudentAnswer answer) {
        answers.add(answer);
        answer.setSession(this);
    }
    
    public void complete() {
        this.sessionStatus = "completed";
        this.completedAt = LocalDateTime.now();
    }
    
    public void abandon() {
        this.sessionStatus = "abandoned";
        this.completedAt = LocalDateTime.now();
    }
    
    public boolean isCompleted() {
        return "completed".equals(this.sessionStatus);
    }
    
    public boolean isInProgress() {
        return "in_progress".equals(this.sessionStatus);
    }
    
    public int getAnswerCount() {
        return answers != null ? answers.size() : 0;
    }
}

