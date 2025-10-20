package com.tarl.assessmentservice.repository;

import com.tarl.assessmentservice.entity.ClusteringAnalysis;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface ClusteringAnalysisRepository extends JpaRepository<ClusteringAnalysis, Long> {
    
    // Trouver les analyses par élève
    List<ClusteringAnalysis> findByStudentId(Long studentId);
    
    // Trouver les analyses par élève et matière
    List<ClusteringAnalysis> findByStudentIdAndSubject(Long studentId, String subject);
    
    // Trouver l'analyse par résultat de test
    Optional<ClusteringAnalysis> findByTestResultId(Long testResultId);
    
    // Trouver les analyses par cluster
    List<ClusteringAnalysis> findByClusterAssigned(Integer cluster);
    
    // Trouver les analyses par matière et niveau
    List<ClusteringAnalysis> findBySubjectAndLevel(String subject, String level);
    
    // Trouver les analyses par matière, niveau et cluster
    @Query("SELECT ca FROM ClusteringAnalysis ca WHERE ca.subject = :subject " +
           "AND ca.level = :level AND ca.clusterAssigned = :cluster")
    List<ClusteringAnalysis> findBySubjectLevelAndCluster(
        @Param("subject") String subject,
        @Param("level") String level,
        @Param("cluster") Integer cluster
    );
    
    // Trouver les analyses avec haute confiance
    @Query("SELECT ca FROM ClusteringAnalysis ca WHERE ca.confidenceScore >= 0.8")
    List<ClusteringAnalysis> findHighConfidenceAnalyses();
    
    // Obtenir la dernière analyse d'un élève pour une matière
    @Query("SELECT ca FROM ClusteringAnalysis ca WHERE ca.studentId = :studentId " +
           "AND ca.subject = :subject ORDER BY ca.analysisDate DESC")
    Optional<ClusteringAnalysis> findLatestByStudentAndSubject(
        @Param("studentId") Long studentId,
        @Param("subject") String subject
    );
    
    // Compter les analyses par cluster pour un niveau et matière
    @Query("SELECT ca.clusterAssigned, COUNT(ca) FROM ClusteringAnalysis ca " +
           "WHERE ca.subject = :subject AND ca.level = :level " +
           "GROUP BY ca.clusterAssigned")
    List<Object[]> getClusterDistribution(
        @Param("subject") String subject,
        @Param("level") String level
    );
    
    // Obtenir la confiance moyenne par cluster
    @Query("SELECT ca.clusterAssigned, AVG(ca.confidenceScore) FROM ClusteringAnalysis ca " +
           "WHERE ca.subject = :subject AND ca.level = :level " +
           "GROUP BY ca.clusterAssigned")
    List<Object[]> getAverageConfidenceByCluster(
        @Param("subject") String subject,
        @Param("level") String level
    );
}

