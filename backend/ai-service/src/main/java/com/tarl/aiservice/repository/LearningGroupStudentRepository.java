package com.tarl.aiservice.repository;

import com.tarl.aiservice.entity.LearningGroupStudent;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * Repository pour la gestion des affectations élèves ↔ groupes
 */
@Repository
public interface LearningGroupStudentRepository extends JpaRepository<LearningGroupStudent, Long> {
    
    /**
     * Trouve tous les élèves d'un groupe
     */
    List<LearningGroupStudent> findByGroupId(Long groupId);
    
    /**
     * Trouve le groupe d'un élève
     */
    List<LearningGroupStudent> findByStudentId(Long studentId);
    
    /**
     * Trouve les affectations manuelles
     */
    List<LearningGroupStudent> findByManuallyAssignedTrue();
    
    /**
     * Supprime toutes les affectations d'un groupe
     */
    void deleteByGroupId(Long groupId);
    
    /**
     * Supprime l'affectation d'un élève
     */
    void deleteByGroupIdAndStudentId(Long groupId, Long studentId);
    
    /**
     * Compte le nombre d'élèves dans un groupe
     */
    int countByGroupId(Long groupId);
}

