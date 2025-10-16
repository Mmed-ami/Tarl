package com.tarl.authservice.dto;

/**
 * DTO pour le résumé d'un groupe pédagogique (utilisé dans le dashboard enseignant)
 */
public class GroupSummaryDto {
    private Long id;
    private String name;
    private Integer studentCount;
    private String level; // Débutant, Intermédiaire, Avancé
    private String subject;
    private Double averageProgress;
    private String description;

    // Constructeurs
    public GroupSummaryDto() {}

    public GroupSummaryDto(Long id, String name, Integer studentCount, 
                          String level, String subject, Double averageProgress) {
        this.id = id;
        this.name = name;
        this.studentCount = studentCount;
        this.level = level;
        this.subject = subject;
        this.averageProgress = averageProgress;
    }

    // Getters et Setters
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public Integer getStudentCount() {
        return studentCount;
    }

    public void setStudentCount(Integer studentCount) {
        this.studentCount = studentCount;
    }

    public String getLevel() {
        return level;
    }

    public void setLevel(String level) {
        this.level = level;
    }

    public String getSubject() {
        return subject;
    }

    public void setSubject(String subject) {
        this.subject = subject;
    }

    public Double getAverageProgress() {
        return averageProgress;
    }

    public void setAverageProgress(Double averageProgress) {
        this.averageProgress = averageProgress;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }
}

