package com.tarl.authservice.repository;

import com.tarl.authservice.entity.TarlGroupStudent;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface TarlGroupStudentRepository extends JpaRepository<TarlGroupStudent, Long> {
    
    // Recherche par groupe
    List<TarlGroupStudent> findByGroupId(Long groupId);
    
    @Query("SELECT tgs FROM TarlGroupStudent tgs WHERE tgs.groupId = :groupId AND tgs.status = com.tarl.authservice.entity.TarlGroupStudent$StudentStatus.ACTIVE")
    List<TarlGroupStudent> findActiveStudentsByGroupId(@Param("groupId") Long groupId);
    
    // Recherche par élève
    List<TarlGroupStudent> findByStudentId(Long studentId);
    
    @Query("SELECT tgs FROM TarlGroupStudent tgs WHERE tgs.studentId = :studentId AND tgs.status = com.tarl.authservice.entity.TarlGroupStudent$StudentStatus.ACTIVE")
    List<TarlGroupStudent> findActiveGroupsByStudentId(@Param("studentId") Long studentId);
    
    // Vérifier l'appartenance à un groupe
    @Query("SELECT tgs FROM TarlGroupStudent tgs WHERE tgs.groupId = :groupId AND tgs.studentId = :studentId")
    Optional<TarlGroupStudent> findByGroupIdAndStudentId(
        @Param("groupId") Long groupId, 
        @Param("studentId") Long studentId
    );
    
    // Statistiques
    @Query("SELECT COUNT(tgs) FROM TarlGroupStudent tgs WHERE tgs.groupId = :groupId AND tgs.status = com.tarl.authservice.entity.TarlGroupStudent$StudentStatus.ACTIVE")
    long countActiveStudentsInGroup(@Param("groupId") Long groupId);
    
    @Query("SELECT AVG(tgs.currentProgress) FROM TarlGroupStudent tgs WHERE tgs.groupId = :groupId AND tgs.status = com.tarl.authservice.entity.TarlGroupStudent$StudentStatus.ACTIVE")
    Double getAverageProgressInGroup(@Param("groupId") Long groupId);
    
    // Recherche par raison d'assignation
    @Query("SELECT tgs FROM TarlGroupStudent tgs WHERE tgs.assignmentReason = :reason AND tgs.status = com.tarl.authservice.entity.TarlGroupStudent$StudentStatus.ACTIVE")
    List<TarlGroupStudent> findByAssignmentReason(@Param("reason") TarlGroupStudent.AssignmentReason reason);
    
    // Élèves par groupe avec détails
    @Query("SELECT tgs FROM TarlGroupStudent tgs " +
           "JOIN FETCH tgs.student s " +
           "JOIN FETCH tgs.tarlGroup tg " +
           "WHERE tgs.groupId = :groupId AND tgs.status = com.tarl.authservice.entity.TarlGroupStudent$StudentStatus.ACTIVE")
    List<TarlGroupStudent> findStudentsWithDetailsByGroupId(@Param("groupId") Long groupId);
    
    // Groupes d'un élève avec détails
    @Query("SELECT tgs FROM TarlGroupStudent tgs " +
           "JOIN FETCH tgs.tarlGroup tg " +
           "WHERE tgs.studentId = :studentId AND tgs.status = com.tarl.authservice.entity.TarlGroupStudent$StudentStatus.ACTIVE")
    List<TarlGroupStudent> findGroupsWithDetailsByStudentId(@Param("studentId") Long studentId);
    
    // Trouver par tarlGroupId
    List<TarlGroupStudent> findByTarlGroupId(Long tarlGroupId);
    
    // Trouver par teacher ID avec tri par date
    @Query("SELECT tgs FROM TarlGroupStudent tgs " +
           "JOIN tgs.tarlGroup tg " +
           "WHERE tg.teacherId = :teacherId " +
           "ORDER BY tgs.joinedAt DESC")
    List<TarlGroupStudent> findByTarlGroup_TeacherIdOrderByJoinedAtDesc(@Param("teacherId") Long teacherId);
}

