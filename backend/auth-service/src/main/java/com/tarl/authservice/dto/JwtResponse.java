package com.tarl.authservice.dto;

public class JwtResponse {
    private String token;
    private String refreshToken;
    private Long userId;
    private Long studentId;  // ID dans la table students (différent de userId)
    private String email;
    private String firstName;
    private String lastName;
    private String fullName;
    private String role;
    private String classLevel;  // Niveau de classe de l'étudiant (CE1-CE6)

    // Constructors
    public JwtResponse() {
    }

    public JwtResponse(String token, String refreshToken, Long userId, String email, String firstName, String lastName,
            String role) {
        this.token = token;
        this.refreshToken = refreshToken;
        this.userId = userId;
        this.email = email;
        this.firstName = firstName;
        this.lastName = lastName;
        this.fullName = firstName + " " + lastName;
        this.role = role;
    }
    
    public JwtResponse(String token, String refreshToken, Long userId, Long studentId, String email, String firstName, String lastName,
            String role) {
        this.token = token;
        this.refreshToken = refreshToken;
        this.userId = userId;
        this.studentId = studentId;
        this.email = email;
        this.firstName = firstName;
        this.lastName = lastName;
        this.fullName = firstName + " " + lastName;
        this.role = role;
    }

    // Getters and Setters
    public String getToken() {
        return token;
    }

    public void setToken(String token) {
        this.token = token;
    }

    public String getRefreshToken() {
        return refreshToken;
    }

    public void setRefreshToken(String refreshToken) {
        this.refreshToken = refreshToken;
    }

    public Long getUserId() {
        return userId;
    }

    public void setUserId(Long userId) {
        this.userId = userId;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getFirstName() {
        return firstName;
    }

    public void setFirstName(String firstName) {
        this.firstName = firstName;
    }

    public String getLastName() {
        return lastName;
    }

    public void setLastName(String lastName) {
        this.lastName = lastName;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public Long getStudentId() {
        return studentId;
    }

    public void setStudentId(Long studentId) {
        this.studentId = studentId;
    }

    public String getClassLevel() {
        return classLevel;
    }

    public void setClassLevel(String classLevel) {
        this.classLevel = classLevel;
    }
}