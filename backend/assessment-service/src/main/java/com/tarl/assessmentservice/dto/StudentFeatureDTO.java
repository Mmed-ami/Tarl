package com.tarl.assessmentservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Map;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class StudentFeatureDTO {
    private Long studentId;
    private String studentName;
    private Double scoreGlobal;
    private Map<String, Double> objectiveScores;
    private String dominantErrorType;
}

