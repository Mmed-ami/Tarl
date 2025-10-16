package com.tarl.assessmentservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PlacementTestDTO {
    private Long id;
    private String level;
    private String subject;
    private Integer questionCount;
    private Boolean isActive;
}

