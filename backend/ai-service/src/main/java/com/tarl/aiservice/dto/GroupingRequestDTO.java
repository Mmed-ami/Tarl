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
public class GroupingRequestDTO {
    @NotNull
    private List<StudentFeatureDTO> students;
    
    @NotNull
    private Integer optimalGroupSize;
    
    @NotNull
    private String algorithm;
    
    @NotNull
    private Long classId;
    
    @NotNull
    private String level;
    
    @NotNull
    private String subject;
}

