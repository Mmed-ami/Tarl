package com.tarl.aiservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class GroupStatsDTO {
    private Long groupId;
    private String groupName;
    private Integer studentCount;
    private Double averageScore;
    private String level;
    private String subject;
}

