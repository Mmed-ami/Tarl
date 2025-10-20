package com.tarl.assessmentservice.util;

import java.text.Normalizer;

/**
 * Utilitaire pour normaliser les chaînes de caractères
 * Gère la casse et les accents pour les recherches insensibles
 */
public class StringNormalizer {
    
    /**
     * Normalise une chaîne en enlevant les accents et en mettant en minuscules
     * Ex: "Mathématiques" -> "mathematiques"
     * Ex: "Français" -> "francais"
     */
    public static String normalize(String input) {
        if (input == null) {
            return null;
        }
        
        // Enlever les accents
        String normalized = Normalizer.normalize(input, Normalizer.Form.NFD);
        normalized = normalized.replaceAll("\\p{M}", "");
        
        // Mettre en minuscules
        return normalized.toLowerCase().trim();
    }
    
    /**
     * Compare deux chaînes de manière insensible à la casse et aux accents
     */
    public static boolean equalsIgnoreCaseAndAccents(String str1, String str2) {
        if (str1 == null && str2 == null) {
            return true;
        }
        if (str1 == null || str2 == null) {
            return false;
        }
        return normalize(str1).equals(normalize(str2));
    }
    
    /**
     * Convertit le nom de matière normalisé vers le format de la base de données
     * Ex: "mathematiques" -> "Mathématiques"
     * Ex: "francais" -> "Français"
     * Ex: "arabe" -> "Arabe"
     */
    public static String toProperSubjectName(String normalizedSubject) {
        if (normalizedSubject == null) {
            return null;
        }
        
        String normalized = normalize(normalizedSubject);
        
        switch (normalized) {
            case "mathematiques":
            case "maths":
            case "math":
                return "Mathématiques";
            case "francais":
            case "français":
            case "french":
                return "Français";
            case "arabe":
            case "arabic":
                return "Arabe";
            default:
                // Capitalize first letter
                return normalized.substring(0, 1).toUpperCase() + normalized.substring(1);
        }
    }
    
    /**
     * Convertit le niveau normalisé vers le format de la base de données
     * Ex: "ce1" -> "CE1"
     * Ex: "Ce2" -> "CE2"
     */
    public static String toProperLevelName(String normalizedLevel) {
        if (normalizedLevel == null) {
            return null;
        }
        
        return normalizedLevel.toUpperCase().trim();
    }
}

