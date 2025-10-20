package com.tarl.assessmentservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO pour les statistiques par matière
 * Utilisé pour l'affichage du dashboard des rapports admin
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class SubjectStatsDTO {
    
    private String subject;           // Mathématiques, Français, Arabe
    private Integer nbTests;          // Nombre de tests passés
    private Double scoreMoyen;        // Score moyen de la classe
    private Double moyBonnes;         // Moyenne de bonnes réponses
    private Integer nbEleves;         // Nombre d'élèves ayant passé le test
    private Double scoreMin;          // Score minimum
    private Double scoreMax;          // Score maximum
    private String level;             // Niveau (CE6, etc.)
}

