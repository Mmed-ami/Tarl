package com.tarl.authservice.repository;

import com.tarl.authservice.entity.AuditLog;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;

/**
 * Repository pour les logs d'audit
 */
@Repository
public interface AuditLogRepository extends JpaRepository<AuditLog, Long> {

    // Recherche par action
    Page<AuditLog> findByAction(String action, Pageable pageable);

    // Recherche par type d'entité
    Page<AuditLog> findByEntityType(String entityType, Pageable pageable);

    // Recherche par utilisateur
    Page<AuditLog> findByUserId(Long userId, Pageable pageable);
    
    // Recherche par email utilisateur
    Page<AuditLog> findByUserEmail(String userEmail, Pageable pageable);

    // Recherche par période
    Page<AuditLog> findByTimestampBetween(LocalDateTime start, LocalDateTime end, Pageable pageable);

    // Recherche combinée
    @Query("SELECT a FROM AuditLog a WHERE " +
           "(:action IS NULL OR a.action = :action) AND " +
           "(:entityType IS NULL OR a.entityType = :entityType) AND " +
           "(:userId IS NULL OR a.userId = :userId) AND " +
           "(:startDate IS NULL OR a.timestamp >= :startDate) AND " +
           "(:endDate IS NULL OR a.timestamp <= :endDate)")
    Page<AuditLog> findByFilters(
        @Param("action") String action,
        @Param("entityType") String entityType,
        @Param("userId") Long userId,
        @Param("startDate") LocalDateTime startDate,
        @Param("endDate") LocalDateTime endDate,
        Pageable pageable
    );

    // Logs récents
    List<AuditLog> findTop100ByOrderByTimestampDesc();

    // Statistiques par action
    @Query("SELECT a.action, COUNT(a) FROM AuditLog a GROUP BY a.action")
    List<Object[]> getActionStatistics();

    // Statistiques par type d'entité
    @Query("SELECT a.entityType, COUNT(a) FROM AuditLog a GROUP BY a.entityType")
    List<Object[]> getEntityTypeStatistics();

    // Logs échoués
    Page<AuditLog> findBySuccessFalse(Pageable pageable);

    // Supprimer les logs anciens
    @Query("DELETE FROM AuditLog a WHERE a.timestamp < :cutoffDate")
    void deleteOldLogs(@Param("cutoffDate") LocalDateTime cutoffDate);
}

