package com.tarl.authservice.repository;

import com.tarl.authservice.entity.Teacher;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface TeacherRepository extends JpaRepository<Teacher, Long> {
    
    Optional<Teacher> findByUserId(Long userId);
    
    List<Teacher> findBySubject(String subject);
    
    List<Teacher> findByGradeLevel(String gradeLevel);
    
    List<Teacher> findBySubjectAndGradeLevel(String subject, String gradeLevel);
    
    Optional<Teacher> findByUserIdAndSubjectAndGradeLevel(Long userId, String subject, String gradeLevel);
    
    List<Teacher> findBySchool(String school);
    
    @Query("SELECT t FROM Teacher t JOIN t.user u WHERE u.isActive = true")
    List<Teacher> findActiveTeachers();
    
    @Query("SELECT t FROM Teacher t JOIN t.user u WHERE t.subject = :subject AND u.isActive = true")
    List<Teacher> findActiveBySubject(@Param("subject") String subject);
    
    @Query("SELECT COUNT(t) FROM Teacher t JOIN t.user u WHERE u.isActive = true")
    long countActiveTeachers();
    
    @Query("SELECT COUNT(t) FROM Teacher t JOIN t.user u WHERE t.subject = :subject AND u.isActive = true")
    long countActiveBySubject(@Param("subject") String subject);
    
    @Query(value = "SELECT t.* FROM teachers t JOIN users u ON t.user_id = u.id WHERE " +
           "LOWER(t.first_name) LIKE LOWER(CONCAT('%', :search, '%')) OR " +
           "LOWER(t.last_name) LIKE LOWER(CONCAT('%', :search, '%')) OR " +
           "LOWER(u.email) LIKE LOWER(CONCAT('%', :search, '%')) OR " +
           "LOWER(t.subject) LIKE LOWER(CONCAT('%', :search, '%'))", nativeQuery = true)
    List<Teacher> searchTeachers(@Param("search") String search);
}

