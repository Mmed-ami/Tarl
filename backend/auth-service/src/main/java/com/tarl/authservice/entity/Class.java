package com.tarl.authservice.entity;

import jakarta.persistence.*;
import java.time.LocalDateTime;

/**
 * Entité représentant une classe scolaire
 * Correspond à la table classes dans la base de données
 */
@Entity
@Table(name = "classes")
public class Class {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "class_name", nullable = false, length = 50)
    private String className;
    
    @Column(length = 10)
    private String level;  // CE1, CE2, CE3, CE4, CE5, CE6
    
    @Column(name = "group_number")
    private Integer groupNumber;
    
    @Column(name = "max_students")
    private Integer maxStudents;
    
    @Column(name = "current_students")
    private Integer currentStudents;
    
    @Column(length = 100)
    private String school;
    
    @Column(name = "academic_year", length = 20)
    private String academicYear;
    
    @Column(length = 20)
    private String status;
    
    @Column(name = "level_team_id")
    private Long levelTeamId;  // FK vers level_teams
    
    @Column(name = "created_at")
    private LocalDateTime createdAt;
    
    @Column(name = "updated_at")
    private LocalDateTime updatedAt;
    
    // Constructeurs
    public Class() {
        this.createdAt = LocalDateTime.now();
        this.updatedAt = LocalDateTime.now();
    }
    
    public Class(String className, String level, Integer groupNumber) {
        this();
        this.className = className;
        this.level = level;
        this.groupNumber = groupNumber;
    }
    
    // Getters et Setters
    public Long getId() {
        return id;
    }
    
    public void setId(Long id) {
        this.id = id;
    }
    
    public String getClassName() {
        return className;
    }
    
    public void setClassName(String className) {
        this.className = className;
    }
    
    public String getLevel() {
        return level;
    }
    
    public void setLevel(String level) {
        this.level = level;
    }
    
    public Integer getGroupNumber() {
        return groupNumber;
    }
    
    public void setGroupNumber(Integer groupNumber) {
        this.groupNumber = groupNumber;
    }
    
    public Integer getMaxStudents() {
        return maxStudents;
    }
    
    public void setMaxStudents(Integer maxStudents) {
        this.maxStudents = maxStudents;
    }
    
    public Integer getCurrentStudents() {
        return currentStudents;
    }
    
    public void setCurrentStudents(Integer currentStudents) {
        this.currentStudents = currentStudents;
    }
    
    public String getSchool() {
        return school;
    }
    
    public void setSchool(String school) {
        this.school = school;
    }
    
    public String getAcademicYear() {
        return academicYear;
    }
    
    public void setAcademicYear(String academicYear) {
        this.academicYear = academicYear;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    public Long getLevelTeamId() {
        return levelTeamId;
    }
    
    public void setLevelTeamId(Long levelTeamId) {
        this.levelTeamId = levelTeamId;
    }
    
    public LocalDateTime getCreatedAt() {
        return createdAt;
    }
    
    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }
    
    public LocalDateTime getUpdatedAt() {
        return updatedAt;
    }
    
    public void setUpdatedAt(LocalDateTime updatedAt) {
        this.updatedAt = updatedAt;
    }
    
    @PreUpdate
    public void preUpdate() {
        this.updatedAt = LocalDateTime.now();
    }
}

