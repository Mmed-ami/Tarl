package com.tarl.authservice.dto;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public class TarlGroupStudentDto {
    private Long id;
    private Long groupId;
    private Long studentId;
    private String studentFirstName;
    private String studentLastName;
    private String studentEmail;
    private String classLevel;
    private Long placementTestResultId;
    private LocalDateTime assignmentDate;
    private String assignmentReason;
    private BigDecimal entryScore;
    private BigDecimal currentProgress;
    private String status;
    private String notes;

    // Constructeurs
    public TarlGroupStudentDto() {}

    // Getters et Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Long getGroupId() { return groupId; }
    public void setGroupId(Long groupId) { this.groupId = groupId; }

    public Long getStudentId() { return studentId; }
    public void setStudentId(Long studentId) { this.studentId = studentId; }

    public String getStudentFirstName() { return studentFirstName; }
    public void setStudentFirstName(String studentFirstName) { this.studentFirstName = studentFirstName; }

    public String getStudentLastName() { return studentLastName; }
    public void setStudentLastName(String studentLastName) { this.studentLastName = studentLastName; }

    public String getStudentEmail() { return studentEmail; }
    public void setStudentEmail(String studentEmail) { this.studentEmail = studentEmail; }

    public String getClassLevel() { return classLevel; }
    public void setClassLevel(String classLevel) { this.classLevel = classLevel; }

    public Long getPlacementTestResultId() { return placementTestResultId; }
    public void setPlacementTestResultId(Long placementTestResultId) { 
        this.placementTestResultId = placementTestResultId; 
    }

    public LocalDateTime getAssignmentDate() { return assignmentDate; }
    public void setAssignmentDate(LocalDateTime assignmentDate) { this.assignmentDate = assignmentDate; }

    public String getAssignmentReason() { return assignmentReason; }
    public void setAssignmentReason(String assignmentReason) { this.assignmentReason = assignmentReason; }

    public BigDecimal getEntryScore() { return entryScore; }
    public void setEntryScore(BigDecimal entryScore) { this.entryScore = entryScore; }

    public BigDecimal getCurrentProgress() { return currentProgress; }
    public void setCurrentProgress(BigDecimal currentProgress) { this.currentProgress = currentProgress; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getNotes() { return notes; }
    public void setNotes(String notes) { this.notes = notes; }
}

