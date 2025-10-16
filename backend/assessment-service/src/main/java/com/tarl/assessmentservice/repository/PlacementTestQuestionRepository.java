package com.tarl.assessmentservice.repository;

import com.tarl.assessmentservice.entity.PlacementTestQuestion;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface PlacementTestQuestionRepository extends JpaRepository<PlacementTestQuestion, Long> {
    
    List<PlacementTestQuestion> findByTestId(Long testId);
    
    List<PlacementTestQuestion> findByDifficulty(String difficulty);
    
    List<PlacementTestQuestion> findByObjectiveCode(String objectiveCode);
}

