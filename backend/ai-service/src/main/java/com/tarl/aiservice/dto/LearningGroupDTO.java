package com.tarl.aiservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.List;

/**
 * DTO représentant un groupe d'apprentissage (parcours)
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class LearningGroupDTO {
    
    private Long id;
    private Long classId;
    private String subject;
    private String level;
    
    // Identification du groupe
    private Integer groupNumber;       // 1, 2, 3
    private String groupName;          // "Parcours 1 - Renforcement"
    
    // Profil du groupe
    private String profileDescription; // Description des lacunes communes
    private Double averageScore;       // Score moyen du groupe
    private Double homogeneityScore;   // Score d'homogénéité du groupe
    private Integer studentCount;      // Nombre d'élèves
    
    // Liste des élèves
    private List<Long> studentIds;
    private List<StudentInfoDTO> students;  // Infos détaillées (optionnel)
    
    // Métadonnées
    private Boolean modifiedByTeacher;
    private LocalDateTime createdDate;
    private LocalDateTime createdAt;
    
    /**
     * DTO interne pour infos élève
     */
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class StudentInfoDTO {
        private Long studentId;
        private String firstName;
        private String lastName;
        private Double score;
        private String dominantError;
    }
}

