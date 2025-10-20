package com.tarl.authservice.exception;

/**
 * Exception levée lors d'une validation métier échouée sur les équipes
 */
public class TeamValidationException extends RuntimeException {
    
    public TeamValidationException(String message) {
        super(message);
    }
    
    public TeamValidationException(String message, Throwable cause) {
        super(message, cause);
    }
}

