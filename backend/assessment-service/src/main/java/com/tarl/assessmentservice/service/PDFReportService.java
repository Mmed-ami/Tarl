package com.tarl.assessmentservice.service;

import com.itextpdf.kernel.pdf.PdfDocument;
import com.itextpdf.kernel.pdf.PdfWriter;
import com.itextpdf.layout.Document;
import com.itextpdf.layout.element.Paragraph;
import com.itextpdf.layout.element.Table;
import com.itextpdf.layout.element.Cell;
import com.itextpdf.layout.properties.TextAlignment;
import com.itextpdf.layout.properties.UnitValue;
import com.tarl.assessmentservice.dto.TestResultDTO;
import com.tarl.assessmentservice.dto.StudentBilanDTO;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.io.ByteArrayOutputStream;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Map;

/**
 * Service pour la génération de rapports PDF
 */
@Service
@RequiredArgsConstructor
@Slf4j
public class PDFReportService {

    private final BilanResultsService bilanResultsService;
    private final ResultsService resultsService;

    /**
     * Génère un rapport PDF pour un étudiant
     */
    public byte[] generateStudentReport(Long studentId, String studentName, String schoolName) {
        try {
            ByteArrayOutputStream outputStream = new ByteArrayOutputStream();
            PdfWriter writer = new PdfWriter(outputStream);
            PdfDocument pdf = new PdfDocument(writer);
            Document document = new Document(pdf);

            // En-tête du rapport
            addHeader(document, studentName, schoolName);
            
            // Récupérer les données de l'étudiant
            List<StudentBilanDTO> bilans = bilanResultsService.getStudentBilans(studentId);
            List<TestResultDTO> results = resultsService.getStudentResults(studentId);
            
            // Résumé des performances
            addPerformanceSummary(document, bilans);
            
            // Détail des tests
            addTestDetails(document, bilans);
            
            // Analyse des erreurs
            addErrorAnalysis(document, bilans);
            
            // Recommandations
            addRecommendations(document, bilans);
            
            // Pied de page
            addFooter(document);

            document.close();
            return outputStream.toByteArray();
            
        } catch (Exception e) {
            log.error("Erreur lors de la génération du rapport PDF pour l'étudiant {}", studentId, e);
            throw new RuntimeException("Erreur lors de la génération du rapport PDF", e);
        }
    }

    /**
     * Génère un rapport PDF pour une classe
     */
    public byte[] generateClassReport(Long classId, String className, String schoolName) {
        try {
            ByteArrayOutputStream outputStream = new ByteArrayOutputStream();
            PdfWriter writer = new PdfWriter(outputStream);
            PdfDocument pdf = new PdfDocument(writer);
            Document document = new Document(pdf);

            // En-tête du rapport
            addClassHeader(document, className, schoolName);
            
            // Statistiques de la classe
            addClassStatistics(document, classId);
            
            // Performance par étudiant
            addStudentPerformance(document, classId);
            
            // Analyse comparative
            addComparativeAnalysis(document, classId);
            
            // Recommandations pédagogiques
            addPedagogicalRecommendations(document, classId);
            
            // Pied de page
            addFooter(document);

            document.close();
            return outputStream.toByteArray();
            
        } catch (Exception e) {
            log.error("Erreur lors de la génération du rapport PDF pour la classe {}", classId, e);
            throw new RuntimeException("Erreur lors de la génération du rapport PDF", e);
        }
    }

    private void addHeader(Document document, String studentName, String schoolName) {
        // Titre principal
        Paragraph title = new Paragraph("RAPPORT DE PERFORMANCE TARL")
                .setTextAlignment(TextAlignment.CENTER)
                .setFontSize(18)
                .setBold();
        document.add(title);
        
        document.add(new Paragraph("\n"));
        
        // Informations de l'étudiant
        Paragraph studentInfo = new Paragraph("Étudiant: " + studentName)
                .setFontSize(14)
                .setBold();
        document.add(studentInfo);
        
        Paragraph schoolInfo = new Paragraph("École: " + schoolName)
                .setFontSize(12);
        document.add(schoolInfo);
        
        Paragraph dateInfo = new Paragraph("Date du rapport: " + 
                LocalDateTime.now().format(DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm")))
                .setFontSize(12);
        document.add(dateInfo);
        
        document.add(new Paragraph("\n"));
    }

    private void addClassHeader(Document document, String className, String schoolName) {
        // Titre principal
        Paragraph title = new Paragraph("RAPPORT DE CLASSE TARL")
                .setTextAlignment(TextAlignment.CENTER)
                .setFontSize(18)
                .setBold();
        document.add(title);
        
        document.add(new Paragraph("\n"));
        
        // Informations de la classe
        Paragraph classInfo = new Paragraph("Classe: " + className)
                .setFontSize(14)
                .setBold();
        document.add(classInfo);
        
        Paragraph schoolInfo = new Paragraph("École: " + schoolName)
                .setFontSize(12);
        document.add(schoolInfo);
        
        Paragraph dateInfo = new Paragraph("Date du rapport: " + 
                LocalDateTime.now().format(DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm")))
                .setFontSize(12);
        document.add(dateInfo);
        
        document.add(new Paragraph("\n"));
    }

    private void addPerformanceSummary(Document document, List<StudentBilanDTO> bilans) {
        Paragraph sectionTitle = new Paragraph("RÉSUMÉ DES PERFORMANCES")
                .setFontSize(14)
                .setBold();
        document.add(sectionTitle);
        
        if (bilans.isEmpty()) {
            document.add(new Paragraph("Aucun test passé pour le moment."));
            return;
        }
        
        // Calculer les statistiques
        double totalScore = bilans.stream().mapToDouble(StudentBilanDTO::getScoreGlobal).sum();
        double averageScore = totalScore / bilans.size();
        int totalTests = bilans.size();
        
        // Tableau de résumé
        Table summaryTable = new Table(UnitValue.createPercentArray(2)).useAllAvailableWidth();
        
        summaryTable.addCell(new Cell().add(new Paragraph("Métrique")).setBold());
        summaryTable.addCell(new Cell().add(new Paragraph("Valeur")).setBold());
        
        summaryTable.addCell(new Cell().add(new Paragraph("Nombre de tests passés")));
        summaryTable.addCell(new Cell().add(new Paragraph(String.valueOf(totalTests))));
        
        summaryTable.addCell(new Cell().add(new Paragraph("Score moyen")));
        summaryTable.addCell(new Cell().add(new Paragraph(String.format("%.2f%%", averageScore))));
        
        summaryTable.addCell(new Cell().add(new Paragraph("Meilleur score")));
        summaryTable.addCell(new Cell().add(new Paragraph(String.format("%.2f%%", 
                bilans.stream().mapToDouble(StudentBilanDTO::getScoreGlobal).max().orElse(0)))));
        
        summaryTable.addCell(new Cell().add(new Paragraph("Score le plus bas")));
        summaryTable.addCell(new Cell().add(new Paragraph(String.format("%.2f%%", 
                bilans.stream().mapToDouble(StudentBilanDTO::getScoreGlobal).min().orElse(0)))));
        
        document.add(summaryTable);
        document.add(new Paragraph("\n"));
    }

    private void addTestDetails(Document document, List<StudentBilanDTO> bilans) {
        Paragraph sectionTitle = new Paragraph("DÉTAIL DES TESTS")
                .setFontSize(14)
                .setBold();
        document.add(sectionTitle);
        
        if (bilans.isEmpty()) {
            document.add(new Paragraph("Aucun test à afficher."));
            return;
        }
        
        // Tableau des tests
        Table testTable = new Table(UnitValue.createPercentArray(5)).useAllAvailableWidth();
        
        // En-têtes
        testTable.addCell(new Cell().add(new Paragraph("Matière")).setBold());
        testTable.addCell(new Cell().add(new Paragraph("Niveau")).setBold());
        testTable.addCell(new Cell().add(new Paragraph("Score")).setBold());
        testTable.addCell(new Cell().add(new Paragraph("Questions")).setBold());
        testTable.addCell(new Cell().add(new Paragraph("Date")).setBold());
        
        // Données
        for (StudentBilanDTO bilan : bilans) {
            testTable.addCell(new Cell().add(new Paragraph(bilan.getSubject())));
            testTable.addCell(new Cell().add(new Paragraph(bilan.getLevel())));
            testTable.addCell(new Cell().add(new Paragraph(String.format("%.2f%%", bilan.getScoreGlobal()))));
            testTable.addCell(new Cell().add(new Paragraph(String.valueOf(bilan.getTotalQuestions()))));
            testTable.addCell(new Cell().add(new Paragraph(bilan.getTestDate().toString())));
        }
        
        document.add(testTable);
        document.add(new Paragraph("\n"));
    }

    private void addErrorAnalysis(Document document, List<StudentBilanDTO> bilans) {
        Paragraph sectionTitle = new Paragraph("ANALYSE DES ERREURS")
                .setFontSize(14)
                .setBold();
        document.add(sectionTitle);
        
        if (bilans.isEmpty()) {
            document.add(new Paragraph("Aucune donnée d'erreur disponible."));
            return;
        }
        
        // Calculer les erreurs par objectif
        Map<String, Integer> errorByObjective = bilans.stream()
                .flatMap(bilan -> bilan.getErrorsByObjective().entrySet().stream())
                .collect(java.util.stream.Collectors.groupingBy(
                        Map.Entry::getKey,
                        java.util.stream.Collectors.summingInt(Map.Entry::getValue)
                ));
        
        if (errorByObjective.isEmpty()) {
            document.add(new Paragraph("Aucune erreur détectée."));
            return;
        }
        
        // Tableau des erreurs
        Table errorTable = new Table(UnitValue.createPercentArray(2)).useAllAvailableWidth();
        
        errorTable.addCell(new Cell().add(new Paragraph("Objectif")).setBold());
        errorTable.addCell(new Cell().add(new Paragraph("Nombre d'erreurs")).setBold());
        
        errorByObjective.entrySet().stream()
                .sorted(Map.Entry.<String, Integer>comparingByValue().reversed())
                .forEach(entry -> {
                    errorTable.addCell(new Cell().add(new Paragraph(entry.getKey())));
                    errorTable.addCell(new Cell().add(new Paragraph(String.valueOf(entry.getValue()))));
                });
        
        document.add(errorTable);
        document.add(new Paragraph("\n"));
    }

    private void addRecommendations(Document document, List<StudentBilanDTO> bilans) {
        Paragraph sectionTitle = new Paragraph("RECOMMANDATIONS")
                .setFontSize(14)
                .setBold();
        document.add(sectionTitle);
        
        // Recommandations basées sur les performances
        if (bilans.isEmpty()) {
            document.add(new Paragraph("• Commencer par passer des tests pour obtenir des recommandations personnalisées."));
        } else {
            double averageScore = bilans.stream().mapToDouble(StudentBilanDTO::getScoreGlobal).average().orElse(0);
            
            if (averageScore >= 80) {
                document.add(new Paragraph("• Excellente performance ! Continuez sur cette lancée."));
                document.add(new Paragraph("• Considérez des défis plus avancés."));
            } else if (averageScore >= 60) {
                document.add(new Paragraph("• Bonne performance avec de la marge d'amélioration."));
                document.add(new Paragraph("• Concentrez-vous sur les objectifs avec le plus d'erreurs."));
            } else {
                document.add(new Paragraph("• Performance à améliorer. Travaillez régulièrement."));
                document.add(new Paragraph("• Consultez les ressources pédagogiques disponibles."));
            }
            
            // Recommandations spécifiques par objectif
            Map<String, Integer> errorByObjective = bilans.stream()
                    .flatMap(bilan -> bilan.getErrorsByObjective().entrySet().stream())
                    .collect(java.util.stream.Collectors.groupingBy(
                            Map.Entry::getKey,
                            java.util.stream.Collectors.summingInt(Map.Entry::getValue)
                    ));
            
            if (!errorByObjective.isEmpty()) {
                document.add(new Paragraph("\nRecommandations spécifiques :"));
                errorByObjective.entrySet().stream()
                        .sorted(Map.Entry.<String, Integer>comparingByValue().reversed())
                        .limit(3)
                        .forEach(entry -> {
                            document.add(new Paragraph("• Travaillez davantage sur l'objectif : " + entry.getKey()));
                        });
            }
        }
        
        document.add(new Paragraph("\n"));
    }

    private void addClassStatistics(Document document, Long classId) {
        Paragraph sectionTitle = new Paragraph("STATISTIQUES DE LA CLASSE")
                .setFontSize(14)
                .setBold();
        document.add(sectionTitle);
        
        // TODO: Implémenter les statistiques de classe
        document.add(new Paragraph("Statistiques de classe en cours de développement..."));
        document.add(new Paragraph("\n"));
    }

    private void addStudentPerformance(Document document, Long classId) {
        Paragraph sectionTitle = new Paragraph("PERFORMANCE PAR ÉTUDIANT")
                .setFontSize(14)
                .setBold();
        document.add(sectionTitle);
        
        // TODO: Implémenter la performance par étudiant
        document.add(new Paragraph("Performance par étudiant en cours de développement..."));
        document.add(new Paragraph("\n"));
    }

    private void addComparativeAnalysis(Document document, Long classId) {
        Paragraph sectionTitle = new Paragraph("ANALYSE COMPARATIVE")
                .setFontSize(14)
                .setBold();
        document.add(sectionTitle);
        
        // TODO: Implémenter l'analyse comparative
        document.add(new Paragraph("Analyse comparative en cours de développement..."));
        document.add(new Paragraph("\n"));
    }

    private void addPedagogicalRecommendations(Document document, Long classId) {
        Paragraph sectionTitle = new Paragraph("RECOMMANDATIONS PÉDAGOGIQUES")
                .setFontSize(14)
                .setBold();
        document.add(sectionTitle);
        
        // TODO: Implémenter les recommandations pédagogiques
        document.add(new Paragraph("Recommandations pédagogiques en cours de développement..."));
        document.add(new Paragraph("\n"));
    }

    private void addFooter(Document document) {
        document.add(new Paragraph("\n"));
        Paragraph footer = new Paragraph("Rapport généré automatiquement par la Plateforme TARL")
                .setTextAlignment(TextAlignment.CENTER)
                .setFontSize(10)
                .setItalic();
        document.add(footer);
    }
}
