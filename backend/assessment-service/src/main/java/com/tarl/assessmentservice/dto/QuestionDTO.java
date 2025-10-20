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
public class QuestionDTO {
    private Long id;
    private Long objectiveId;
    private String questionText;
    private String questionTextAr;
    private String questionType;
    private String difficultyLevel;
    private Integer difficultyOrder;
    private String correctAnswer;
    private String optionA;
    private String optionB;
    private String optionC;
    private String optionD;
    private List<String> options; // Tableau d'options pour le frontend
    private String explanation;
    private String explanationAr;
    private Double points;
    private Integer timeLimitSeconds;
    private String imageUrl;
    private Boolean isActive;
}
