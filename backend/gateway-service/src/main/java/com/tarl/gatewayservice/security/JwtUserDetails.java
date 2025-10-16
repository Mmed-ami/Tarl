package com.tarl.gatewayservice.security;

/**
 * Détails de l'utilisateur extraits du token JWT.
 * Contient les informations essentielles pour l'authentification et le contrôle
 * d'accès.
 */
public class JwtUserDetails {
    private final Long userId;
    private final String email;
    private final String role;

    public JwtUserDetails(Long userId, String email, String role) {
        this.userId = userId;
        this.email = email;
        this.role = role;
    }

    public Long getUserId() {
        return userId;
    }

    public String getEmail() {
        return email;
    }

    public String getRole() {
        return role;
    }

    @Override
    public String toString() {
        return "JwtUserDetails{" +
                "userId=" + userId +
                ", email='" + email + '\'' +
                ", role='" + role + '\'' +
                '}';
    }
}