package com.tarl.authservice.controller;

import com.tarl.authservice.dto.*;
import com.tarl.authservice.entity.User;
import com.tarl.authservice.repository.UserRepository;
import com.tarl.authservice.service.AuthService;
import com.tarl.authservice.security.JwtTokenUtil;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;
import java.util.Optional;

import java.util.HashMap;
import java.util.Map;
import java.util.Optional;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

    @Autowired
    private AuthService authService;

    @Autowired
    private JwtTokenUtil jwtTokenUtil;

    @Autowired
    private UserRepository userRepository;

    @GetMapping("/health")
    public ResponseEntity<Map<String, String>> healthCheck() {
        Map<String, String> response = new HashMap<>();
        response.put("status", "OK");
        response.put("message", "TARL Auth Service is running");
        response.put("service", "auth-service");
        return ResponseEntity.ok(response);
    }

    @PostMapping("/login")
    public ResponseEntity<?> login(@Valid @RequestBody LoginRequest loginRequest) {
        try {
            JwtResponse jwtResponse = authService.login(loginRequest);
            return ResponseEntity.ok(jwtResponse);
        } catch (Exception e) {
            Map<String, String> errorResponse = new HashMap<>();
            errorResponse.put("error", e.getMessage());
            return ResponseEntity.badRequest().body(errorResponse);
        }
    }

    @PostMapping("/register")
    public ResponseEntity<?> register(@Valid @RequestBody RegisterRequest registerRequest) {
        try {
            JwtResponse jwtResponse = authService.register(registerRequest);
            return ResponseEntity.ok(jwtResponse);
        } catch (Exception e) {
            Map<String, String> errorResponse = new HashMap<>();
            errorResponse.put("error", e.getMessage());
            return ResponseEntity.badRequest().body(errorResponse);
        }
    }

    @PostMapping("/register-extended")
    public ResponseEntity<?> registerExtended(@Valid @RequestBody RegisterRequestExtended registerRequest) {
        try {
            JwtResponse jwtResponse = authService.registerExtended(registerRequest);
            return ResponseEntity.ok(jwtResponse);
        } catch (Exception e) {
            Map<String, String> errorResponse = new HashMap<>();
            errorResponse.put("error", e.getMessage());
            return ResponseEntity.badRequest().body(errorResponse);
        }
    }

    @PostMapping("/request-password-reset")
    public ResponseEntity<?> requestPasswordReset(@Valid @RequestBody PasswordResetRequest passwordResetRequest) {
        try {
            PasswordResetResponse response = authService.requestPasswordReset(passwordResetRequest.getEmail());
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            Map<String, String> errorResponse = new HashMap<>();
            errorResponse.put("error", e.getMessage());
            return ResponseEntity.badRequest().body(errorResponse);
        }
    }

    @PostMapping("/reset-password")
    public ResponseEntity<?> resetPassword(@Valid @RequestBody Map<String, String> resetRequest) {
        try {
            String email = resetRequest.get("email");
            String newPassword = resetRequest.get("newPassword");

            if (email == null || newPassword == null) {
                Map<String, String> errorResponse = new HashMap<>();
                errorResponse.put("error", "Email et nouveau mot de passe requis");
                return ResponseEntity.badRequest().body(errorResponse);
            }

            PasswordResetResponse response = authService.resetPassword(email, newPassword);
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            Map<String, String> errorResponse = new HashMap<>();
            errorResponse.put("error", e.getMessage());
            return ResponseEntity.badRequest().body(errorResponse);
        }
    }

    @PostMapping("/logout")
    public ResponseEntity<?> logout() {
        MessageResponse messageResponse = new MessageResponse("Déconnexion réussie");
        return ResponseEntity.ok(messageResponse);
    }

    @PostMapping("/refresh")
    public ResponseEntity<?> refresh(@RequestBody TokenRefreshRequest tokenRefreshRequest) {
        try {
            String refreshToken = tokenRefreshRequest.getRefreshToken();

            if (refreshToken == null || !authService.validateToken(refreshToken)) {
                Map<String, String> errorResponse = new HashMap<>();
                errorResponse.put("error", "Refresh token invalide");
                return ResponseEntity.badRequest().body(errorResponse);
            }

            String email = authService.getEmailFromToken(refreshToken);
            Long userId = authService.getUserIdFromToken(refreshToken);

            // Get user role from database
            Optional<User> userOptional = userRepository.findById(userId);
            String role = "USER"; // Default role
            if (userOptional.isPresent()) {
                role = userOptional.get().getRole().name();
            }

            // Generate new access token
            String token = jwtTokenUtil.generateAccessToken(email, role, userId);
            String newRefreshToken = refreshToken; // In a real app, you might want to generate a new refresh token

            TokenRefreshResponse tokenRefreshResponse = new TokenRefreshResponse(token, newRefreshToken);
            return ResponseEntity.ok(tokenRefreshResponse);
        } catch (Exception e) {
            Map<String, String> errorResponse = new HashMap<>();
            errorResponse.put("error", "Erreur lors du rafraîchissement du token");
            return ResponseEntity.badRequest().body(errorResponse);
        }
    }

    @GetMapping("/verify")
    public ResponseEntity<?> verify(@RequestHeader("Authorization") String authorizationHeader) {
        try {
            if (authorizationHeader == null || !authorizationHeader.startsWith("Bearer ")) {
                Map<String, Object> response = new HashMap<>();
                response.put("valid", false);
                return ResponseEntity.ok(response);
            }

            String token = authorizationHeader.substring(7);

            if (authService.validateToken(token)) {
                String email = authService.getEmailFromToken(token);
                String role = authService.getRoleFromToken(token);
                Long userId = authService.getUserIdFromToken(token);

                Map<String, Object> response = new HashMap<>();
                response.put("valid", true);
                response.put("email", email);
                response.put("role", role);
                response.put("userId", userId);
                return ResponseEntity.ok(response);
            } else {
                Map<String, Object> response = new HashMap<>();
                response.put("valid", false);
                return ResponseEntity.ok(response);
            }
        } catch (Exception e) {
            Map<String, Object> response = new HashMap<>();
            response.put("valid", false);
            return ResponseEntity.ok(response);
        }
    }
}