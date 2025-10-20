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
public class LearningPathDTO {
    private Long id;
    private String level;
    private String subject;
    private Integer pathNumber;
    private String pathName;
    private String pathDescription;
    private List<String> objectives;
    private List<String> recommendedActivities;
    private Integer expectedDurationWeeks;
    private Boolean isActive;
    private String pathType; // "Renforcement des bases", "Consolidation intermédiaire", "Maîtrise et enrichissement"
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}

