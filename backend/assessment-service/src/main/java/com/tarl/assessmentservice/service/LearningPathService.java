package com.tarl.assessmentservice.service;

import com.tarl.assessmentservice.dto.LearningPathDTO;
import com.tarl.assessmentservice.dto.StudentPathAssignmentDTO;
import com.tarl.assessmentservice.entity.LearningPath;
import com.tarl.assessmentservice.entity.StudentPathAssignment;
import com.tarl.assessmentservice.repository.LearningPathRepository;
import com.tarl.assessmentservice.repository.StudentPathAssignmentRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.*;
import java.util.stream.Collectors;

/**
 * Service pour gérer les parcours d'apprentissage différenciés
 */
@Service
@RequiredArgsConstructor
@Slf4j
public class LearningPathService {
    
    private final LearningPathRepository learningPathRepository;
    private final StudentPathAssignmentRepository assignmentRepository;
    
    /**
     * Récupérer tous les parcours pour un niveau et une matière
     */
    public List<LearningPathDTO> getPathsByLevelAndSubject(String level, String subject) {
        log.info("Récupération des parcours pour level={}, subject={}", level, subject);
        
        List<LearningPath> paths = learningPathRepository.findActivePathsByLevelAndSubject(level, subject);
        return paths.stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
    }
    
    /**
     * Récupérer un parcours spécifique
     */
    public Optional<LearningPathDTO> getPath(String level, String subject, Integer pathNumber) {
        return learningPathRepository.findByLevelAndSubjectAndPathNumber(level, subject, pathNumber)
                .map(this::convertToDTO);
    }
    
    /**
     * Affecter un élève à un parcours
     */
    @Transactional
    public StudentPathAssignmentDTO assignStudentToPath(
            Long studentId, 
            String subject, 
            String level, 
            Integer pathNumber,
            Long testResultId,
            Long clusteringAnalysisId) {
        
        log.info("Affectation de l'élève {} au parcours {} pour {}-{}", 
                studentId, pathNumber, level, subject);
        
        // Trouver le parcours
        LearningPath path = learningPathRepository.findByLevelAndSubjectAndPathNumber(level, subject, pathNumber)
                .orElseThrow(() -> new RuntimeException("Parcours introuvable: " + level + "-" + subject + "-" + pathNumber));
        
        // Désactiver les affectations actuelles de l'élève pour cette matière
        assignmentRepository.deactivateCurrentAssignmentsForStudentAndSubject(studentId, subject);
        
        // Créer la nouvelle affectation
        StudentPathAssignment assignment = StudentPathAssignment.builder()
                .studentId(studentId)
                .learningPath(path)
                .testResultId(testResultId)
                .clusteringAnalysisId(clusteringAnalysisId)
                .subject(subject)
                .level(level)
                .pathNumber(pathNumber)
                .isCurrent(true)
                .build();
        
        assignment = assignmentRepository.save(assignment);
        log.info("Élève {} affecté au parcours {} avec succès", studentId, pathNumber);
        
        return convertAssignmentToDTO(assignment);
    }
    
    /**
     * Récupérer le parcours actuel d'un élève pour une matière
     */
    public Optional<StudentPathAssignmentDTO> getCurrentPathAssignment(Long studentId, String subject) {
        return assignmentRepository.findByStudentIdAndSubjectAndIsCurrentTrue(studentId, subject)
                .map(this::convertAssignmentToDTO);
    }
    
    /**
     * Récupérer toutes les affectations actuelles d'un élève
     */
    public List<StudentPathAssignmentDTO> getCurrentAssignments(Long studentId) {
        List<StudentPathAssignment> assignments = assignmentRepository.findByStudentIdAndIsCurrentTrue(studentId);
        return assignments.stream()
                .map(this::convertAssignmentToDTO)
                .collect(Collectors.toList());
    }
    
    /**
     * Obtenir la distribution des élèves par parcours
     */
    public Map<Integer, Long> getStudentDistribution(String subject, String level) {
        List<Object[]> distribution = assignmentRepository.getStudentDistributionByPath(subject, level);
        
        Map<Integer, Long> result = new HashMap<>();
        result.put(1, 0L);
        result.put(2, 0L);
        result.put(3, 0L);
        
        for (Object[] row : distribution) {
            Integer pathNumber = (Integer) row[0];
            Long count = (Long) row[1];
            result.put(pathNumber, count);
        }
        
        return result;
    }
    
    /**
     * Compter les élèves actifs dans un parcours
     */
    public Long countActiveStudents(Long pathId) {
        return assignmentRepository.countActiveStudentsByPath(pathId);
    }
    
    // Méthodes de conversion
    
    private LearningPathDTO convertToDTO(LearningPath path) {
        return LearningPathDTO.builder()
                .id(path.getId())
                .level(path.getLevel())
                .subject(path.getSubject())
                .pathNumber(path.getPathNumber())
                .pathName(path.getPathName())
                .pathDescription(path.getPathDescription())
                .objectives(path.getObjectives() != null ? Arrays.asList(path.getObjectives()) : Collections.emptyList())
                .recommendedActivities(path.getRecommendedActivities() != null ? Arrays.asList(path.getRecommendedActivities()) : Collections.emptyList())
                .expectedDurationWeeks(path.getExpectedDurationWeeks())
                .isActive(path.getIsActive())
                .pathType(path.getPathType())
                .createdAt(path.getCreatedAt())
                .updatedAt(path.getUpdatedAt())
                .build();
    }
    
    private StudentPathAssignmentDTO convertAssignmentToDTO(StudentPathAssignment assignment) {
        return StudentPathAssignmentDTO.builder()
                .id(assignment.getId())
                .studentId(assignment.getStudentId())
                .learningPathId(assignment.getLearningPath().getId())
                .pathName(assignment.getLearningPath().getPathName())
                .pathDescription(assignment.getLearningPath().getPathDescription())
                .testResultId(assignment.getTestResultId())
                .clusteringAnalysisId(assignment.getClusteringAnalysisId())
                .subject(assignment.getSubject())
                .level(assignment.getLevel())
                .pathNumber(assignment.getPathNumber())
                .pathType(assignment.getPathType())
                .assignedAt(assignment.getAssignedAt())
                .isCurrent(assignment.getIsCurrent())
                .build();
    }
}

