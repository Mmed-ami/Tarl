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
public class TestSubmissionDTO {
    private Long testId;
    private Long studentId;
    private String subject;
    private String level;
    private List<QuestionAnswerDTO> answers;
}

