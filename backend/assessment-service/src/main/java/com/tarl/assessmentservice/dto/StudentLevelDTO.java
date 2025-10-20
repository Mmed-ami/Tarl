package com.tarl.assessmentservice.dto;

import java.time.LocalDateTime;

/**
 * DTO pour transférer les informations de niveau d'un étudiant
 */
public class StudentLevelDTO {

    private Long id;
    private Long studentId;
    private String subject; // maths, français, arabe
    private String administrativeLevel;   // Niveau de classe réelle: CE1, CE2, CE3, CE4, CE5, CE6
    private String pedagogicalLevel;      // Niveau pédagogique basé sur les tests
    private LocalDateTime lastUpdated;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
    
    // Constructeurs
    public StudentLevelDTO() {
    }
    
    public StudentLevelDTO(Long id, Long studentId, String subject, String administrativeLevel, 
                          String pedagogicalLevel, LocalDateTime lastUpdated, LocalDateTime createdAt, 
                          LocalDateTime updatedAt) {
        this.id = id;
        this.studentId = studentId;
        this.subject = subject;
        this.administrativeLevel = administrativeLevel;
        this.pedagogicalLevel = pedagogicalLevel;
        this.lastUpdated = lastUpdated;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
    }
    
    // Getters et Setters
    public Long getId() { 
        return id; 
    }
    
    public void setId(Long id) { 
        this.id = id; 
    }
    
    public Long getStudentId() { 
        return studentId; 
    }
    
    public void setStudentId(Long studentId) { 
        this.studentId = studentId; 
    }
    
    public String getSubject() { 
        return subject; 
    }
    
    public void setSubject(String subject) { 
        this.subject = subject; 
    }
    
    public String getAdministrativeLevel() { 
        return administrativeLevel; 
    }
    
    public void setAdministrativeLevel(String administrativeLevel) { 
        this.administrativeLevel = administrativeLevel; 
    }
    
    public String getPedagogicalLevel() { 
        return pedagogicalLevel; 
    }
    
    public void setPedagogicalLevel(String pedagogicalLevel) { 
        this.pedagogicalLevel = pedagogicalLevel; 
    }
    
    public LocalDateTime getLastUpdated() { 
        return lastUpdated; 
    }
    
    public void setLastUpdated(LocalDateTime lastUpdated) { 
        this.lastUpdated = lastUpdated; 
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
    
    /**
     * Calcule le niveau effectif : pedagogicalLevel si disponible, sinon administrativeLevel
     * Cette propriété est calculée dynamiquement pour la compatibilité avec le frontend
     */
    public String getLevel() {
        if (pedagogicalLevel != null && !pedagogicalLevel.isEmpty()) {
            return pedagogicalLevel;
        }
        return administrativeLevel;
    }
}
