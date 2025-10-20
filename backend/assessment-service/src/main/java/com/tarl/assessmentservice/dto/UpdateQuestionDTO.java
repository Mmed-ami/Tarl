package com.tarl.assessmentservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class UpdateQuestionDTO {
    private String questionText;
    private String questionTextAr;
    private String correctAnswer;
    private String difficultyLevel;
    private String questionType;
    private String explanation;
    private String explanationAr;
    private Boolean isActive;
}

