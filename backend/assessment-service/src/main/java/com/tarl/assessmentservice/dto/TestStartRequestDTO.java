package com.tarl.assessmentservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO pour démarrer une nouvelle session de test
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TestStartRequestDTO {
    private Long studentId;
    private Long testId;
    private String subject; // maths, arabe, francais
    private String level; // CE1-CE6
}

