package com.tarl.aiservice.repository;

import com.tarl.aiservice.entity.LearningGroup;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * Repository pour la gestion des groupes d'apprentissage
 */
@Repository
public interface LearningGroupRepository extends JpaRepository<LearningGroup, Long> {
    
    /**
     * Trouve tous les groupes d'une classe pour une matière et un niveau
     */
    List<LearningGroup> findByClassIdAndSubjectAndLevel(Long classId, String subject, String level);
    
    /**
     * Trouve les groupes d'une classe
     */
    List<LearningGroup> findByClassId(Long classId);
    
    /**
     * Trouve les groupes par matière
     */
    List<LearningGroup> findBySubject(String subject);
    
    /**
     * Trouve les groupes par niveau
     */
    List<LearningGroup> findByLevel(String level);
    
    /**
     * Trouve les groupes modifiés par un professeur
     */
    List<LearningGroup> findByModifiedByTeacherTrue();
    
    /**
     * Vérifie si des groupes existent pour une classe/matière/niveau
     */
    boolean existsByClassIdAndSubjectAndLevel(Long classId, String subject, String level);
    
    /**
     * Supprime les groupes d'une classe pour une matière/niveau
     * (avant recréation après nouveau test)
     */
    void deleteByClassIdAndSubjectAndLevel(Long classId, String subject, String level);
}

