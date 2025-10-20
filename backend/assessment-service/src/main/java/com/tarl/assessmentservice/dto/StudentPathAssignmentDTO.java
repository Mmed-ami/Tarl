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
public class StudentPathAssignmentDTO {
    private Long id;
    private Long studentId;
    private String studentName; // À enrichir depuis le service user
    private Long learningPathId;
    private String pathName;
    private String pathDescription;
    private Long testResultId;
    private Double testScore; // Score du test ayant déclenché l'affectation
    private Long clusteringAnalysisId;
    private String subject;
    private String level;
    private Integer pathNumber;
    private String pathType;
    private LocalDateTime assignedAt;
    private Boolean isCurrent;
}

