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
public class AnswerValidationRequestDTO {
    @NotNull
    private Long questionId;
    
    @NotNull
    private String studentAnswer;
}

