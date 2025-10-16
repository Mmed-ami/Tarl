package com.tarl.authservice.security;

import org.springframework.security.crypto.password.PasswordEncoder;

/**
 * PasswordEncoder qui stocke les mots de passe en texte clair
 * ATTENTION : À utiliser uniquement pour le développement/test
 */
public class PlainTextPasswordEncoder implements PasswordEncoder {

    @Override
    public String encode(CharSequence rawPassword) {
        // Retourne le mot de passe en texte clair sans hashage
        return rawPassword.toString();
    }

    @Override
    public boolean matches(CharSequence rawPassword, String encodedPassword) {
        // Compare directement les mots de passe en texte clair
        return rawPassword.toString().equals(encodedPassword);
    }
}

