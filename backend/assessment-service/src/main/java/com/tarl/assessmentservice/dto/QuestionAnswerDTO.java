package com.tarl.assessmentservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class QuestionAnswerDTO {
    private Long questionId;
    private String studentAnswer;
    private Boolean isCorrect;
    private Integer timeSpentSeconds;
    private String errorType;
}

