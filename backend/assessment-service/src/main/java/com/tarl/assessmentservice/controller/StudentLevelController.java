package com.tarl.assessmentservice.controller;

import com.tarl.assessmentservice.dto.StudentLevelDTO;
import com.tarl.assessmentservice.service.StudentLevelService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

/**
 * Controller REST pour gérer les niveaux des étudiants par matière
 * Note: CORS est géré par le Gateway - pas besoin de @CrossOrigin ici
 */
@RestController
@RequestMapping("/api/student-levels")
@RequiredArgsConstructor
@Slf4j
public class StudentLevelController {

    private final StudentLevelService studentLevelService;

    /**
     * Récupère tous les niveaux d'un étudiant
     * GET /api/student-levels/student/{studentId}
     */
    @GetMapping("/student/{studentId}")
    public ResponseEntity<List<StudentLevelDTO>> getStudentLevels(@PathVariable Long studentId) {
        log.info("🔍 GET /api/student-levels/student/{} - Récupération des niveaux", studentId);
        List<StudentLevelDTO> levels = studentLevelService.getStudentLevels(studentId);
        return ResponseEntity.ok(levels);
    }

    /**
     * Récupère le niveau d'un étudiant pour une matière spécifique
     * GET /api/student-levels/student/{studentId}/subject/{subject}
     */
    @GetMapping("/student/{studentId}/subject/{subject}")
    public ResponseEntity<StudentLevelDTO> getStudentLevelBySubject(
            @PathVariable Long studentId,
            @PathVariable String subject) {
        log.info("🔍 GET /api/student-levels/student/{}/subject/{} - Récupération du niveau", studentId, subject);
        Optional<StudentLevelDTO> level = studentLevelService.getStudentLevelBySubject(studentId, subject);
        
        if (level.isPresent()) {
            return ResponseEntity.ok(level.get());
        } else {
            log.warn("❌ Niveau non trouvé pour l'étudiant {} en {}", studentId, subject);
            return ResponseEntity.notFound().build();
        }
    }

    /**
     * Met à jour ou crée le niveau d'un étudiant pour une matière
     * PUT /api/student-levels/student/{studentId}/subject/{subject}
     */
    @PutMapping("/student/{studentId}/subject/{subject}")
    public ResponseEntity<StudentLevelDTO> updateStudentLevel(
            @PathVariable Long studentId,
            @PathVariable String subject,
            @RequestBody String level) {
        log.info("✏️ PUT /api/student-levels/student/{}/subject/{} - Mise à jour → {}", studentId, subject, level);
        StudentLevelDTO updated = studentLevelService.updateStudentLevel(studentId, subject, level);
        return ResponseEntity.ok(updated);
    }

    /**
     * Initialise les niveaux d'un nouvel étudiant
     * POST /api/student-levels/student/{studentId}/initialize
     */
    @PostMapping("/student/{studentId}/initialize")
    public ResponseEntity<List<StudentLevelDTO>> initializeStudentLevels(
            @PathVariable Long studentId,
            @RequestParam String classLevel) {
        log.info("➕ POST /api/student-levels/student/{}/initialize - Niveau de classe: {}", studentId, classLevel);
        List<StudentLevelDTO> levels = studentLevelService.initializeStudentLevels(studentId, classLevel);
        return ResponseEntity.ok(levels);
    }

    /**
     * Supprime tous les niveaux d'un étudiant
     * DELETE /api/student-levels/student/{studentId}
     */
    @DeleteMapping("/student/{studentId}")
    public ResponseEntity<Void> deleteStudentLevels(@PathVariable Long studentId) {
        log.info("🗑️ DELETE /api/student-levels/student/{} - Suppression des niveaux", studentId);
        studentLevelService.deleteStudentLevels(studentId);
        return ResponseEntity.noContent().build();
    }

    /**
     * Récupère tous les étudiants d'un niveau donné pour une matière
     * GET /api/student-levels/subject/{subject}/level/{level}
     */
    @GetMapping("/subject/{subject}/level/{level}")
    public ResponseEntity<List<StudentLevelDTO>> getStudentsBySubjectAndLevel(
            @PathVariable String subject,
            @PathVariable String level) {
        log.info("🔍 GET /api/student-levels/subject/{}/level/{} - Récupération des étudiants", subject, level);
        List<StudentLevelDTO> students = studentLevelService.getStudentsBySubjectAndLevel(subject, level);
        return ResponseEntity.ok(students);
    }
}

