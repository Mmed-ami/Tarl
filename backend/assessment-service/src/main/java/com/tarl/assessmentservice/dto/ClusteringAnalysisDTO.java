package com.tarl.assessmentservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.time.LocalDateTime;
import java.util.Map;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ClusteringAnalysisDTO {
    private Long id;
    private Long testResultId;
    private Long studentId;
    private String subject;
    private String level;
    private Map<String, Object> features; // Features utilisées pour le clustering
    private Integer clusterAssigned; // 1, 2, ou 3
    private Double confidenceScore; // 0.0 - 1.0
    private String confidenceLevel; // "HAUTE", "MOYENNE", "BASSE"
    private String algorithmVersion;
    private LocalDateTime analysisDate;
    
    // Features détaillées (pour affichage)
    private Double scoreGlobal;
    private Double scoreFacile;
    private Double scoreMoyenne;
    private Double scoreDifficile;
    private Double tempsMoyen;
    private Integer erreursTotales;
}

