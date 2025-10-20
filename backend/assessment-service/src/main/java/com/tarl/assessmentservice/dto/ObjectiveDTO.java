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
public class ObjectiveDTO {
    private Long id;
    private Long placementTestId;
    private Integer objectiveNumber;
    private String title;
    private String titleAr;
    private String description;
    private String code;
    private String competencyDomain;
    private Integer totalQuestions;
    private List<QuestionDTO> questions;
}

