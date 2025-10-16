package com.tarl.authservice.repository;

import com.tarl.authservice.entity.Student;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface StudentRepository extends JpaRepository<Student, Long> {
    
    Optional<Student> findByUserId(Long userId);
    
    List<Student> findByClassLevel(Student.ClassLevel classLevel);
    
    List<Student> findBySchool(String school);
    
    @Query("SELECT s FROM Student s JOIN s.user u WHERE u.isActive = true")
    List<Student> findActiveStudents();
    
    @Query("SELECT s FROM Student s JOIN s.user u WHERE s.classLevel = :classLevel AND u.isActive = true")
    List<Student> findActiveByClassLevel(@Param("classLevel") Student.ClassLevel classLevel);
    
    @Query("SELECT COUNT(s) FROM Student s JOIN s.user u WHERE u.isActive = true")
    long countActiveStudents();
    
    @Query("SELECT COUNT(s) FROM Student s JOIN s.user u WHERE s.classLevel = :classLevel AND u.isActive = true")
    long countActiveByClassLevel(@Param("classLevel") Student.ClassLevel classLevel);
    
    @Query(value = "SELECT s.* FROM students s JOIN users u ON s.user_id = u.id WHERE " +
           "LOWER(s.first_name) LIKE LOWER(CONCAT('%', :search, '%')) OR " +
           "LOWER(s.last_name) LIKE LOWER(CONCAT('%', :search, '%')) OR " +
           "LOWER(u.email) LIKE LOWER(CONCAT('%', :search, '%'))", nativeQuery = true)
    List<Student> searchStudents(@Param("search") String search);
}

