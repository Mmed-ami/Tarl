package com.tarl.aiservice.service;

import com.tarl.aiservice.dto.*;
import com.tarl.aiservice.entity.LearningGroup;
import com.tarl.aiservice.entity.LearningGroupStudent;
import com.tarl.aiservice.repository.LearningGroupRepository;
import com.tarl.aiservice.repository.LearningGroupStudentRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
public class LearningGroupService {

    private final LearningGroupRepository groupRepository;
    private final LearningGroupStudentRepository groupStudentRepository;
    private final GroupingAlgorithmService algorithmService;

    @Transactional
    public GroupingResultDTO createGroups(GroupingRequestDTO request) {
        log.info("Creating learning groups for class: {}, level: {}, subject: {}", 
            request.getClassId(), request.getLevel(), request.getSubject());
        
        return algorithmService.performGrouping(
            request.getStudents(),
            request.getOptimalGroupSize(),
            request.getAlgorithm(),
            request.getClassId(),
            request.getLevel(),
            request.getSubject()
        );
    }

    public LearningGroupDTO getGroup(Long groupId) {
        LearningGroup group = groupRepository.findById(groupId)
            .orElseThrow(() -> new RuntimeException("Group not found with id: " + groupId));
        return convertToDTO(group);
    }

    public List<LearningGroupDTO> getGroupsByClass(Long classId) {
        return groupRepository.findByClassId(classId).stream()
            .map(this::convertToDTO)
            .collect(Collectors.toList());
    }

    public List<LearningGroupDTO> getGroupsByLevel(String level) {
        return groupRepository.findByLevel(level).stream()
            .map(this::convertToDTO)
            .collect(Collectors.toList());
    }

    public List<LearningGroupDTO> getGroupsBySubject(String subject) {
        return groupRepository.findBySubject(subject).stream()
            .map(this::convertToDTO)
            .collect(Collectors.toList());
    }

    public List<LearningGroupDTO> getAllGroups() {
        return groupRepository.findAll().stream()
            .map(this::convertToDTO)
            .collect(Collectors.toList());
    }

    @Transactional
    public LearningGroupDTO updateGroupStudents(Long groupId, UpdateGroupStudentsDTO request) {
        LearningGroup group = groupRepository.findById(groupId)
            .orElseThrow(() -> new RuntimeException("Group not found with id: " + groupId));
        
        // Remove old students
        groupStudentRepository.deleteByGroupId(groupId);
        
        // Add new students
        List<LearningGroupStudent> students = request.getStudentIds().stream()
            .map(studentId -> LearningGroupStudent.builder()
                .groupId(groupId)
                .studentId(studentId)
                .assignedAt(LocalDateTime.now())
                .build())
            .collect(Collectors.toList());
        
        groupStudentRepository.saveAll(students);
        
        group.setStudentCount(students.size());
        group = groupRepository.save(group);
        
        return convertToDTO(group);
    }

    @Transactional
    public void moveStudent(Long groupId, MoveStudentDTO request) {
        // Remove from old group
        if (request.getFromGroupId() != null) {
            groupStudentRepository.deleteByGroupIdAndStudentId(request.getFromGroupId(), request.getStudentId());
        }
        
        // Add to new group
        LearningGroupStudent student = LearningGroupStudent.builder()
            .groupId(groupId)
            .studentId(request.getStudentId())
            .assignedAt(LocalDateTime.now())
            .build();
        groupStudentRepository.save(student);
        
        // Update student counts
        if (request.getFromGroupId() != null) {
            updateGroupStudentCount(request.getFromGroupId());
        }
        updateGroupStudentCount(groupId);
    }

    @Transactional
    public void deleteGroup(Long groupId) {
        groupStudentRepository.deleteByGroupId(groupId);
        groupRepository.deleteById(groupId);
    }

    public List<StudentDTO> getGroupStudents(Long groupId) {
        return groupStudentRepository.findByGroupId(groupId).stream()
            .map(gs -> StudentDTO.builder()
                .studentId(gs.getStudentId())
                .assignedAt(gs.getAssignedAt())
                .build())
            .collect(Collectors.toList());
    }

    public GroupStatsDTO getGroupStats(Long groupId) {
        LearningGroup group = groupRepository.findById(groupId)
            .orElseThrow(() -> new RuntimeException("Group not found with id: " + groupId));
        
        return GroupStatsDTO.builder()
            .groupId(groupId)
            .groupName(group.getGroupName())
            .studentCount(group.getStudentCount())
            .averageScore(group.getAverageScore())
            .level(group.getLevel())
            .subject(group.getSubject())
            .build();
    }

    public GroupLearningProfileDTO getGroupLearningProfile(Long groupId) {
        return GroupLearningProfileDTO.builder()
            .groupId(groupId)
            .build();
    }

    public List<GroupRecommendationDTO> getGroupRecommendations(Long groupId) {
        return List.of();
    }

    public List<GroupingHistoryDTO> getGroupingHistory(Long classId) {
        return List.of();
    }

    public GroupingValidationDTO validateGrouping(Long groupingId) {
        return GroupingValidationDTO.builder().build();
    }

    public AlgorithmMetricsDTO getAlgorithmMetrics(Long groupingId) {
        return AlgorithmMetricsDTO.builder().build();
    }

    public AlgorithmComparisonDTO compareAlgorithms(AlgorithmComparisonRequestDTO request) {
        return AlgorithmComparisonDTO.builder().build();
    }

    public RawGroupingDataDTO getRawGroupingData(Long groupingId) {
        return RawGroupingDataDTO.builder().build();
    }

    @Transactional
    public GroupingResultDTO regroupStudents(RegroupRequestDTO request) {
        return GroupingResultDTO.builder().build();
    }

    private void updateGroupStudentCount(Long groupId) {
        int count = groupStudentRepository.countByGroupId(groupId);
        groupRepository.findById(groupId).ifPresent(group -> {
            group.setStudentCount(count);
            groupRepository.save(group);
        });
    }

    private LearningGroupDTO convertToDTO(LearningGroup group) {
        return LearningGroupDTO.builder()
            .id(group.getId())
            .groupName(group.getGroupName())
            .classId(group.getClassId())
            .level(group.getLevel())
            .subject(group.getSubject())
            .studentCount(group.getStudentCount())
            .averageScore(group.getAverageScore())
            .homogeneityScore(group.getHomogeneityScore())
            .createdAt(group.getCreatedAt())
            .build();
    }
}

