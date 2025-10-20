package com.tarl.assessmentservice.service;

import com.tarl.assessmentservice.dto.ObjectiveDTO;
import com.tarl.assessmentservice.dto.PlacementTestDTO;
import com.tarl.assessmentservice.dto.QuestionDTO;
import com.tarl.assessmentservice.entity.Objective;
import com.tarl.assessmentservice.entity.PlacementTest;
import com.tarl.assessmentservice.entity.Question;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

/**
 * Service de mapping entre les entités et les DTOs
 */
@Service
public class PlacementTestMapperService {
    
    /**
     * Convertit une entité PlacementTest en DTO
     */
    public PlacementTestDTO toDTO(PlacementTest test) {
        if (test == null) return null;
        
        return PlacementTestDTO.builder()
                .id(test.getId())
                .level(test.getLevel())
                .subject(test.getSubject())
                .testName(test.getTestName())
                .description(test.getDescription())
                .isActive(test.getIsActive())
                .durationMinutes(test.getDurationMinutes())
                .passingScore(test.getPassingScore())
                .totalQuestions(test.getTotalQuestions())
                .totalObjectives(test.getObjectives().size())
                .createdAt(test.getCreatedAt())
                .updatedAt(test.getUpdatedAt())
                .createdBy(test.getCreatedBy())
                .build();
    }
    
    /**
     * Convertit une entité PlacementTest en DTO avec les objectifs
     */
    public PlacementTestDTO toDTOWithObjectives(PlacementTest test) {
        if (test == null) return null;
        
        PlacementTestDTO dto = toDTO(test);
        
        if (test.getObjectives() != null && !test.getObjectives().isEmpty()) {
            List<ObjectiveDTO> objectiveDTOs = test.getObjectives().stream()
                    .map(this::toDTO)
                    .collect(Collectors.toList());
            dto.setObjectives(objectiveDTOs);
        }
        
        return dto;
    }
    
    /**
     * Convertit une entité PlacementTest en DTO avec objectifs et questions
     */
    public PlacementTestDTO toDTOComplete(PlacementTest test) {
        if (test == null) return null;
        
        PlacementTestDTO dto = toDTO(test);
        
        if (test.getObjectives() != null && !test.getObjectives().isEmpty()) {
            List<ObjectiveDTO> objectiveDTOs = test.getObjectives().stream()
                    .map(this::toDTOWithQuestions)
                    .collect(Collectors.toList());
            dto.setObjectives(objectiveDTOs);
        }
        
        return dto;
    }
    
    /**
     * Convertit une entité Objective en DTO
     */
    public ObjectiveDTO toDTO(Objective objective) {
        if (objective == null) return null;
        
        return ObjectiveDTO.builder()
                .id(objective.getId())
                .placementTestId(objective.getPlacementTest() != null ? 
                    objective.getPlacementTest().getId() : null)
                .objectiveNumber(objective.getObjectiveNumber())
                .title(objective.getTitle())
                .titleAr(objective.getTitleAr())
                .description(objective.getDescription())
                .code(objective.getCode())
                .competencyDomain(objective.getCompetencyDomain())
                .build();
    }
    
    /**
     * Convertit une entité Objective en DTO avec ses questions
     */
    public ObjectiveDTO toDTOWithQuestions(Objective objective) {
        if (objective == null) return null;
        
        ObjectiveDTO dto = toDTO(objective);
        
        if (objective.getQuestions() != null && !objective.getQuestions().isEmpty()) {
            List<QuestionDTO> questionDTOs = objective.getQuestions().stream()
                    .map(this::toDTO)
                    .collect(Collectors.toList());
            dto.setQuestions(questionDTOs);
        }
        
        return dto;
    }
    
    /**
     * Convertit une entité Question en DTO
     */
    public QuestionDTO toDTO(Question question) {
        if (question == null) return null;
        
        return QuestionDTO.builder()
                .id(question.getId())
                .objectiveId(question.getObjective() != null ? 
                    question.getObjective().getId() : null)
                .questionText(question.getQuestionText())
                .questionTextAr(question.getQuestionTextAr())
                .questionType(question.getQuestionType())
                .difficultyLevel(question.getDifficultyLevel())
                .difficultyOrder(question.getDifficultyOrder())
                .correctAnswer(question.getCorrectAnswer())
                .optionA(question.getOptionA())
                .optionB(question.getOptionB())
                .optionC(question.getOptionC())
                .optionD(question.getOptionD())
                .explanation(question.getExplanation())
                .explanationAr(question.getExplanationAr())
                .points(question.getPoints())
                .timeLimitSeconds(question.getTimeLimitSeconds())
                .imageUrl(question.getImageUrl())
                .isActive(question.getIsActive())
                .build();
    }
    
    /**
     * Convertit une liste de tests en DTOs
     */
    public List<PlacementTestDTO> toDTOs(List<PlacementTest> tests) {
        if (tests == null) return List.of();
        return tests.stream()
                .map(this::toDTO)
                .collect(Collectors.toList());
    }
    
    /**
     * Convertit une liste d'objectifs en DTOs
     */
    public List<ObjectiveDTO> objectivesToDTOs(List<Objective> objectives) {
        if (objectives == null) return List.of();
        return objectives.stream()
                .map(this::toDTO)
                .collect(Collectors.toList());
    }
    
    /**
     * Convertit une liste d'objectifs en DTOs avec questions
     */
    public List<ObjectiveDTO> objectivesToDTOsWithQuestions(List<Objective> objectives) {
        if (objectives == null) return List.of();
        return objectives.stream()
                .map(this::toDTOWithQuestions)
                .collect(Collectors.toList());
    }
    
    /**
     * Convertit une liste de questions en DTOs
     */
    public List<QuestionDTO> questionsToDTOs(List<Question> questions) {
        if (questions == null) return List.of();
        return questions.stream()
                .map(this::toDTO)
                .collect(Collectors.toList());
    }
}

