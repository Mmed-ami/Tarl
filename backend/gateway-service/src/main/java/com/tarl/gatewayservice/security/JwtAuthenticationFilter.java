package com.tarl.gatewayservice.security;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.HttpHeaders;
import org.springframework.http.server.reactive.ServerHttpRequest;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.ReactiveSecurityContextHolder;
import org.springframework.security.core.context.SecurityContext;
import org.springframework.security.core.context.SecurityContextImpl;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.web.server.ServerWebExchange;
import org.springframework.web.server.WebFilter;
import org.springframework.web.server.WebFilterChain;
import reactor.core.publisher.Mono;

import java.util.Collections;

/**
 * Filtre d'authentification JWT pour l'API Gateway.
 * Intercepte les requêtes entrantes et valide les tokens JWT.
 * 
 * CORRECTION: Implémentation simplifiée et correcte pour WebFlux
 */
public class JwtAuthenticationFilter implements WebFilter {

    private static final Logger log = LoggerFactory.getLogger(JwtAuthenticationFilter.class);
    private final JwtTokenUtil jwtTokenUtil;

    public JwtAuthenticationFilter(JwtTokenUtil jwtTokenUtil) {
        this.jwtTokenUtil = jwtTokenUtil;
    }

    /**
     * Méthode principale du filtre qui traite chaque requête.
     * 
     * @param exchange Requête/réponse HTTP
     * @param chain    Chaîne de filtres suivants
     * @return Mono<Void> pour la complétion asynchrone
     */
    @Override
    public Mono<Void> filter(ServerWebExchange exchange, WebFilterChain chain) {
        ServerHttpRequest request = exchange.getRequest();
        String path = request.getPath().value();
        String method = request.getMethod().name();

        // TOUJOURS autoriser les routes publiques - AUCUNE authentification
        if (isPublicPath(path, method)) {
            log.debug("🔓 Route publique autorisée: {} {}", method, path);
            return chain.filter(exchange);
        }

        // Extraire le token JWT de l'en-tête Authorization
        String token = getTokenFromRequest(request);
        
        // Si aucun token n'est présent, continuer sans authentification
        if (token == null) {
            log.debug("⚠️ Aucun token JWT trouvé pour: {} {}", method, path);
            return chain.filter(exchange);
        }
        
        // Valider et utiliser le token JWT
        return authenticateWithToken(token, exchange, chain);
    }

    /**
     * Vérifie si le chemin est public (ne nécessite pas d'authentification)
     */
    private boolean isPublicPath(String path, String method) {
        return path.startsWith("/api/auth/") ||
               path.equals("/api/health") ||
               path.startsWith("/api/public/") ||
               path.startsWith("/api/users/public/") ||
               method.equals("OPTIONS");
    }

    /**
     * Authentifie l'utilisateur avec le token JWT et continue la chaîne de filtres
     */
    private Mono<Void> authenticateWithToken(String token, ServerWebExchange exchange, WebFilterChain chain) {
        try {
            // Valider le token JWT
            if (!jwtTokenUtil.validateToken(token)) {
                log.warn("❌ Token JWT invalide");
                return chain.filter(exchange);
            }
            
            // Extraire les informations de l'utilisateur depuis le token
            String email = jwtTokenUtil.getEmailFromToken(token);
            String role = jwtTokenUtil.getRoleFromToken(token);
            Long userId = jwtTokenUtil.getUserIdFromToken(token);
            
            log.debug("✅ Token JWT validé - User: {} (ID: {}), Role: {}", email, userId, role);
            
            // Créer une authentification avec les informations de l'utilisateur
            UsernamePasswordAuthenticationToken authentication =
                new UsernamePasswordAuthenticationToken(
                    email, 
                    null,
                    Collections.singletonList(new SimpleGrantedAuthority("ROLE_" + role))
                );
            
            // Ajouter les détails de l'utilisateur
            authentication.setDetails(userId);
            
            // Créer un contexte de sécurité avec l'authentification
            SecurityContext context = new SecurityContextImpl(authentication);
            
            // CORRECTION CRITIQUE: Utiliser UNIQUEMENT ReactiveSecurityContextHolder pour WebFlux
            // Ne PAS utiliser ctx.put() directement car cela cause un ClassCastException
            return chain.filter(exchange)
                .contextWrite(ReactiveSecurityContextHolder.withSecurityContext(Mono.just(context)));
                
        } catch (Exception e) {
            log.error("❌ Erreur lors de l'authentification JWT: {}", e.getMessage(), e);
            return chain.filter(exchange);
        }
    }

    /**
     * Extraction du token JWT de l'en-tête Authorization.
     * 
     * @param request Requête HTTP
     * @return Token JWT ou null si non présent
     */
    private String getTokenFromRequest(ServerHttpRequest request) {
        String bearerToken = request.getHeaders().getFirst(HttpHeaders.AUTHORIZATION);
        if (bearerToken != null && bearerToken.startsWith("Bearer ")) {
            return bearerToken.substring(7);
        }
        return null;
    }
}