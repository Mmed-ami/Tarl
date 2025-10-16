package com.tarl.authservice.repository;

import com.tarl.authservice.entity.Admin;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface AdminRepository extends JpaRepository<Admin, Long> {
    
    Optional<Admin> findByUserId(Long userId);
    
    List<Admin> findByDepartment(String department);
    
    List<Admin> findByAccessLevel(Admin.AccessLevel accessLevel);
    
    @Query("SELECT a FROM Admin a WHERE a.department = :department AND a.accessLevel = :accessLevel")
    List<Admin> findByDepartmentAndAccessLevel(@Param("department") String department, 
                                               @Param("accessLevel") Admin.AccessLevel accessLevel);
    
    @Query("SELECT COUNT(a) FROM Admin a WHERE a.accessLevel = :accessLevel")
    long countByAccessLevel(@Param("accessLevel") Admin.AccessLevel accessLevel);
    
    @Query("SELECT a FROM Admin a WHERE a.department = :department ORDER BY a.createdAt DESC")
    List<Admin> findByDepartmentOrderByCreatedAtDesc(@Param("department") String department);
    
    boolean existsByUserId(Long userId);
}
