package com.tarl.assessmentservice.dto;

import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CreateQuestionDTO {
    @NotNull
    private String questionText;
    
    private String questionTextAr;
    
    @NotNull
    private String correctAnswer;
    
    @NotNull
    private String difficultyLevel;
    
    @NotNull
    private String questionType;
    
    private String optionA;
    private String optionB;
    private String optionC;
    private String optionD;
    
    private String explanation;
    private String explanationAr;
    
    private Double points;
}

