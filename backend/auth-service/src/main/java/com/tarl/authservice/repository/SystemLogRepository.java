package com.tarl.authservice.repository;

import com.tarl.authservice.entity.SystemLog;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface SystemLogRepository extends JpaRepository<SystemLog, Long> {
    
    @Query(value = "SELECT * FROM system_logs ORDER BY timestamp DESC LIMIT :limit", nativeQuery = true)
    List<SystemLog> findTopNByOrderByTimestampDesc(@Param("limit") int limit);
    
    @Query(value = "SELECT * FROM system_logs WHERE level = :level ORDER BY timestamp DESC LIMIT :limit", nativeQuery = true)
    List<SystemLog> findByLevelOrderByTimestampDesc(@Param("level") String level, @Param("limit") int limit);
    
    @Query(value = "SELECT * FROM system_logs WHERE service = :service ORDER BY timestamp DESC LIMIT :limit", nativeQuery = true)
    List<SystemLog> findByServiceOrderByTimestampDesc(@Param("service") String service, @Param("limit") int limit);
    
    @Query(value = "SELECT * FROM system_logs WHERE message ILIKE :searchTerm ORDER BY timestamp DESC LIMIT :limit", nativeQuery = true)
    List<SystemLog> findByMessageContainingIgnoreCase(@Param("searchTerm") String searchTerm, @Param("limit") int limit);
}
