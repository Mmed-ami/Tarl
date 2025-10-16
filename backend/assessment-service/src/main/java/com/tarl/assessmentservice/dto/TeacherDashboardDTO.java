package com.tarl.assessmentservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TeacherDashboardDTO {
    private Long teacherId;
    private List<ClassStatsDTO> classStats;
    private List<PerformanceAlertDTO> alerts;
}

