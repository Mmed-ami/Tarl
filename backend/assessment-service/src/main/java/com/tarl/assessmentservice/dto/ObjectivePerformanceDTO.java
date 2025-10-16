package com.tarl.assessmentservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ObjectivePerformanceDTO {
    private String objectiveCode;
    private Double averageScore;
    private Integer studentsCount;
}

