package com.tarl.assessmentservice.service;

import com.tarl.assessmentservice.dto.StudentLevelDTO;
import com.tarl.assessmentservice.entity.StudentLevel;
import com.tarl.assessmentservice.repository.StudentLevelRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

/**
 * Service pour gérer les niveaux des étudiants par matière
 */
@Service
@RequiredArgsConstructor
@Slf4j
public class StudentLevelService {

    private final StudentLevelRepository studentLevelRepository;

    /**
     * Récupère tous les niveaux d'un étudiant
     */
    @Transactional(readOnly = true)
    public List<StudentLevelDTO> getStudentLevels(Long studentId) {
        log.info("Récupération des niveaux pour l'étudiant {}", studentId);
        List<StudentLevel> levels = studentLevelRepository.findByStudentId(studentId);
        return levels.stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
    }

    /**
     * Récupère le niveau d'un étudiant pour une matière spécifique
     */
    @Transactional(readOnly = true)
    public Optional<StudentLevelDTO> getStudentLevelBySubject(Long studentId, String subject) {
        log.info("Récupération du niveau pour l'étudiant {} en {}", studentId, subject);
        return studentLevelRepository.findByStudentIdAndSubject(studentId, subject)
                .map(this::convertToDTO);
    }

    /**
     * Met à jour ou crée le niveau pédagogique d'un étudiant pour une matière
     */
    @Transactional
    public StudentLevelDTO updateStudentLevel(Long studentId, String subject, String level) {
        log.info("Mise à jour du niveau pédagogique de l'étudiant {} en {} → {}", studentId, subject, level);
        
        Optional<StudentLevel> existingLevel = studentLevelRepository.findByStudentIdAndSubject(studentId, subject);
        
        StudentLevel studentLevel;
        if (existingLevel.isPresent()) {
            // Mise à jour du niveau existant
            studentLevel = existingLevel.get();
            studentLevel.setPedagogicalLevel(level);
            studentLevel.setLastUpdated(LocalDateTime.now());
        } else {
            // Création d'un nouveau niveau (avec niveau pédagogique = niveau administratif par défaut)
            studentLevel = StudentLevel.builder()
                    .studentId(studentId)
                    .subject(subject)
                    .administrativeLevel(level)
                    .pedagogicalLevel(level)
                    .build();
        }
        
        studentLevel = studentLevelRepository.save(studentLevel);
        log.info("Niveau sauvegardé : {}", studentLevel);
        
        return convertToDTO(studentLevel);
    }

    /**
     * Initialise les niveaux d'un nouvel étudiant à partir de son niveau de classe
     */
    @Transactional
    public List<StudentLevelDTO> initializeStudentLevels(Long studentId, String classLevel) {
        log.info("Initialisation des niveaux pour l'étudiant {} (classe {})", studentId, classLevel);
        
        String[] subjects = {"maths", "français", "arabe"};
        List<StudentLevel> levels = new java.util.ArrayList<>();
        
        for (String subject : subjects) {
            // Vérifier si le niveau existe déjà
            if (!studentLevelRepository.existsByStudentIdAndSubject(studentId, subject)) {
                StudentLevel level = StudentLevel.builder()
                        .studentId(studentId)
                        .subject(subject)
                        .administrativeLevel(classLevel)
                        .pedagogicalLevel(null) // Sera défini après le test de positionnement
                        .build();
                levels.add(studentLevelRepository.save(level));
            }
        }
        
        return levels.stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
    }

    /**
     * Supprime tous les niveaux d'un étudiant
     */
    @Transactional
    public void deleteStudentLevels(Long studentId) {
        log.info("Suppression des niveaux de l'étudiant {}", studentId);
        studentLevelRepository.deleteByStudentId(studentId);
    }

    /**
     * Récupère tous les étudiants d'un niveau pédagogique donné pour une matière
     */
    @Transactional(readOnly = true)
    public List<StudentLevelDTO> getStudentsBySubjectAndLevel(String subject, String level) {
        log.info("Récupération des étudiants de niveau pédagogique {} en {}", level, subject);
        return studentLevelRepository.findBySubjectAndPedagogicalLevel(subject, level)
                .stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
    }

    /**
     * Convertit une entité StudentLevel en DTO
     */
    private StudentLevelDTO convertToDTO(StudentLevel entity) {
        StudentLevelDTO dto = new StudentLevelDTO();
        dto.setId(entity.getId());
        dto.setStudentId(entity.getStudentId());
        dto.setSubject(entity.getSubject());
        dto.setAdministrativeLevel(entity.getAdministrativeLevel());
        dto.setPedagogicalLevel(entity.getPedagogicalLevel());
        dto.setLastUpdated(entity.getLastUpdated());
        dto.setCreatedAt(entity.getCreatedAt());
        dto.setUpdatedAt(entity.getUpdatedAt());
        return dto;
    }
}

