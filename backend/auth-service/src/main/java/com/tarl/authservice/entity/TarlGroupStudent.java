package com.tarl.authservice.entity;

import jakarta.persistence.*;
import java.math.BigDecimal;
import java.time.LocalDateTime;

@Entity
@Table(name = "tarl_group_students")
public class TarlGroupStudent {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "group_id", nullable = false)
    private Long groupId;

    @Column(name = "student_id", nullable = false)
    private Long studentId;

    @Column(name = "student_first_name", length = 100)
    private String studentFirstName;

    @Column(name = "student_last_name", length = 100)
    private String studentLastName;

    @Column(name = "student_email", length = 255)
    private String studentEmail;

    @Column(name = "joined_at")
    private LocalDateTime joinedAt;

    @Column(name = "placement_test_result_id")
    private Long placementTestResultId;

    @Column(name = "assignment_date")
    private LocalDateTime assignmentDate;

    @Enumerated(EnumType.STRING)
    @Column(name = "assignment_reason", length = 20)
    private AssignmentReason assignmentReason = AssignmentReason.AUTO;

    @Column(name = "entry_score", precision = 5, scale = 2)
    private BigDecimal entryScore;

    @Column(name = "current_progress", precision = 5, scale = 2)
    private BigDecimal currentProgress = BigDecimal.ZERO;

    @Enumerated(EnumType.STRING)
    @Column(length = 20)
    private StudentStatus status = StudentStatus.ACTIVE;

    @Column(columnDefinition = "TEXT")
    private String notes;

    @Column(name = "created_at")
    private LocalDateTime createdAt;

    @Column(name = "updated_at")
    private LocalDateTime updatedAt;

    // Relations
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "group_id", insertable = false, updatable = false)
    private TarlGroup tarlGroup;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "student_id", insertable = false, updatable = false)
    private Student student;

    public enum AssignmentReason {
        AUTO, MANUAL, TEACHER_OVERRIDE
    }

    public enum StudentStatus {
        ACTIVE, TRANSFERRED, GRADUATED, INACTIVE
    }

    // Constructeurs
    public TarlGroupStudent() {
        this.createdAt = LocalDateTime.now();
        this.updatedAt = LocalDateTime.now();
        this.assignmentDate = LocalDateTime.now();
    }

    public TarlGroupStudent(Long groupId, Long studentId) {
        this();
        this.groupId = groupId;
        this.studentId = studentId;
    }

    // Getters et Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Long getGroupId() { return groupId; }
    public void setGroupId(Long groupId) { this.groupId = groupId; }

    public Long getStudentId() { return studentId; }
    public void setStudentId(Long studentId) { this.studentId = studentId; }

    public Long getPlacementTestResultId() { return placementTestResultId; }
    public void setPlacementTestResultId(Long placementTestResultId) { 
        this.placementTestResultId = placementTestResultId; 
    }

    public LocalDateTime getAssignmentDate() { return assignmentDate; }
    public void setAssignmentDate(LocalDateTime assignmentDate) { this.assignmentDate = assignmentDate; }

    public AssignmentReason getAssignmentReason() { return assignmentReason; }
    public void setAssignmentReason(AssignmentReason assignmentReason) { 
        this.assignmentReason = assignmentReason; 
    }

    public BigDecimal getEntryScore() { return entryScore; }
    public void setEntryScore(BigDecimal entryScore) { this.entryScore = entryScore; }

    public BigDecimal getCurrentProgress() { return currentProgress; }
    public void setCurrentProgress(BigDecimal currentProgress) { this.currentProgress = currentProgress; }

    public StudentStatus getStatus() { return status; }
    public void setStatus(StudentStatus status) { this.status = status; }

    public String getNotes() { return notes; }
    public void setNotes(String notes) { this.notes = notes; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }

    public LocalDateTime getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(LocalDateTime updatedAt) { this.updatedAt = updatedAt; }

    public TarlGroup getTarlGroup() { return tarlGroup; }
    public void setTarlGroup(TarlGroup tarlGroup) { this.tarlGroup = tarlGroup; }

    public Student getStudent() { return student; }
    public void setStudent(Student student) { this.student = student; }

    public String getStudentFirstName() { return studentFirstName; }
    public void setStudentFirstName(String studentFirstName) { this.studentFirstName = studentFirstName; }

    public String getStudentLastName() { return studentLastName; }
    public void setStudentLastName(String studentLastName) { this.studentLastName = studentLastName; }

    public String getStudentEmail() { return studentEmail; }
    public void setStudentEmail(String studentEmail) { this.studentEmail = studentEmail; }

    public LocalDateTime getJoinedAt() { return joinedAt; }
    public void setJoinedAt(LocalDateTime joinedAt) { this.joinedAt = joinedAt; }

    @PreUpdate
    public void preUpdate() {
        this.updatedAt = LocalDateTime.now();
    }
}

