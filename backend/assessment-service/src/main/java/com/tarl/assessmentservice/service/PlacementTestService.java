package com.tarl.assessmentservice.service;

import com.tarl.assessmentservice.dto.*;
import com.tarl.assessmentservice.entity.PlacementTest;
import com.tarl.assessmentservice.entity.Objective;
import com.tarl.assessmentservice.entity.Question;
import com.tarl.assessmentservice.repository.PlacementTestRepository;
import com.tarl.assessmentservice.repository.QuestionRepository;
import com.tarl.assessmentservice.util.StringNormalizer;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
public class PlacementTestService {

    private final PlacementTestRepository placementTestRepository;
    private final QuestionRepository questionRepository;

    @Transactional(readOnly = true)
    public List<PlacementTestDTO> getAllTests() {
        log.info("Fetching all placement tests");
        
        List<PlacementTest> tests = placementTestRepository.findAll();
        log.debug("Found {} tests", tests.size());
        
        return tests.stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public PlacementTestDTO getTestByLevelAndSubject(String level, String subject) {
        log.info("Fetching test for level: {} and subject: {}", level, subject);
        
        // Normaliser les paramètres pour recherche insensible à la casse
        String normalizedLevel = StringNormalizer.toProperLevelName(level);
        String normalizedSubject = StringNormalizer.toProperSubjectName(subject);
        
        log.debug("Normalized parameters - level: {} -> {}, subject: {} -> {}", 
                 level, normalizedLevel, subject, normalizedSubject);
        
        Optional<PlacementTest> testOpt = placementTestRepository
                .findByLevelAndSubjectWithObjectivesAndQuestions(normalizedLevel, normalizedSubject);
        
        if (testOpt.isEmpty()) {
            log.debug("No test found for level: {} and subject: {}", normalizedLevel, normalizedSubject);
            return null;
        }
        
        PlacementTest test = testOpt.get();
        
        // Charger les questions dans une 2ème requête pour éviter MultipleBagFetchException
        if (test.getId() != null && !test.getObjectives().isEmpty()) {
            List<Objective> objectivesWithQuestions = placementTestRepository
                    .findObjectivesWithQuestionsByTestId(test.getId());
            log.debug("Loaded {} objectives with questions for test {}", 
                     objectivesWithQuestions.size(), test.getId());
        }
        
        return convertToDTO(test);
    }

    @Transactional(readOnly = true)
    public List<QuestionDTO> getTestQuestions(Long testId) {
        log.info("Fetching questions for test: {}", testId);
        
        List<Question> questions = questionRepository.findActiveByPlacementTestId(testId);
        return questions.stream()
                .map(this::convertQuestionToDTO)
                .collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public List<PlacementTestDTO> getAvailableTests(String level) {
        log.info("Fetching available tests for level: {}", level);
        
        // Normaliser le niveau
        String normalizedLevel = StringNormalizer.toProperLevelName(level);
        log.debug("Normalized level: {} -> {}", level, normalizedLevel);
        
        List<PlacementTest> tests = placementTestRepository.findByLevelAndIsActiveTrue(normalizedLevel);
        return tests.stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
    }

    public TestStatsDTO getTestStats(Long testId) {
        // TODO: Implementation
        return TestStatsDTO.builder().build();
    }

    public PlacementTestDTO createTest(CreateTestDTO dto) {
        // TODO: Implementation
        return PlacementTestDTO.builder().build();
    }

    public PlacementTestDTO updateTest(Long testId, UpdateTestDTO dto) {
        // TODO: Implementation
        return PlacementTestDTO.builder().build();
    }

    public void deleteTest(Long testId) {
        // TODO: Implementation
    }

    @Transactional(readOnly = true)
    public List<ObjectiveDTO> getTestObjectives(Long testId) {
        log.info("Fetching objectives for test: {}", testId);
        
        return placementTestRepository.findByIdWithObjectives(testId)
                .map(test -> test.getObjectives().stream()
                        .map(this::convertObjectiveToDTO)
                        .collect(Collectors.toList()))
                .orElse(List.of());
    }

    // Helper methods for conversion
    private PlacementTestDTO convertToDTO(PlacementTest test) {
        return PlacementTestDTO.builder()
                .id(test.getId())
                .level(test.getLevel())
                .subject(test.getSubject())
                .testName(test.getTestName())
                .description(test.getDescription())
                .isActive(test.getIsActive())
                .durationMinutes(test.getDurationMinutes())
                .passingScore(test.getPassingScore())
                .totalObjectives(test.getObjectives() != null ? test.getObjectives().size() : 0)
                .totalQuestions(test.getTotalQuestions())
                .createdAt(test.getCreatedAt())
                .updatedAt(test.getUpdatedAt())
                .createdBy(test.getCreatedBy())
                .objectives(test.getObjectives() != null ? 
                        test.getObjectives().stream()
                                .map(this::convertObjectiveToDTO)
                                .collect(Collectors.toList()) : null)
                .build();
    }

    private ObjectiveDTO convertObjectiveToDTO(Objective objective) {
        return ObjectiveDTO.builder()
                .id(objective.getId())
                .placementTestId(objective.getPlacementTest() != null ? objective.getPlacementTest().getId() : null)
                .objectiveNumber(objective.getObjectiveNumber())
                .title(objective.getTitle())
                .titleAr(objective.getTitleAr())
                .description(objective.getDescription())
                .code(objective.getCode())
                .competencyDomain(objective.getCompetencyDomain())
                .totalQuestions(objective.getQuestions() != null ? objective.getQuestions().size() : 0)
                .build();
    }

    private QuestionDTO convertQuestionToDTO(Question question) {
        // Construire le tableau d'options à partir des champs option A/B/C/D
        List<String> options = new java.util.ArrayList<>();
        if (question.getOptionA() != null && !question.getOptionA().trim().isEmpty()) {
            options.add(question.getOptionA());
        }
        if (question.getOptionB() != null && !question.getOptionB().trim().isEmpty()) {
            options.add(question.getOptionB());
        }
        if (question.getOptionC() != null && !question.getOptionC().trim().isEmpty()) {
            options.add(question.getOptionC());
        }
        if (question.getOptionD() != null && !question.getOptionD().trim().isEmpty()) {
            options.add(question.getOptionD());
        }
        
        return QuestionDTO.builder()
                .id(question.getId())
                .objectiveId(question.getObjective() != null ? question.getObjective().getId() : null)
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
                .options(options.isEmpty() ? null : options) // Ajouter le tableau d'options
                .explanation(question.getExplanation())
                .explanationAr(question.getExplanationAr())
                .points(question.getPoints())
                .timeLimitSeconds(question.getTimeLimitSeconds())
                .imageUrl(question.getImageUrl())
                .isActive(question.getIsActive())
                .build();
    }
}

