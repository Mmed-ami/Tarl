package com.tarl.assessmentservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class StudentAnswerDetailDTO {
    private Long questionId;
    private String questionText;
    private String studentAnswer;
    private String correctAnswer;
    private Boolean isCorrect;
    private String errorType;
}

