package com.tarl.gatewayservice.security;

import io.jsonwebtoken.*;
import io.jsonwebtoken.security.Keys;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import javax.crypto.SecretKey;
import java.util.Date;
import java.util.function.Function;

/**
 * Utilitaire pour la gestion des tokens JWT.
 * Permet de générer, valider et extraire des informations des tokens JWT.
 */
@Component
public class JwtTokenUtil {

    // Clé secrète pour signer les tokens JWT
    @Value("${jwt.secret}")
    private String jwtSecret;

    // Durée de validité des tokens en millisecondes (15 minutes)
    @Value("${jwt.expiration}")
    private int jwtExpiration;

    /**
     * Extraction du nom d'utilisateur (email) depuis le token JWT.
     * 
     * @param token Token JWT
     * @return Nom d'utilisateur (email)
     */
    public String getEmailFromToken(String token) {
        return getClaimFromToken(token, Claims::getSubject);
    }

    /**
     * Extraction du rôle de l'utilisateur depuis le token JWT.
     * 
     * @param token Token JWT
     * @return Rôle de l'utilisateur
     */
    public String getRoleFromToken(String token) {
        Claims claims = getAllClaimsFromToken(token);
        return claims.get("role", String.class);
    }

    /**
     * Extraction de l'ID utilisateur depuis le token JWT.
     * 
     * @param token Token JWT
     * @return ID utilisateur
     */
    public Long getUserIdFromToken(String token) {
        Claims claims = getAllClaimsFromToken(token);
        return claims.get("userId", Long.class);
    }

    /**
     * Extraction de la date d'expiration du token.
     * 
     * @param token Token JWT
     * @return Date d'expiration
     */
    public Date getExpirationDateFromToken(String token) {
        return getClaimFromToken(token, Claims::getExpiration);
    }

    /**
     * Extraction d'une information spécifique du token.
     * 
     * @param token          Token JWT
     * @param claimsResolver Fonction pour extraire l'information
     * @param <T>            Type de l'information
     * @return Information extraite
     */
    public <T> T getClaimFromToken(String token, Function<Claims, T> claimsResolver) {
        final Claims claims = getAllClaimsFromToken(token);
        return claimsResolver.apply(claims);
    }

    /**
     * Extraction de toutes les informations du token.
     * 
     * @param token Token JWT
     * @return Toutes les informations (claims)
     */
    private Claims getAllClaimsFromToken(String token) {
        SecretKey secretKey = Keys.hmacShaKeyFor(jwtSecret.getBytes());
        return Jwts.parserBuilder()
                .setSigningKey(secretKey)
                .build()
                .parseClaimsJws(token)
                .getBody();
    }

    /**
     * Vérification si le token est expiré.
     * 
     * @param token Token JWT
     * @return true si expiré, false sinon
     */
    private Boolean isTokenExpired(String token) {
        final Date expiration = getExpirationDateFromToken(token);
        return expiration.before(new Date());
    }

    /**
     * Validation du token JWT.
     * 
     * @param token Token JWT
     * @return true si valide, false sinon
     */
    public Boolean validateToken(String token) {
        try {
            SecretKey secretKey = Keys.hmacShaKeyFor(jwtSecret.getBytes());
            Jwts.parserBuilder().setSigningKey(secretKey).build().parseClaimsJws(token);
            return !isTokenExpired(token);
        } catch (JwtException | IllegalArgumentException e) {
            return false;
        }
    }
}