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
public class StudentAnswerDTO {
    private Long id;
    private Long sessionId;
    private Long questionId;
    private String questionText;
    private Long studentId;
    private String studentAnswer;
    private String correctAnswer;
    private Boolean isCorrect;
    private Integer timeSpentSeconds;
    private String difficultyLevel;
    private Integer objectiveNumber;
    private String objectiveTitle;
    private LocalDateTime answeredAt;
}

