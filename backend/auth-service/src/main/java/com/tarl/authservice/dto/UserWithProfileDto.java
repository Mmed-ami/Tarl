package com.tarl.authservice.dto;

import com.tarl.authservice.entity.User;
import com.tarl.authservice.entity.Student;
import com.tarl.authservice.entity.Teacher;
import com.tarl.authservice.entity.Admin;

public class UserWithProfileDto {
    private Long id;
    private String email;
    private String role;
    private Boolean isActive;
    private String createdAt;
    private String updatedAt;
    
    // Informations communes
    private String firstName;
    private String lastName;
    
    // Informations spécifiques aux étudiants
    private String classLevel;
    private String school;
    private String dateOfBirth;
    
    // Informations spécifiques aux enseignants
    private String teachingSubject;
    private String department;
    
    // Informations spécifiques aux administrateurs
    private String accessLevel;
    private String[] permissions;

    public UserWithProfileDto() {}

    public UserWithProfileDto(User user) {
        this.id = user.getId();
        this.email = user.getEmail();
        this.role = user.getRole().name();
        this.isActive = user.getIsActive();
        this.createdAt = user.getCreatedAt() != null ? user.getCreatedAt().toString() : null;
        this.updatedAt = user.getUpdatedAt() != null ? user.getUpdatedAt().toString() : null;
    }

    public UserWithProfileDto(User user, Student student) {
        this(user);
        if (student != null) {
            this.firstName = student.getFirstName();
            this.lastName = student.getLastName();
            this.classLevel = student.getClassLevel() != null ? student.getClassLevel().name() : null;
            this.school = student.getSchool();
            this.dateOfBirth = student.getDateOfBirth() != null ? student.getDateOfBirth().toString() : null;
        }
    }

    public UserWithProfileDto(User user, Teacher teacher) {
        this(user);
        if (teacher != null) {
            this.firstName = teacher.getFirstName();
            this.lastName = teacher.getLastName();
            this.teachingSubject = teacher.getSubject();
            this.department = teacher.getSchool();
        }
    }

    public UserWithProfileDto(User user, Admin admin) {
        this(user);
        if (admin != null) {
            this.firstName = admin.getFirstName();
            this.lastName = admin.getLastName();
            this.department = admin.getDepartment();
            this.accessLevel = admin.getAccessLevel() != null ? admin.getAccessLevel().name() : null;
            this.permissions = admin.getPermissions();
        }
    }

    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }

    public Boolean getIsActive() { return isActive; }
    public void setIsActive(Boolean isActive) { this.isActive = isActive; }

    public String getCreatedAt() { return createdAt; }
    public void setCreatedAt(String createdAt) { this.createdAt = createdAt; }

    public String getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(String updatedAt) { this.updatedAt = updatedAt; }

    public String getFirstName() { return firstName; }
    public void setFirstName(String firstName) { this.firstName = firstName; }

    public String getLastName() { return lastName; }
    public void setLastName(String lastName) { this.lastName = lastName; }

    public String getClassLevel() { return classLevel; }
    public void setClassLevel(String classLevel) { this.classLevel = classLevel; }

    public String getSchool() { return school; }
    public void setSchool(String school) { this.school = school; }

    public String getDateOfBirth() { return dateOfBirth; }
    public void setDateOfBirth(String dateOfBirth) { this.dateOfBirth = dateOfBirth; }

    public String getTeachingSubject() { return teachingSubject; }
    public void setTeachingSubject(String teachingSubject) { this.teachingSubject = teachingSubject; }

    public String getDepartment() { return department; }
    public void setDepartment(String department) { this.department = department; }

    public String getAccessLevel() { return accessLevel; }
    public void setAccessLevel(String accessLevel) { this.accessLevel = accessLevel; }

    public String[] getPermissions() { return permissions; }
    public void setPermissions(String[] permissions) { this.permissions = permissions; }
}
