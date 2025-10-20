package com.tarl.authservice.dto;

import java.util.List;

public class BulkUserCreateRequest {
    private List<UserCreateDto> users;

    public BulkUserCreateRequest() {
    }

    public BulkUserCreateRequest(List<UserCreateDto> users) {
        this.users = users;
    }

    public List<UserCreateDto> getUsers() {
        return users;
    }

    public void setUsers(List<UserCreateDto> users) {
        this.users = users;
    }
    
    // Inner class for individual user data
    public static class UserCreateDto {
        private String firstName;
        private String lastName;
        private String email;
        private String role;
        private String classLevel;
        private String phoneNumber;
        private String password;

        public UserCreateDto() {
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

        public String getEmail() {
            return email;
        }

        public void setEmail(String email) {
            this.email = email;
        }

        public String getRole() {
            return role;
        }

        public void setRole(String role) {
            this.role = role;
        }

        public String getClassLevel() {
            return classLevel;
        }

        public void setClassLevel(String classLevel) {
            this.classLevel = classLevel;
        }

        public String getPhoneNumber() {
            return phoneNumber;
        }

        public void setPhoneNumber(String phoneNumber) {
            this.phoneNumber = phoneNumber;
        }

        public String getPassword() {
            return password;
        }

        public void setPassword(String password) {
            this.password = password;
        }
    }
}

