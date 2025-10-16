package com.tarl.authservice.repository;

import com.tarl.authservice.entity.Class;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

/**
 * Repository pour gérer les classes scolaires
 */
@Repository
public interface ClassRepository extends JpaRepository<Class, Long> {
    
    /**
     * Trouver une classe par son nom
     */
    Optional<Class> findByClassName(String className);
    
    /**
     * Trouver toutes les classes d'un niveau
     */
    List<Class> findByLevel(String level);
    
    /**
     * Trouver toutes les classes avec une équipe assignée
     */
    List<Class> findByLevelTeamId(Long levelTeamId);
    
    /**
     * Trouver toutes les classes sans équipe
     */
    @Query("SELECT c FROM Class c WHERE c.levelTeamId IS NULL")
    List<Class> findClassesWithoutTeam();
    
    /**
     * Trouver toutes les classes par année scolaire
     */
    List<Class> findByAcademicYear(String academicYear);
    
    /**
     * Trouver toutes les classes d'un niveau et année
     */
    @Query("SELECT c FROM Class c WHERE c.level = :level AND c.academicYear = :academicYear ORDER BY c.groupNumber")
    List<Class> findByLevelAndAcademicYear(@Param("level") String level, @Param("academicYear") String academicYear);
    
    /**
     * Compter les classes par niveau
     */
    @Query("SELECT COUNT(c) FROM Class c WHERE c.level = :level")
    long countByLevel(@Param("level") String level);
    
    /**
     * Vérifier si un nom de classe existe
     */
    boolean existsByClassName(String className);
}

