package com.tarl.authservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO pour le résumé d'une classe avec ses enseignants
 * Correspond à la vue SQL: view_classes_summary
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ClassSummaryDTO {
    
    /**
     * Nom de la classe (ex: "CE6-1", "6APG-1")
     */
    private String className;
    
    /**
     * Niveau scolaire (CE1, CE2, CE3, CE4, CE5, CE6)
     */
    private String level;
    
    /**
     * Nombre d'élèves actuels dans la classe
     */
    private Integer nbEleves;
    
    /**
     * Nombre maximum d'élèves
     */
    private Integer maxStudents;
    
    /**
     * Nom complet du professeur de mathématiques
     */
    private String profMaths;
    
    /**
     * Nom complet du professeur de français
     */
    private String profFrancais;
    
    /**
     * Nom complet du professeur d'arabe
     */
    private String profArabe;
    
    /**
     * Taux de remplissage de la classe (calculé)
     */
    public Double getTauxRemplissage() {
        if (maxStudents == null || maxStudents == 0) {
            return 0.0;
        }
        return (nbEleves != null ? nbEleves : 0) * 100.0 / maxStudents;
    }
}

