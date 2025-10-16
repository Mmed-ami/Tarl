package com.tarl.authservice.repository;

import com.tarl.authservice.entity.UserPreferences;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface UserPreferencesRepository extends JpaRepository<UserPreferences, Long> {
    
    Optional<UserPreferences> findByUserId(Long userId);
    
    List<UserPreferences> findByLanguage(String language);
    
    List<UserPreferences> findByTheme(String theme);
    
    List<UserPreferences> findByTimezone(String timezone);
    
    @Query("SELECT p FROM UserPreferences p WHERE p.language = :language AND p.theme = :theme")
    List<UserPreferences> findByLanguageAndTheme(@Param("language") String language, 
                                                 @Param("theme") String theme);
    
    @Query("SELECT COUNT(p) FROM UserPreferences p WHERE p.language = :language")
    long countByLanguage(@Param("language") String language);
    
    @Query("SELECT COUNT(p) FROM UserPreferences p WHERE p.theme = :theme")
    long countByTheme(@Param("theme") String theme);
    
    @Query("SELECT p FROM UserPreferences p WHERE p.language = :language ORDER BY p.updatedAt DESC")
    List<UserPreferences> findByLanguageOrderByUpdatedAtDesc(@Param("language") String language);
    
    boolean existsByUserId(Long userId);
}
