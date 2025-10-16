package com.tarl.aiservice.dto;

import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class RegroupRequestDTO {
    @NotNull
    private Long classId;
    
    @NotNull
    private List<StudentFeatureDTO> students;
    
    @NotNull
    private Integer optimalGroupSize;
    
    @NotNull
    private String algorithm;
}

