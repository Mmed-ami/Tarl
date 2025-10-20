package com.tarl.assessmentservice.controller;

import com.tarl.assessmentservice.service.PDFReportService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.HashMap;
import java.util.Map;

/**
 * Contrôleur pour la génération de rapports PDF
 */
@RestController
@RequestMapping("/api/reports")
@RequiredArgsConstructor
@Slf4j
@CrossOrigin(origins = "*")
public class PDFReportController {

    private final PDFReportService pdfReportService;

    /**
     * Génère un rapport PDF pour un étudiant
     * GET /api/reports/student/{studentId}/pdf
     */
    @GetMapping("/student/{studentId}/pdf")
    public ResponseEntity<?> generateStudentReport(
            @PathVariable Long studentId,
            @RequestParam(required = false, defaultValue = "Étudiant") String studentName,
            @RequestParam(required = false, defaultValue = "École Fakih Abdessalam Ezzahraoui") String schoolName) {
        
        try {
            log.info("Génération du rapport PDF pour l'étudiant {}", studentId);
            
            byte[] pdfContent = pdfReportService.generateStudentReport(studentId, studentName, schoolName);
            
            String filename = String.format("rapport_etudiant_%d_%s.pdf", 
                    studentId, 
                    LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMdd_HHmmss")));
            
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_PDF);
            headers.setContentDispositionFormData("attachment", filename);
            headers.setContentLength(pdfContent.length);
            
            return ResponseEntity.ok()
                    .headers(headers)
                    .body(pdfContent);
                    
        } catch (Exception e) {
            log.error("Erreur lors de la génération du rapport PDF pour l'étudiant {}", studentId, e);
            
            Map<String, String> errorResponse = new HashMap<>();
            errorResponse.put("error", "Erreur lors de la génération du rapport PDF: " + e.getMessage());
            errorResponse.put("timestamp", LocalDateTime.now().toString());
            
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(errorResponse);
        }
    }

    /**
     * Génère un rapport PDF pour une classe
     * GET /api/reports/class/{classId}/pdf
     */
    @GetMapping("/class/{classId}/pdf")
    public ResponseEntity<?> generateClassReport(
            @PathVariable Long classId,
            @RequestParam(required = false, defaultValue = "Classe") String className,
            @RequestParam(required = false, defaultValue = "École Fakih Abdessalam Ezzahraoui") String schoolName) {
        
        try {
            log.info("Génération du rapport PDF pour la classe {}", classId);
            
            byte[] pdfContent = pdfReportService.generateClassReport(classId, className, schoolName);
            
            String filename = String.format("rapport_classe_%d_%s.pdf", 
                    classId, 
                    LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMdd_HHmmss")));
            
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_PDF);
            headers.setContentDispositionFormData("attachment", filename);
            headers.setContentLength(pdfContent.length);
            
            return ResponseEntity.ok()
                    .headers(headers)
                    .body(pdfContent);
                    
        } catch (Exception e) {
            log.error("Erreur lors de la génération du rapport PDF pour la classe {}", classId, e);
            
            Map<String, String> errorResponse = new HashMap<>();
            errorResponse.put("error", "Erreur lors de la génération du rapport PDF: " + e.getMessage());
            errorResponse.put("timestamp", LocalDateTime.now().toString());
            
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(errorResponse);
        }
    }

    /**
     * Génère un rapport PDF pour un test spécifique
     * GET /api/reports/test/{testId}/pdf
     */
    @GetMapping("/test/{testId}/pdf")
    public ResponseEntity<?> generateTestReport(
            @PathVariable Long testId,
            @RequestParam(required = false) Long classId,
            @RequestParam(required = false, defaultValue = "Test") String testName,
            @RequestParam(required = false, defaultValue = "École Fakih Abdessalam Ezzahraoui") String schoolName) {
        
        try {
            log.info("Génération du rapport PDF pour le test {}", testId);
            
            // Pour l'instant, on génère un rapport de classe si classId est fourni
            if (classId != null) {
                byte[] pdfContent = pdfReportService.generateClassReport(classId, testName, schoolName);
                
                String filename = String.format("rapport_test_%d_%s.pdf", 
                        testId, 
                        LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMdd_HHmmss")));
                
                HttpHeaders headers = new HttpHeaders();
                headers.setContentType(MediaType.APPLICATION_PDF);
                headers.setContentDispositionFormData("attachment", filename);
                headers.setContentLength(pdfContent.length);
                
                return ResponseEntity.ok()
                        .headers(headers)
                        .body(pdfContent);
            } else {
                Map<String, String> errorResponse = new HashMap<>();
                errorResponse.put("error", "L'ID de classe est requis pour générer le rapport de test");
                return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(errorResponse);
            }
                    
        } catch (Exception e) {
            log.error("Erreur lors de la génération du rapport PDF pour le test {}", testId, e);
            
            Map<String, String> errorResponse = new HashMap<>();
            errorResponse.put("error", "Erreur lors de la génération du rapport PDF: " + e.getMessage());
            errorResponse.put("timestamp", LocalDateTime.now().toString());
            
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(errorResponse);
        }
    }

    /**
     * Génère un rapport PDF pour un bilan spécifique
     * GET /api/reports/bilan/{sessionId}/pdf
     */
    @GetMapping("/bilan/{sessionId}/pdf")
    public ResponseEntity<?> generateBilanReport(
            @PathVariable Long sessionId,
            @RequestParam(required = false, defaultValue = "Étudiant") String studentName,
            @RequestParam(required = false, defaultValue = "École Fakih Abdessalam Ezzahraoui") String schoolName) {
        
        try {
            log.info("Génération du rapport PDF pour le bilan de session {}", sessionId);
            
            // Pour l'instant, on génère un rapport d'étudiant
            // TODO: Récupérer l'ID de l'étudiant à partir de la session
            Long studentId = 1L; // Placeholder - à implémenter
            
            byte[] pdfContent = pdfReportService.generateStudentReport(studentId, studentName, schoolName);
            
            String filename = String.format("rapport_bilan_%d_%s.pdf", 
                    sessionId, 
                    LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMdd_HHmmss")));
            
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_PDF);
            headers.setContentDispositionFormData("attachment", filename);
            headers.setContentLength(pdfContent.length);
            
            return ResponseEntity.ok()
                    .headers(headers)
                    .body(pdfContent);
                    
        } catch (Exception e) {
            log.error("Erreur lors de la génération du rapport PDF pour le bilan de session {}", sessionId, e);
            
            Map<String, String> errorResponse = new HashMap<>();
            errorResponse.put("error", "Erreur lors de la génération du rapport PDF: " + e.getMessage());
            errorResponse.put("timestamp", LocalDateTime.now().toString());
            
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(errorResponse);
        }
    }

    /**
     * Vérifie la disponibilité du service de génération PDF
     * GET /api/reports/health
     */
    @GetMapping("/health")
    public ResponseEntity<Map<String, String>> healthCheck() {
        Map<String, String> response = new HashMap<>();
        response.put("status", "OK");
        response.put("service", "PDF Report Service");
        response.put("timestamp", LocalDateTime.now().toString());
        response.put("message", "Service de génération PDF opérationnel");
        
        return ResponseEntity.ok(response);
    }
}
