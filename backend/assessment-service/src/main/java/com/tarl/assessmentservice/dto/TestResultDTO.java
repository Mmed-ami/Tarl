package com.tarl.assessmentservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TestResultDTO {
    private Long id;
    private Long testId;
    private Long studentId;
    private String studentName;
    private Double scoreGlobal;
    private String recommendedLevel;
    private LocalDateTime completedAt;
}

