package com.tarl.assessmentservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class UpdateTestDTO {
    private String level;
    private String subject;
    private String testName;
    private String description;
    private Boolean isActive;
    private Integer durationMinutes;
    private Double passingScore;
}

