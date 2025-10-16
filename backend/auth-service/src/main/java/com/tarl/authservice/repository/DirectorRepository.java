package com.tarl.authservice.repository;

import com.tarl.authservice.entity.Director;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface DirectorRepository extends JpaRepository<Director, Long> {
    
    Optional<Director> findByUserId(Long userId);
    
    List<Director> findBySchool(String school);
    
    List<Director> findByStatus(Director.Status status);
    
    @Query("SELECT d FROM Director d WHERE d.school = :school AND d.status = :status")
    List<Director> findBySchoolAndStatus(@Param("school") String school, 
                                         @Param("status") Director.Status status);
    
    @Query("SELECT COUNT(d) FROM Director d WHERE d.school = :school")
    long countBySchool(@Param("school") String school);
    
    @Query("SELECT d FROM Director d WHERE d.status = :status ORDER BY d.appointmentDate DESC")
    List<Director> findByStatusOrderByAppointmentDateDesc(@Param("status") Director.Status status);
    
    @Query("SELECT d FROM Director d WHERE d.experienceYears >= :minExperience ORDER BY d.experienceYears DESC")
    List<Director> findByExperienceYearsGreaterThanEqualOrderByExperienceYearsDesc(@Param("minExperience") Integer minExperience);
    
    boolean existsByUserId(Long userId);
    
    boolean existsBySchool(String school);
}
