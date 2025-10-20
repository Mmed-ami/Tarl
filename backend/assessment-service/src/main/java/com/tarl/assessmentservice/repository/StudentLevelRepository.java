package com.tarl.assessmentservice.repository;

import com.tarl.assessmentservice.entity.StudentLevel;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

/**
 * Repository pour gérer les niveaux des étudiants par matière
 */
@Repository
public interface StudentLevelRepository extends JpaRepository<StudentLevel, Long> {

    /**
     * Trouve tous les niveaux d'un étudiant
     */
    List<StudentLevel> findByStudentId(Long studentId);

    /**
     * Trouve le niveau d'un étudiant pour une matière spécifique
     */
    Optional<StudentLevel> findByStudentIdAndSubject(Long studentId, String subject);

    /**
     * Vérifie si un niveau existe pour un étudiant et une matière
     */
    boolean existsByStudentIdAndSubject(Long studentId, String subject);

    /**
     * Supprime tous les niveaux d'un étudiant
     */
    void deleteByStudentId(Long studentId);

    /**
     * Trouve tous les étudiants d'un niveau donné pour une matière (niveau administratif ou pédagogique)
     */
    @Query("SELECT sl FROM StudentLevel sl WHERE sl.subject = :subject AND (sl.pedagogicalLevel = :level OR (sl.pedagogicalLevel IS NULL AND sl.administrativeLevel = :level))")
    List<StudentLevel> findBySubjectAndLevel(@Param("subject") String subject, @Param("level") String level);
    
    /**
     * Trouve tous les étudiants d'un niveau pédagogique donné pour une matière
     */
    @Query("SELECT sl FROM StudentLevel sl WHERE sl.subject = :subject AND sl.pedagogicalLevel = :level")
    List<StudentLevel> findBySubjectAndPedagogicalLevel(@Param("subject") String subject, @Param("level") String level);
}

