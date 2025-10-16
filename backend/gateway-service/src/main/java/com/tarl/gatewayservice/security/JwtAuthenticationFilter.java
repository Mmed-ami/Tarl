package com.tarl.gatewayservice.security;

import org.springframework.http.HttpHeaders;
import org.springframework.http.server.reactive.ServerHttpRequest;
import org.springframework.security.authentication.ReactiveAuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.ReactiveSecurityContextHolder;
import org.springframework.security.core.context.SecurityContext;
import org.springframework.security.core.context.SecurityContextImpl;
import org.springframework.security.web.server.context.NoOpServerSecurityContextRepository;
import org.springframework.security.web.server.context.ServerSecurityContextRepository;
import org.springframework.security.web.server.WebFilterExchange;
import org.springframework.security.web.server.authentication.ServerAuthenticationEntryPointFailureHandler;
import org.springframework.security.web.server.authentication.WebFilterChainServerAuthenticationSuccessHandler;
import org.springframework.security.web.server.util.matcher.ServerWebExchangeMatcher;
import org.springframework.security.web.server.util.matcher.ServerWebExchangeMatchers;
import org.springframework.web.server.ServerWebExchange;
import org.springframework.web.server.WebFilter;
import org.springframework.web.server.WebFilterChain;
import reactor.core.publisher.Mono;

/**
 * Filtre d'authentification JWT pour l'API Gateway.
 * Intercepte les requêtes entrantes et valide les tokens JWT.
 */
public class JwtAuthenticationFilter implements WebFilter {

    private final JwtTokenUtil jwtTokenUtil;
    private final ServerWebExchangeMatcher requiresAuthenticationMatcher = ServerWebExchangeMatchers
            .pathMatchers("/**");
    private final ServerAuthenticationEntryPointFailureHandler authenticationFailureHandler = new ServerAuthenticationEntryPointFailureHandler(
            (exchange, ex) -> Mono.error(ex));
    private final WebFilterChainServerAuthenticationSuccessHandler authenticationSuccessHandler = new WebFilterChainServerAuthenticationSuccessHandler();
    private final ServerSecurityContextRepository securityContextRepository = NoOpServerSecurityContextRepository
            .getInstance();
    private final ReactiveAuthenticationManager authenticationManager = new ReactiveAuthenticationManager() {
        @Override
        public Mono<Authentication> authenticate(Authentication authentication) {
            return Mono.just(authentication);
        }
    };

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

        // TOUJOURS autoriser les routes publiques - AUCUNE authentification
        if (path.startsWith("/api/auth/") ||
            path.equals("/api/health") ||
            path.startsWith("/api/public/") ||
            path.startsWith("/api/users/public/") ||
            request.getMethod().name().equals("OPTIONS")) {
            return chain.filter(exchange);
        }

        // Extraire le token JWT de l'en-tête Authorization
        String token = getTokenFromRequest(request);
        
        // Si aucun token n'est présent, continuer sans authentification
        if (token == null) {
            return chain.filter(exchange);
        }
        
        // Valider le token JWT
        if (jwtTokenUtil.validateToken(token)) {
            // Extraire les informations de l'utilisateur depuis le token
            String email = jwtTokenUtil.getEmailFromToken(token);
            String role = jwtTokenUtil.getRoleFromToken(token);
            Long userId = jwtTokenUtil.getUserIdFromToken(token);
            
            // Créer une authentification avec les informations de l'utilisateur
            UsernamePasswordAuthenticationToken authentication =
                new UsernamePasswordAuthenticationToken(email, null,
                    java.util.Collections.singletonList(new org.springframework.security.core.authority.SimpleGrantedAuthority("ROLE_" + role)));
            
            // Créer un contexte de sécurité avec l'authentification
            SecurityContext context = new SecurityContextImpl(authentication);
            
            // Continuer la chaîne de filtres avec le contexte de sécurité
            return chain.filter(exchange)
                .contextWrite(ReactiveSecurityContextHolder.withSecurityContext(Mono.just(context)));
        }
        
        // Si le token n'est pas valide, continuer sans authentification
        return chain.filter(exchange);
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