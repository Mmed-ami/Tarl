package com.tarl.assessmentservice.service;

import com.tarl.assessmentservice.dto.*;
import com.tarl.assessmentservice.entity.Objective;
import com.tarl.assessmentservice.entity.PlacementTest;
import com.tarl.assessmentservice.entity.Question;
import com.tarl.assessmentservice.repository.ObjectiveRepository;
import com.tarl.assessmentservice.repository.PlacementTestRepository;
import com.tarl.assessmentservice.repository.QuestionRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
@Slf4j
@Transactional
public class PlacementTestServiceImpl {

    private final PlacementTestRepository placementTestRepository;
    private final ObjectiveRepository objectiveRepository;
    private final QuestionRepository questionRepository;
    private final PlacementTestMapperService mapperService;

    /**
     * Récupère un test par niveau et matière avec tous ses objectifs et questions
     */
    @Transactional(readOnly = true)
    public PlacementTestDTO getTestByLevelAndSubject(String level, String subject) {
        log.info("Récupération du test pour niveau={} et matière={}", level, subject);
        
        // Normaliser les paramètres
        String normalizedLevel = level.toUpperCase();
        String normalizedSubject = normalizeSubject(subject);
        
        PlacementTest test = placementTestRepository
                .findByLevelAndSubjectWithObjectivesAndQuestions(normalizedLevel, normalizedSubject)
                .orElse(null);
        
        if (test == null) {
            log.warn("Aucun test trouvé pour niveau={} et matière={}", normalizedLevel, normalizedSubject);
            return null;
        }
        
        return mapperService.toDTOComplete(test);
    }

    /**
     * Récupère les objectifs d'un test par niveau et matière
     */
    @Transactional(readOnly = true)
    public List<ObjectiveDTO> getObjectivesByLevelAndSubject(String level, String subject) {
        log.info("Récupération des objectifs pour niveau={} et matière={}", level, subject);
        
        String normalizedLevel = level.toUpperCase();
        String normalizedSubject = normalizeSubject(subject);
        
        List<Objective> objectives = objectiveRepository
                .findByLevelAndSubjectWithQuestions(normalizedLevel, normalizedSubject);
        
        log.info("Trouvé {} objectifs", objectives.size());
        return mapperService.objectivesToDTOsWithQuestions(objectives);
    }

    /**
     * Récupère toutes les questions d'un test
     */
    @Transactional(readOnly = true)
    public List<QuestionDTO> getTestQuestions(Long testId) {
        log.info("Récupération des questions pour le test ID={}", testId);
        
        List<Question> questions = questionRepository.findActiveByPlacementTestId(testId);
        
        log.info("Trouvé {} questions", questions.size());
        return mapperService.questionsToDTOs(questions);
    }

    /**
     * Récupère les tests disponibles pour un niveau
     */
    @Transactional(readOnly = true)
    public List<PlacementTestDTO> getAvailableTests(String level) {
        log.info("Récupération des tests disponibles pour le niveau={}", level);
        
        String normalizedLevel = level.toUpperCase();
        List<PlacementTest> tests = placementTestRepository
                .findByLevelAndIsActiveTrue(normalizedLevel);
        
        log.info("Trouvé {} tests actifs", tests.size());
        return mapperService.toDTOs(tests);
    }

    /**
     * Récupère tous les tests actifs
     */
    @Transactional(readOnly = true)
    public List<PlacementTestDTO> getAllActiveTests() {
        log.info("Récupération de tous les tests actifs");
        
        List<PlacementTest> tests = placementTestRepository.findByIsActiveTrue();
        
        log.info("Trouvé {} tests actifs", tests.size());
        return mapperService.toDTOs(tests);
    }

    /**
     * Crée un nouveau test
     */
    public PlacementTestDTO createTest(CreateTestDTO createTestDTO) {
        log.info("Création d'un nouveau test: {}", createTestDTO);
        
        // Vérifier si un test existe déjà pour ce niveau/matière
        String normalizedLevel = createTestDTO.getLevel().toUpperCase();
        String normalizedSubject = normalizeSubject(createTestDTO.getSubject());
        
        if (placementTestRepository.existsByLevelAndSubject(normalizedLevel, normalizedSubject)) {
            throw new IllegalArgumentException(
                "Un test existe déjà pour le niveau " + normalizedLevel + 
                " et la matière " + normalizedSubject
            );
        }
        
        PlacementTest test = PlacementTest.builder()
                .level(normalizedLevel)
                .subject(normalizedSubject)
                .testName(createTestDTO.getTestName())
                .description(createTestDTO.getDescription())
                .isActive(true)
                .durationMinutes(createTestDTO.getDurationMinutes())
                .passingScore(createTestDTO.getPassingScore())
                .build();
        
        PlacementTest savedTest = placementTestRepository.save(test);
        log.info("Test créé avec succès: ID={}", savedTest.getId());
        
        return mapperService.toDTO(savedTest);
    }

    /**
     * Met à jour un test existant
     */
    public PlacementTestDTO updateTest(Long testId, UpdateTestDTO updateTestDTO) {
        log.info("Mise à jour du test ID={}", testId);
        
        PlacementTest test = placementTestRepository.findById(testId)
                .orElseThrow(() -> new IllegalArgumentException("Test non trouvé: ID=" + testId));
        
        if (updateTestDTO.getTestName() != null) {
            test.setTestName(updateTestDTO.getTestName());
        }
        if (updateTestDTO.getDescription() != null) {
            test.setDescription(updateTestDTO.getDescription());
        }
        if (updateTestDTO.getIsActive() != null) {
            test.setIsActive(updateTestDTO.getIsActive());
        }
        if (updateTestDTO.getDurationMinutes() != null) {
            test.setDurationMinutes(updateTestDTO.getDurationMinutes());
        }
        if (updateTestDTO.getPassingScore() != null) {
            test.setPassingScore(updateTestDTO.getPassingScore());
        }
        
        PlacementTest updatedTest = placementTestRepository.save(test);
        log.info("Test mis à jour avec succès: ID={}", updatedTest.getId());
        
        return mapperService.toDTO(updatedTest);
    }

    /**
     * Supprime un test
     */
    public void deleteTest(Long testId) {
        log.info("Suppression du test ID={}", testId);
        
        if (!placementTestRepository.existsById(testId)) {
            throw new IllegalArgumentException("Test non trouvé: ID=" + testId);
        }
        
        placementTestRepository.deleteById(testId);
        log.info("Test supprimé avec succès: ID={}", testId);
    }

    /**
     * Récupère les objectifs d'un test
     */
    @Transactional(readOnly = true)
    public List<ObjectiveDTO> getTestObjectives(Long testId) {
        log.info("Récupération des objectifs du test ID={}", testId);
        
        List<Objective> objectives = objectiveRepository
                .findByPlacementTestIdWithQuestions(testId);
        
        log.info("Trouvé {} objectifs", objectives.size());
        return mapperService.objectivesToDTOsWithQuestions(objectives);
    }

    /**
     * Crée un nouvel objectif
     */
    public ObjectiveDTO createObjective(Long testId, CreateObjectiveDTO createDTO) {
        log.info("Création d'un objectif pour le test ID={}", testId);
        
        PlacementTest test = placementTestRepository.findById(testId)
                .orElseThrow(() -> new IllegalArgumentException("Test non trouvé: ID=" + testId));
        
        Objective objective = Objective.builder()
                .placementTest(test)
                .objectiveNumber(createDTO.getObjectiveNumber())
                .title(createDTO.getTitle())
                .titleAr(createDTO.getTitleAr())
                .description(createDTO.getDescription())
                .code(createDTO.getCode())
                .competencyDomain(createDTO.getCompetencyDomain())
                .build();
        
        Objective savedObjective = objectiveRepository.save(objective);
        log.info("Objectif créé avec succès: ID={}", savedObjective.getId());
        
        return mapperService.toDTO(savedObjective);
    }

    /**
     * Met à jour un objectif
     */
    public ObjectiveDTO updateObjective(Long objectiveId, UpdateObjectiveDTO updateDTO) {
        log.info("Mise à jour de l'objectif ID={}", objectiveId);
        
        Objective objective = objectiveRepository.findById(objectiveId)
                .orElseThrow(() -> new IllegalArgumentException("Objectif non trouvé: ID=" + objectiveId));
        
        if (updateDTO.getTitle() != null) {
            objective.setTitle(updateDTO.getTitle());
        }
        if (updateDTO.getTitleAr() != null) {
            objective.setTitleAr(updateDTO.getTitleAr());
        }
        if (updateDTO.getDescription() != null) {
            objective.setDescription(updateDTO.getDescription());
        }
        if (updateDTO.getCompetencyDomain() != null) {
            objective.setCompetencyDomain(updateDTO.getCompetencyDomain());
        }
        
        Objective updatedObjective = objectiveRepository.save(objective);
        log.info("Objectif mis à jour avec succès: ID={}", updatedObjective.getId());
        
        return mapperService.toDTO(updatedObjective);
    }

    /**
     * Supprime un objectif
     */
    public void deleteObjective(Long objectiveId) {
        log.info("Suppression de l'objectif ID={}", objectiveId);
        
        if (!objectiveRepository.existsById(objectiveId)) {
            throw new IllegalArgumentException("Objectif non trouvé: ID=" + objectiveId);
        }
        
        objectiveRepository.deleteById(objectiveId);
        log.info("Objectif supprimé avec succès: ID={}", objectiveId);
    }

    /**
     * Crée une nouvelle question
     */
    public QuestionDTO createQuestion(Long objectiveId, CreateQuestionDTO createDTO) {
        log.info("Création d'une question pour l'objectif ID={}", objectiveId);
        
        Objective objective = objectiveRepository.findById(objectiveId)
                .orElseThrow(() -> new IllegalArgumentException("Objectif non trouvé: ID=" + objectiveId));
        
        Question question = Question.builder()
                .objective(objective)
                .questionText(createDTO.getQuestionText())
                .questionTextAr(createDTO.getQuestionTextAr())
                .questionType(createDTO.getQuestionType())
                .difficultyLevel(createDTO.getDifficultyLevel())
                .difficultyOrder(getDifficultyOrder(createDTO.getDifficultyLevel()))
                .correctAnswer(createDTO.getCorrectAnswer())
                .optionA(createDTO.getOptionA())
                .optionB(createDTO.getOptionB())
                .optionC(createDTO.getOptionC())
                .optionD(createDTO.getOptionD())
                .explanation(createDTO.getExplanation())
                .explanationAr(createDTO.getExplanationAr())
                .points(createDTO.getPoints() != null ? createDTO.getPoints() : 1.0)
                .isActive(true)
                .build();
        
        Question savedQuestion = questionRepository.save(question);
        log.info("Question créée avec succès: ID={}", savedQuestion.getId());
        
        return mapperService.toDTO(savedQuestion);
    }

    /**
     * Met à jour une question
     */
    public QuestionDTO updateQuestion(Long questionId, UpdateQuestionDTO updateDTO) {
        log.info("Mise à jour de la question ID={}", questionId);
        
        Question question = questionRepository.findById(questionId)
                .orElseThrow(() -> new IllegalArgumentException("Question non trouvée: ID=" + questionId));
        
        if (updateDTO.getQuestionText() != null) {
            question.setQuestionText(updateDTO.getQuestionText());
        }
        if (updateDTO.getQuestionTextAr() != null) {
            question.setQuestionTextAr(updateDTO.getQuestionTextAr());
        }
        if (updateDTO.getQuestionType() != null) {
            question.setQuestionType(updateDTO.getQuestionType());
        }
        if (updateDTO.getDifficultyLevel() != null) {
            question.setDifficultyLevel(updateDTO.getDifficultyLevel());
            question.setDifficultyOrder(getDifficultyOrder(updateDTO.getDifficultyLevel()));
        }
        if (updateDTO.getCorrectAnswer() != null) {
            question.setCorrectAnswer(updateDTO.getCorrectAnswer());
        }
        if (updateDTO.getExplanation() != null) {
            question.setExplanation(updateDTO.getExplanation());
        }
        if (updateDTO.getExplanationAr() != null) {
            question.setExplanationAr(updateDTO.getExplanationAr());
        }
        if (updateDTO.getIsActive() != null) {
            question.setIsActive(updateDTO.getIsActive());
        }
        
        Question updatedQuestion = questionRepository.save(question);
        log.info("Question mise à jour avec succès: ID={}", updatedQuestion.getId());
        
        return mapperService.toDTO(updatedQuestion);
    }

    /**
     * Supprime une question
     */
    public void deleteQuestion(Long questionId) {
        log.info("Suppression de la question ID={}", questionId);
        
        if (!questionRepository.existsById(questionId)) {
            throw new IllegalArgumentException("Question non trouvée: ID=" + questionId);
        }
        
        questionRepository.deleteById(questionId);
        log.info("Question supprimée avec succès: ID={}", questionId);
    }

    // Méthodes utilitaires

    private String normalizeSubject(String subject) {
        if (subject == null) return null;
        
        String lower = subject.toLowerCase();
        switch (lower) {
            case "maths":
            case "mathematiques":
            case "mathématiques":
                return "Mathématiques";
            case "francais":
            case "français":
                return "Français";
            case "arabe":
                return "Arabe";
            default:
                return subject;
        }
    }

    private Integer getDifficultyOrder(String difficultyLevel) {
        if (difficultyLevel == null) return 1;
        
        switch (difficultyLevel.toUpperCase()) {
            case "FACILE":
            case "EASY":
                return 1;
            case "MOYENNE":
            case "MEDIUM":
                return 2;
            case "DIFFICILE":
            case "HARD":
                return 3;
            default:
                return 1;
        }
    }
}

