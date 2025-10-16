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
    
    @NotNull
    private String correctAnswer;
    
    @NotNull
    private String difficulty;
    
    @NotNull
    private String objectiveCode;
}

