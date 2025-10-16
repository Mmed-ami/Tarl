package com.tarl.authservice.repository;

import com.tarl.authservice.model.LevelTeam;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.Optional;

/**
 * Repository pour gérer les équipes pédagogiques par niveau
 */
@Repository
public interface LevelTeamRepository extends JpaRepository<LevelTeam, Long> {
    
    /**
     * Trouver une équipe par niveau et année scolaire
     */
    @Query("SELECT lt FROM LevelTeam lt WHERE lt.level = :level AND lt.academicYear = :academicYear")
    Optional<LevelTeam> findByLevelAndAcademicYear(
        @Param("level") String level, 
        @Param("academicYear") String academicYear
    );
    
    /**
     * Trouver une équipe par niveau (année en cours par défaut)
     */
    Optional<LevelTeam> findByLevel(String level);
    
    /**
     * Vérifier si un enseignant est dans une équipe
     */
    @Query("SELECT CASE WHEN COUNT(lt) > 0 THEN true ELSE false END FROM LevelTeam lt " +
           "WHERE lt.mathTeacherId = :teacherId OR lt.frenchTeacherId = :teacherId OR lt.arabicTeacherId = :teacherId")
    boolean existsByTeacherId(@Param("teacherId") Long teacherId);
    
    /**
     * Trouver l'équipe d'un enseignant
     */
    @Query("SELECT lt FROM LevelTeam lt WHERE lt.mathTeacherId = :teacherId OR lt.frenchTeacherId = :teacherId OR lt.arabicTeacherId = :teacherId")
    Optional<LevelTeam> findByTeacherId(@Param("teacherId") Long teacherId);
}

