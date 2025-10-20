package com.tarl.assessmentservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.time.LocalDateTime;
import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PlacementTestDTO {
    private Long id;
    private String level;
    private String subject;
    private String testName;
    private String description;
    private Boolean isActive;
    private Integer durationMinutes;
    private Double passingScore;
    private Integer totalQuestions;
    private Integer totalObjectives;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
    private Long createdBy;
    private List<ObjectiveDTO> objectives;
}

