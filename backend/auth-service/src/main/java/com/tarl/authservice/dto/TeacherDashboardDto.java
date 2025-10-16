package com.tarl.authservice.dto;

import java.util.List;

public class TeacherDashboardDto {
    private TeacherInfoDto teacherInfo;
    private DashboardStatsDto stats;
    private List<ClassSummaryDto> classes;
    private List<TarlGroupDto> tarlGroups;
    private List<RecentActivityDto> recentActivities;

    // Classe interne pour les informations de l'enseignant
    public static class TeacherInfoDto {
        private Long id;
        private String firstName;
        private String lastName;
        private String email;
        private String subject;
        private String school;

        // Getters et Setters
        public Long getId() { return id; }
        public void setId(Long id) { this.id = id; }

        public String getFirstName() { return firstName; }
        public void setFirstName(String firstName) { this.firstName = firstName; }

        public String getLastName() { return lastName; }
        public void setLastName(String lastName) { this.lastName = lastName; }

        public String getEmail() { return email; }
        public void setEmail(String email) { this.email = email; }

        public String getSubject() { return subject; }
        public void setSubject(String subject) { this.subject = subject; }

        public String getSchool() { return school; }
        public void setSchool(String school) { this.school = school; }
    }

    // Classe interne pour les statistiques
    public static class DashboardStatsDto {
        private Integer totalStudents;
        private Integer totalClasses;
        private Integer totalTarlGroups;
        private Integer studentsInTarlGroups;
        private Double averageProgress;
        private Integer studentsNeedingAttention;

        // Getters et Setters
        public Integer getTotalStudents() { return totalStudents; }
        public void setTotalStudents(Integer totalStudents) { this.totalStudents = totalStudents; }

        public Integer getTotalClasses() { return totalClasses; }
        public void setTotalClasses(Integer totalClasses) { this.totalClasses = totalClasses; }

        public Integer getTotalTarlGroups() { return totalTarlGroups; }
        public void setTotalTarlGroups(Integer totalTarlGroups) { this.totalTarlGroups = totalTarlGroups; }

        public Integer getStudentsInTarlGroups() { return studentsInTarlGroups; }
        public void setStudentsInTarlGroups(Integer studentsInTarlGroups) { 
            this.studentsInTarlGroups = studentsInTarlGroups; 
        }

        public Double getAverageProgress() { return averageProgress; }
        public void setAverageProgress(Double averageProgress) { this.averageProgress = averageProgress; }

        public Integer getStudentsNeedingAttention() { return studentsNeedingAttention; }
        public void setStudentsNeedingAttention(Integer studentsNeedingAttention) { 
            this.studentsNeedingAttention = studentsNeedingAttention; 
        }
    }

    // Classe interne pour le résumé des classes
    public static class ClassSummaryDto {
        private Long id;
        private String className;
        private String level;
        private Integer studentCount;
        private Double averageProgress;
        private List<String> subjects;

        // Getters et Setters
        public Long getId() { return id; }
        public void setId(Long id) { this.id = id; }

        public String getClassName() { return className; }
        public void setClassName(String className) { this.className = className; }

        public String getLevel() { return level; }
        public void setLevel(String level) { this.level = level; }

        public Integer getStudentCount() { return studentCount; }
        public void setStudentCount(Integer studentCount) { this.studentCount = studentCount; }

        public Double getAverageProgress() { return averageProgress; }
        public void setAverageProgress(Double averageProgress) { this.averageProgress = averageProgress; }

        public List<String> getSubjects() { return subjects; }
        public void setSubjects(List<String> subjects) { this.subjects = subjects; }
    }

    // Classe interne pour les activités récentes
    public static class RecentActivityDto {
        private String type;
        private String description;
        private String timestamp;
        private String studentName;

        // Getters et Setters
        public String getType() { return type; }
        public void setType(String type) { this.type = type; }

        public String getDescription() { return description; }
        public void setDescription(String description) { this.description = description; }

        public String getTimestamp() { return timestamp; }
        public void setTimestamp(String timestamp) { this.timestamp = timestamp; }

        public String getStudentName() { return studentName; }
        public void setStudentName(String studentName) { this.studentName = studentName; }
    }

    // Constructeurs
    public TeacherDashboardDto() {
        this.stats = new DashboardStatsDto();
    }

    // Getters et Setters
    public TeacherInfoDto getTeacherInfo() { return teacherInfo; }
    public void setTeacherInfo(TeacherInfoDto teacherInfo) { this.teacherInfo = teacherInfo; }

    public DashboardStatsDto getStats() { return stats; }
    public void setStats(DashboardStatsDto stats) { this.stats = stats; }

    public List<ClassSummaryDto> getClasses() { return classes; }
    public void setClasses(List<ClassSummaryDto> classes) { this.classes = classes; }

    public List<TarlGroupDto> getTarlGroups() { return tarlGroups; }
    public void setTarlGroups(List<TarlGroupDto> tarlGroups) { this.tarlGroups = tarlGroups; }

    public List<RecentActivityDto> getRecentActivities() { return recentActivities; }
    public void setRecentActivities(List<RecentActivityDto> recentActivities) { 
        this.recentActivities = recentActivities; 
    }
}

