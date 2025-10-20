package com.tarl.assessmentservice.dto;

import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CreateTestDTO {
    @NotNull
    private String level;
    
    @NotNull
    private String subject;
    
    @NotNull
    private String testName;
    
    private String description;
    
    private Boolean isActive;
    
    private Integer durationMinutes;
    
    private Double passingScore;
}

