package com.tarl.authservice.service;

import com.tarl.authservice.dto.StudentSummaryDto;
import com.tarl.authservice.entity.Student;
import com.tarl.authservice.entity.TarlGroup;
import com.tarl.authservice.entity.TarlGroupStudent;
import com.tarl.authservice.entity.User;
import com.tarl.authservice.repository.StudentRepository;
import com.tarl.authservice.repository.TarlGroupRepository;
import com.tarl.authservice.repository.TarlGroupStudentRepository;
import com.tarl.authservice.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

/**
 * Service pour gérer les opérations sur les élèves
 */
@Service
@Transactional
public class StudentService {

    @Autowired
    private StudentRepository studentRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private TarlGroupRepository tarlGroupRepository;

    @Autowired
    private TarlGroupStudentRepository tarlGroupStudentRepository;

    /**
     * Mettre à jour le niveau TARL d'un élève
     */
    public StudentSummaryDto updateStudentLevel(Long studentId, String newLevel, String reason) {
        Student student = studentRepository.findById(studentId)
                .orElseThrow(() -> new RuntimeException("Élève introuvable"));

        // Trouver les groupes TARL de l'élève
        List<TarlGroupStudent> groupStudents = tarlGroupStudentRepository.findByStudentId(studentId);

        // Mettre à jour le niveau dans tous les groupes TARL actifs
        for (TarlGroupStudent gs : groupStudents) {
            if (TarlGroupStudent.StudentStatus.ACTIVE.equals(gs.getStatus())) {
                TarlGroup group = gs.getTarlGroup();
                if (group != null) {
                    // Créer un nouveau groupe avec le nouveau niveau si nécessaire
                    // Pour l'instant, on met simplement à jour le groupe actuel
                    group.setTarlLevel(newLevel);
                    group.setUpdatedAt(LocalDateTime.now());
                    tarlGroupRepository.save(group);
                }
            }
        }

        student.setUpdatedAt(LocalDateTime.now());
        studentRepository.save(student);

        return mapStudentToDto(student);
    }

    /**
     * Transférer un élève vers un autre groupe TARL
     */
    public StudentSummaryDto transferStudentToGroup(Long studentId, Long newGroupId, String reason) {
        Student student = studentRepository.findById(studentId)
                .orElseThrow(() -> new RuntimeException("Élève introuvable"));

        TarlGroup newGroup = tarlGroupRepository.findById(newGroupId)
                .orElseThrow(() -> new RuntimeException("Groupe TARL introuvable"));

        // Désactiver les anciennes affectations du même sujet
        List<TarlGroupStudent> existingAssignments = tarlGroupStudentRepository.findByStudentId(studentId);
        
        for (TarlGroupStudent assignment : existingAssignments) {
            if (assignment.getTarlGroup() != null && 
                newGroup.getSubject().equals(assignment.getTarlGroup().getSubject()) &&
                TarlGroupStudent.StudentStatus.ACTIVE.equals(assignment.getStatus())) {
                assignment.setStatus(TarlGroupStudent.StudentStatus.INACTIVE);
                assignment.setUpdatedAt(LocalDateTime.now());
                tarlGroupStudentRepository.save(assignment);
            }
        }

        // Créer une nouvelle affectation
        TarlGroupStudent newAssignment = new TarlGroupStudent();
        newAssignment.setGroupId(newGroupId);
        newAssignment.setStudentId(studentId);
        newAssignment.setStudentFirstName(student.getFirstName());
        newAssignment.setStudentLastName(student.getLastName());
        
        User user = userRepository.findById(student.getUserId()).orElse(null);
        if (user != null) {
            newAssignment.setStudentEmail(user.getEmail());
        }
        
        newAssignment.setEntryScore(BigDecimal.ZERO);
        newAssignment.setCurrentProgress(BigDecimal.ZERO);
        newAssignment.setStatus(TarlGroupStudent.StudentStatus.ACTIVE);
        newAssignment.setAssignmentReason(TarlGroupStudent.AssignmentReason.MANUAL);
        newAssignment.setJoinedAt(LocalDateTime.now());
        newAssignment.setUpdatedAt(LocalDateTime.now());

        tarlGroupStudentRepository.save(newAssignment);

        student.setUpdatedAt(LocalDateTime.now());
        studentRepository.save(student);

        return mapStudentToDto(student);
    }

    /**
     * Obtenir les détails d'un élève
     */
    @Transactional(readOnly = true)
    public StudentSummaryDto getStudentDetails(Long studentId) {
        Student student = studentRepository.findById(studentId)
                .orElseThrow(() -> new RuntimeException("Élève introuvable"));
        
        return mapStudentToDto(student);
    }

    /**
     * Mapper un Student vers StudentSummaryDto
     */
    private StudentSummaryDto mapStudentToDto(Student student) {
        StudentSummaryDto dto = new StudentSummaryDto();
        dto.setId(student.getId());
        dto.setName(student.getFirstName() + " " + student.getLastName());
        
        User user = userRepository.findById(student.getUserId()).orElse(null);
        if (user != null) {
            dto.setEmail(user.getEmail());
        }
        
        dto.setClassName(student.getAssignedClass() != null ? student.getAssignedClass() : "Non assigné");
        dto.setClassLevel(student.getClassLevel() != null ? student.getClassLevel().name() : "");

        // Récupérer le niveau TARL et la progression depuis le groupe actif
        List<TarlGroupStudent> groupStudents = tarlGroupStudentRepository.findByStudentId(student.getId());
        TarlGroupStudent activeGroup = groupStudents.stream()
                .filter(gs -> TarlGroupStudent.StudentStatus.ACTIVE.equals(gs.getStatus()))
                .findFirst()
                .orElse(null);

        if (activeGroup != null && activeGroup.getTarlGroup() != null) {
            dto.setCurrentLevel(activeGroup.getTarlGroup().getTarlLevel());
            dto.setProgress(activeGroup.getCurrentProgress() != null ? 
                           activeGroup.getCurrentProgress().doubleValue() : 0.0);
        } else {
            dto.setCurrentLevel("Non évalué");
            dto.setProgress(0.0);
        }

        dto.setNeedsAttention(dto.getProgress() < 50.0);
        dto.setLastActivity("Récemment actif");

        return dto;
    }
}

