package com.tarl.authservice.repository;

import com.tarl.authservice.entity.UserSession;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Repository
public interface UserSessionRepository extends JpaRepository<UserSession, Long> {
    
    Optional<UserSession> findBySessionToken(String sessionToken);
    
    Optional<UserSession> findByRefreshToken(String refreshToken);
    
    List<UserSession> findByUserId(Long userId);
    
    List<UserSession> findByUserIdAndIsActiveTrue(Long userId);
    
    @Query("SELECT s FROM UserSession s WHERE s.userId = :userId AND s.isActive = true AND s.expiresAt > :now")
    List<UserSession> findActiveSessionsByUserId(@Param("userId") Long userId, @Param("now") LocalDateTime now);
    
    @Query("SELECT s FROM UserSession s WHERE s.isActive = true AND s.expiresAt < :now")
    List<UserSession> findExpiredActiveSessions(@Param("now") LocalDateTime now);
    
    @Query("SELECT s FROM UserSession s WHERE s.ipAddress = :ipAddress AND s.isActive = true")
    List<UserSession> findActiveSessionsByIpAddress(@Param("ipAddress") String ipAddress);
    
    @Query("SELECT COUNT(s) FROM UserSession s WHERE s.userId = :userId AND s.isActive = true")
    long countActiveSessionsByUserId(@Param("userId") Long userId);
    
    @Query("SELECT s FROM UserSession s WHERE s.userId = :userId ORDER BY s.loginTime DESC")
    List<UserSession> findByUserIdOrderByLoginTimeDesc(@Param("userId") Long userId);
    
    @Query("DELETE FROM UserSession s WHERE s.expiresAt < :now")
    void deleteExpiredSessions(@Param("now") LocalDateTime now);
    
    @Query("UPDATE UserSession s SET s.isActive = false, s.logoutTime = :logoutTime WHERE s.userId = :userId AND s.isActive = true")
    void logoutAllUserSessions(@Param("userId") Long userId, @Param("logoutTime") LocalDateTime logoutTime);
    
    boolean existsBySessionToken(String sessionToken);
}
