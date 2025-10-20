# 📄 API de Génération de Rapports PDF

## Vue d'ensemble

Ce document décrit les endpoints disponibles pour la génération et le téléchargement de rapports PDF dans la plateforme TARL.

---

## 🔗 Endpoints Disponibles

### 1. Health Check du Service PDF

**Endpoint:** `GET /api/reports/health`

**Description:** Vérifie la disponibilité du service de génération PDF.

**Réponse:**
```json
{
  "status": "OK",
  "service": "PDF Report Service",
  "message": "Service de génération PDF opérationnel",
  "timestamp": "2025-10-18T23:05:43.672001360"
}
```

**Exemple:**
```bash
curl http://localhost:8082/api/reports/health
```

---

### 2. Générer un Rapport Étudiant

**Endpoint:** `GET /api/reports/student/{studentId}/pdf`

**Description:** Génère un rapport PDF complet pour un étudiant spécifique.

**Paramètres:**
- `studentId` (path) : ID de l'étudiant (required)
- `studentName` (query) : Nom de l'étudiant (optional, default: "Étudiant")
- `schoolName` (query) : Nom de l'école (optional, default: "École Fakih Abdessalam Ezzahraoui")

**Réponse:** Fichier PDF (application/pdf)

**Headers de réponse:**
- `Content-Type: application/pdf`
- `Content-Disposition: attachment; filename=rapport_etudiant_{id}_{timestamp}.pdf`

**Exemple:**
```bash
curl -o rapport.pdf "http://localhost:8082/api/reports/student/916/pdf?studentName=هشام وقاس&schoolName=École Fakih Abdessalam Ezzahraoui"
```

**Contenu du rapport:**
- En-tête avec informations de l'étudiant
- Résumé des performances
  - Nombre de tests passés
  - Score moyen
  - Meilleur score
  - Score le plus bas
- Détail de tous les tests
  - Matière, niveau, score
  - Questions totales
  - Date du test
- Analyse des erreurs par objectif
- Recommandations personnalisées

---

### 3. Générer un Rapport de Classe

**Endpoint:** `GET /api/reports/class/{classId}/pdf`

**Description:** Génère un rapport PDF pour une classe entière.

**Paramètres:**
- `classId` (path) : ID de la classe (required)
- `className` (query) : Nom de la classe (optional, default: "Classe")
- `schoolName` (query) : Nom de l'école (optional, default: "École Fakih Abdessalam Ezzahraoui")

**Réponse:** Fichier PDF (application/pdf)

**Exemple:**
```bash
curl -o rapport_classe.pdf "http://localhost:8082/api/reports/class/1/pdf?className=CE6&schoolName=École Fakih Abdessalam Ezzahraoui"
```

**Contenu du rapport:**
- En-tête avec informations de la classe
- Statistiques de la classe
- Performance par étudiant
- Analyse comparative
- Recommandations pédagogiques

---

### 4. Générer un Rapport de Test

**Endpoint:** `GET /api/reports/test/{testId}/pdf`

**Description:** Génère un rapport PDF pour un test spécifique.

**Paramètres:**
- `testId` (path) : ID du test (required)
- `classId` (query) : ID de la classe (required)
- `testName` (query) : Nom du test (optional, default: "Test")
- `schoolName` (query) : Nom de l'école (optional, default: "École Fakih Abdessalam Ezzahraoui")

**Réponse:** Fichier PDF (application/pdf)

**Exemple:**
```bash
curl -o rapport_test.pdf "http://localhost:8082/api/reports/test/6/pdf?classId=1&testName=Test CE6 Mathématiques&schoolName=École Fakih Abdessalam Ezzahraoui"
```

---

### 5. Générer un Rapport de Bilan

**Endpoint:** `GET /api/reports/bilan/{sessionId}/pdf`

**Description:** Génère un rapport PDF pour une session de test spécifique.

**Paramètres:**
- `sessionId` (path) : ID de la session (required)
- `studentName` (query) : Nom de l'étudiant (optional, default: "Étudiant")
- `schoolName` (query) : Nom de l'école (optional, default: "École Fakih Abdessalam Ezzahraoui")

**Réponse:** Fichier PDF (application/pdf)

**Exemple:**
```bash
curl -o rapport_bilan.pdf "http://localhost:8082/api/reports/bilan/123/pdf?studentName=هشام وقاس"
```

---

## 🔧 Utilisation depuis le Frontend

### Service JavaScript

Un service dédié `pdfReportService` est disponible dans le frontend :

```javascript
import pdfReportService from '../services/pdfReportService';

// Télécharger un rapport étudiant
await pdfReportService.downloadStudentReport(
  studentId, 
  'Nom Prénom', 
  'École XYZ'
);

// Télécharger un rapport de classe
await pdfReportService.downloadClassReport(
  classId, 
  'CE6', 
  'École XYZ'
);

// Télécharger un rapport de test
await pdfReportService.downloadTestReport(
  testId, 
  classId, 
  'Test Mathématiques', 
  'École XYZ'
);

// Vérifier la disponibilité du service
const isAvailable = await pdfReportService.checkServiceHealth();
```

### Intégration dans StudentHomePage

Le bouton de téléchargement PDF est disponible dans le dashboard de l'étudiant :

```jsx
<button onClick={async () => {
  await pdfReportService.downloadStudentReport(
    studentId, 
    studentName, 
    'École Fakih Abdessalam Ezzahraoui'
  );
}}>
  Télécharger le rapport PDF
</button>
```

---

## 📊 Format du Rapport PDF

### Structure

1. **En-tête**
   - Titre "RAPPORT DE PERFORMANCE TARL"
   - Nom de l'étudiant/classe
   - Nom de l'école
   - Date de génération

2. **Résumé des Performances**
   - Tableau avec métriques clés
   - Nombre de tests passés
   - Scores (moyen, meilleur, plus bas)

3. **Détail des Tests**
   - Tableau listant tous les tests
   - Matière, niveau, score, questions, date

4. **Analyse des Erreurs**
   - Tableau des erreurs par objectif
   - Tri par nombre d'erreurs décroissant

5. **Recommandations**
   - Recommandations générales basées sur les performances
   - Recommandations spécifiques par objectif
   - Top 3 des objectifs à travailler

6. **Pied de page**
   - "Rapport généré automatiquement par la Plateforme TARL"

---

## 🚀 Déploiement

### Dépendances Maven

```xml
<!-- PDF Generation Dependencies -->
<dependency>
    <groupId>com.itextpdf</groupId>
    <artifactId>itext7-core</artifactId>
    <version>7.2.5</version>
    <type>pom</type>
</dependency>
<dependency>
    <groupId>com.itextpdf</groupId>
    <artifactId>html2pdf</artifactId>
    <version>4.0.5</version>
</dependency>
<!-- Plus d'autres dépendances iText -->
```

### Rebuild du Service

```bash
# Rebuild de l'image Docker
docker-compose build assessment-service

# Redémarrer le service
docker-compose up -d assessment-service
```

---

## 🔍 Debugging

### Vérifier le service

```bash
# Health check
curl http://localhost:8082/api/reports/health

# Logs du service
docker logs tarl_assessment_service --tail 50

# Vérifier si le contrôleur est mappé
docker logs tarl_assessment_service | grep -i "pdf\|report"
```

### Erreurs Courantes

1. **404 Not Found**
   - Le service n'a pas été rebuild avec les nouvelles classes
   - Solution: `docker-compose build assessment-service`

2. **500 Internal Server Error**
   - Problème avec la génération du PDF
   - Vérifier les logs pour plus de détails

3. **CORS Error**
   - Le frontend ne peut pas accéder au service
   - Vérifier l'annotation `@CrossOrigin` sur le contrôleur

---

## 📝 Notes Importantes

- Les rapports sont générés dynamiquement à chaque requête
- Aucune sauvegarde des PDFs n'est effectuée côté serveur
- Le téléchargement se fait directement dans le navigateur
- Support de l'encodage UTF-8 pour les caractères arabes et français
- Les données sont récupérées en temps réel depuis la table `test_results`

---

## 🎯 Prochaines Améliorations

- [ ] Ajout de graphiques dans les PDFs
- [ ] Support de templates personnalisables
- [ ] Export en différents formats (CSV, Excel)
- [ ] Planification d'envoi automatique par email
- [ ] Intégration d'un système de cache pour les rapports
- [ ] Génération asynchrone pour les gros rapports

---

## 📞 Support

Pour toute question ou problème, consultez la documentation principale ou contactez l'équipe de développement.

**Service:** Assessment Service  
**Port:** 8082  
**Base Path:** `/api/reports`  
**Version:** 1.0.0

