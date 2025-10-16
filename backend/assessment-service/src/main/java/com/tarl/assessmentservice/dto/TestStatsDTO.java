package com.tarl.assessmentservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TestStatsDTO {
    private Long testId;
    private Integer completedCount;
    private Double averageScore;
    private Double averageTime;
}

