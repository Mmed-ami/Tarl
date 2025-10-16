package com.tarl.assessmentservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ClassStatsDTO {
    private Long classId;
    private Double averageScore;
    private Integer totalStudents;
    private Integer testsCompleted;
}

