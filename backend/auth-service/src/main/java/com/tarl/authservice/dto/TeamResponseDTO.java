package com.tarl.authservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

/**
 * DTO pour représenter une équipe pédagogique complète par niveau
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TeamResponseDTO {
    
    private Long id;
    private String level;
    private String academicYear;
    
    // Membres de l'équipe
    private TeamMemberDTO mathTeacher;
    private TeamMemberDTO frenchTeacher;
    private TeamMemberDTO arabicTeacher;
    
    // Statistiques
    private Integer numberOfClasses;
    private Integer numberOfStudents;
    private List<String> classNames;
    
    // Métadonnées
    private String createdAt;
    private String updatedAt;
}

