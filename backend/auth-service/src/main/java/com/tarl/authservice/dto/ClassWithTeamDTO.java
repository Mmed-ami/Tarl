package com.tarl.authservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

/**
 * DTO pour une classe complète avec son équipe pédagogique
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ClassWithTeamDTO {
    
    /**
     * ID de la classe
     */
    private Long classId;
    
    /**
     * Nom de la classe (ex: "CE6-1", "6APG-1")
     */
    private String className;
    
    /**
     * Niveau scolaire (CE1, CE2, CE3, CE4, CE5, CE6)
     */
    private String level;
    
    /**
     * Numéro de groupe (1, 2, 3, 4, 5)
     */
    private Integer groupNumber;
    
    /**
     * Nombre maximum d'élèves
     */
    private Integer maxStudents;
    
    /**
     * Nombre d'élèves actuels
     */
    private Integer currentStudents;
    
    /**
     * Année scolaire (ex: "2024-2025")
     */
    private String academicYear;
    
    /**
     * ID de l'équipe pédagogique assignée (FK vers level_teams)
     */
    private Long levelTeamId;
    
    /**
     * Liste des enseignants de cette classe (3 enseignants: Maths, Français, Arabe)
     */
    private List<TeamMemberDTO> teachers;
    
    /**
     * Taux de remplissage de la classe (calculé)
     */
    public Double getTauxRemplissage() {
        if (maxStudents == null || maxStudents == 0) {
            return 0.0;
        }
        return (currentStudents != null ? currentStudents : 0) * 100.0 / maxStudents;
    }
    
    /**
     * Nombre de places disponibles (calculé)
     */
    public Integer getPlacesDisponibles() {
        if (maxStudents == null) {
            return 0;
        }
        return maxStudents - (currentStudents != null ? currentStudents : 0);
    }
}

