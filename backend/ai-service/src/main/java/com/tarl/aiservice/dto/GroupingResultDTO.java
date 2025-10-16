package com.tarl.aiservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.List;

/**
 * DTO représentant le résultat complet du regroupement
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class GroupingResultDTO {
    
    // Les 3 groupes créés
    private List<LearningGroupDTO> groups;
    
    // Métriques globales
    private Integer totalStudents;
    private Double silhouetteScore;      // Qualité du clustering
    private String algorithmVersion;     // Ex: "KMeans_k3_v1.0"
    
    // Métadonnées
    private LocalDateTime createdDate;
    
    // Statistiques par groupe
    private GroupStatistics statistics;
    
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class GroupStatistics {
        private Integer group1Count;
        private Integer group2Count;
        private Integer group3Count;
        
        private Double group1AvgScore;
        private Double group2AvgScore;
        private Double group3AvgScore;
        
        private String group1MainLacune;
        private String group2MainLacune;
        private String group3MainLacune;
    }
}

