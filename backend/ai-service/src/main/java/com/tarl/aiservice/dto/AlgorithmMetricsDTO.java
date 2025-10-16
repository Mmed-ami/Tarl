package com.tarl.aiservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AlgorithmMetricsDTO {
    private String algorithm;
    private Double silhouetteScore;
    private Double homogeneityScore;
}

