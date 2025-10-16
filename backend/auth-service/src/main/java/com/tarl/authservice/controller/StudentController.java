package com.tarl.authservice.controller;

import com.tarl.authservice.dto.StudentSummaryDto;
import com.tarl.authservice.dto.TransferGroupRequest;
import com.tarl.authservice.dto.UpdateLevelRequest;
import com.tarl.authservice.service.StudentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

/**
 * Contrôleur pour la gestion des élèves
 */
@RestController
@RequestMapping("/api/students")
public class StudentController {

    @Autowired
    private StudentService studentService;

    /**
     * PUT /api/students/{studentId}/level
     * Mettre à jour le niveau TARL d'un élève
     */
    @PutMapping("/{studentId}/level")
    @PreAuthorize("hasAnyRole('TEACHER', 'ADMIN')")
    public ResponseEntity<StudentSummaryDto> updateStudentLevel(
            @PathVariable Long studentId,
            @RequestBody UpdateLevelRequest request) {
        try {
            StudentSummaryDto updated = studentService.updateStudentLevel(
                studentId, 
                request.getLevel(), 
                request.getReason()
            );
            return ResponseEntity.ok(updated);
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        } catch (Exception e) {
            return ResponseEntity.badRequest().build();
        }
    }

    /**
     * PUT /api/students/{studentId}/group
     * Transférer un élève vers un autre groupe TARL
     */
    @PutMapping("/{studentId}/group")
    @PreAuthorize("hasAnyRole('TEACHER', 'ADMIN')")
    public ResponseEntity<StudentSummaryDto> transferStudentToGroup(
            @PathVariable Long studentId,
            @RequestBody TransferGroupRequest request) {
        try {
            StudentSummaryDto updated = studentService.transferStudentToGroup(
                studentId, 
                request.getGroupId(), 
                request.getReason()
            );
            return ResponseEntity.ok(updated);
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        } catch (Exception e) {
            return ResponseEntity.badRequest().build();
        }
    }

    /**
     * GET /api/students/{studentId}
     * Obtenir les détails d'un élève
     */
    @GetMapping("/{studentId}")
    @PreAuthorize("hasAnyRole('TEACHER', 'ADMIN', 'STUDENT')")
    public ResponseEntity<StudentSummaryDto> getStudentDetails(@PathVariable Long studentId) {
        try {
            StudentSummaryDto student = studentService.getStudentDetails(studentId);
            return ResponseEntity.ok(student);
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        } catch (Exception e) {
            return ResponseEntity.badRequest().build();
        }
    }
}

