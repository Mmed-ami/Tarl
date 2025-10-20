package com.tarl.assessmentservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CreateObjectiveDTO {
    private Integer objectiveNumber;
    private String title;
    private String titleAr;
    private String description;
    private String code;
    private String competencyDomain;
}

