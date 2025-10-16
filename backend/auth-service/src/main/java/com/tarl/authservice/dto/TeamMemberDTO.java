package com.tarl.authservice.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO pour représenter un membre de l'équipe pédagogique
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TeamMemberDTO {
    
    private Long id;
    private Long userId;
    private String firstName;
    private String lastName;
    private String fullName;
    private String email;
    private String subject;
    private String phone;
    private Integer experienceYears;
    
    /**
     * Constructeur pour faciliter la création
     */
    public TeamMemberDTO(Long id, String firstName, String lastName, String email, String subject) {
        this.id = id;
        this.firstName = firstName;
        this.lastName = lastName;
        this.fullName = firstName + " " + lastName;
        this.email = email;
        this.subject = subject;
    }
}

