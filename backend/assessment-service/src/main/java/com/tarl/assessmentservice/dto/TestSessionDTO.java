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
public class TestSessionDTO {
    private Long id;
    private Long studentId;
    private Long testId;
    private String testName;
    private String subject;
    private String level;
    private String sessionStatus;
    private LocalDateTime startedAt;
    private LocalDateTime completedAt;
    private Integer totalTimeSeconds;
    private Integer answerCount;
    private Integer totalQuestions;
}

