package com.tarl.assessmentservice.service;

import com.tarl.assessmentservice.dto.*;
import com.tarl.assessmentservice.entity.TestResultSummary;
import com.tarl.assessmentservice.repository.TestResultSummaryRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
public class ResultsService {

    private final TestResultSummaryRepository resultSummaryRepository;

    /**
     * Récupère tous les résultats de tests d'un étudiant
     */
    public List<TestResultDTO> getStudentResults(Long studentId) {
        log.info("📊 Récupération des résultats pour l'étudiant {}", studentId);
        
        List<TestResultSummary> summaries = resultSummaryRepository.findByStudentId(studentId);
        
        log.info("✅ {} résultat(s) trouvé(s) pour l'étudiant {}", summaries.size(), studentId);
        
        return summaries.stream()
                .map(this::mapToTestResultDTO)
                .collect(Collectors.toList());
    }
    
    /**
     * Convertit une entité TestResultSummary en DTO
     */
    private TestResultDTO mapToTestResultDTO(TestResultSummary summary) {
        return TestResultDTO.builder()
                .id(summary.getId())
                .testId(summary.getTestId())
                .studentId(summary.getStudentId())
                .studentName(null) // Sera récupéré par le frontend si nécessaire
                .subject(summary.getSubject())
                .level(summary.getLevel())
                .scoreGlobal(summary.getScoreGlobal())
                .totalQuestions(summary.getTotalQuestions())
                .correctAnswers(summary.getCorrectAnswers())
                .totalErrors(summary.getTotalErrors())
                .totalTimeSeconds(summary.getTotalTimeSeconds())
                .recommendedLevel(summary.getRecommendedLevel())
                .completedAt(summary.getCompletedAt())
                .build();
    }

    public ClassStatsDTO getClassStats(Long classId) {
        return ClassStatsDTO.builder().build();
    }

    public SubjectClassStatsDTO getClassSubjectStats(Long classId, String subject) {
        return SubjectClassStatsDTO.builder().build();
    }

    public List<TestResultDTO> getTestResultsForClass(Long testId, Long classId) {
        return List.of();
    }

    public Map<String, ErrorAnalysisDTO> getErrorsByObjective(Long classId) {
        return Map.of();
    }

    public LearningProfileDTO getStudentLearningProfile(Long studentId) {
        return LearningProfileDTO.builder().build();
    }

    public List<StudentComparisonDTO> getStudentComparisons(Long classId) {
        return List.of();
    }

    public List<ProgressDTO> getStudentProgress(Long studentId) {
        return List.of();
    }

    public GlobalStatsDTO getGlobalStats(Long schoolId) {
        return GlobalStatsDTO.builder().build();
    }

    public LevelReportDTO getLevelReports(String level) {
        return LevelReportDTO.builder().build();
    }

    public ObjectivePerformanceDTO getObjectivePerformance(String objectiveCode) {
        return ObjectivePerformanceDTO.builder().build();
    }

    public List<PerformanceAlertDTO> getPerformanceAlerts(Long classId) {
        return List.of();
    }

    public List<PedagogicalRecommendationDTO> getPedagogicalRecommendations(Long classId) {
        return List.of();
    }

    public TeacherDashboardDTO getTeacherDashboard(Long teacherId) {
        return TeacherDashboardDTO.builder().build();
    }
    
    public String exportClassResultsToCSV(Long classId) {
        return ""; // TODO: Implementation
    }
}

