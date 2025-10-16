# GUIDE D'INTÉGRATION - TEST DE POSITIONNEMENT CE6 MATHÉMATIQUES
**Créé par : Salima Bougar**  
**Date : 8 octobre 2025**

---

## 📋 RÉSUMÉ DU TEST

### Caractéristiques principales
- **20 questions** réparties en 3 parties
- **Durée totale** : 45 minutes
- **Barème** : 33 points ramenés à 20
- **4 niveaux TARL** : Débutant (0-5), Intermédiaire (6-10), Avancé (11-15), Excellent (16-20)
- **6 axes de compétences** : Numération, Calculs, Mesures, Géométrie, Données, Problèmes

---

## 🎯 STRUCTURE DU TEST

### Partie A : Calculs et Numération (20 min)
- **9 questions** (Q1 à Q9)
- **11 points maximum**
- Couvre : numération, calculs de base, fractions

### Partie B : Mesures, Géométrie et Données (15 min)
- **7 questions** (Q10 à Q16)
- **11 points maximum**
- Couvre : conversions, périmètres, figures, tableaux, moyennes

### Partie C : Problèmes de Raisonnement (10 min)
- **4 questions** (Q17 à Q20)
- **11 points maximum**
- Couvre : problèmes contextualisés, proportionnalité, multi-étapes

---

## 💻 INTÉGRATION DANS LA PLATEFORME TARL

### Option 1 : Intégration Native (React + PostgreSQL)

#### Étape 1 : Créer la table dans PostgreSQL
```sql
CREATE TABLE placement_tests (
    id SERIAL PRIMARY KEY,
    test_id VARCHAR(50) UNIQUE NOT NULL,
    titre VARCHAR(200) NOT NULL,
    niveau VARCHAR(10) NOT NULL,
    discipline VARCHAR(50) NOT NULL,
    duree_minutes INTEGER NOT NULL,
    bareme_total INTEGER NOT NULL,
    json_data JSONB NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE placement_test_responses (
    id SERIAL PRIMARY KEY,
    test_id VARCHAR(50) NOT NULL,
    student_id INTEGER REFERENCES users(id),
    question_id VARCHAR(10) NOT NULL,
    reponse_donnee VARCHAR(200),
    est_correcte BOOLEAN,
    points_obtenus DECIMAL(4,2),
    temps_reponse_secondes INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (test_id) REFERENCES placement_tests(test_id)
);

CREATE TABLE placement_test_results (
    id SERIAL PRIMARY KEY,
    test_id VARCHAR(50) NOT NULL,
    student_id INTEGER REFERENCES users(id),
    score_brut DECIMAL(5,2),
    score_sur_20 DECIMAL(4,2),
    niveau_tarl VARCHAR(20),
    duree_totale_minutes INTEGER,
    scores_par_axe JSONB,
    points_forts JSONB,
    points_ameliorer JSONB,
    recommandations TEXT,
    completed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(test_id, student_id)
);
```

#### Étape 2 : Créer le service backend (Spring Boot)

**Fichier : `PlacementTestService.java`**
```java
@Service
public class PlacementTestService {
    
    @Autowired
    private PlacementTestRepository testRepository;
    
    @Autowired
    private PlacementTestResponseRepository responseRepository;
    
    @Autowired
    private PlacementTestResultRepository resultRepository;
    
    // Charger le test depuis le JSON
    public PlacementTest loadTest(String testId) {
        return testRepository.findByTestId(testId)
            .orElseThrow(() -> new ResourceNotFoundException("Test not found"));
    }
    
    // Enregistrer une réponse
    public void saveResponse(PlacementTestResponse response) {
        // Vérifier si la réponse est correcte
        Question question = getQuestionById(response.getQuestionId());
        boolean isCorrect = checkAnswer(response.getReponseDonnee(), question);
        response.setEstCorrecte(isCorrect);
        response.setPointsObtenus(isCorrect ? question.getPoints() : 0);
        
        responseRepository.save(response);
    }
    
    // Calculer le résultat final
    public PlacementTestResult calculateResult(String testId, Integer studentId) {
        List<PlacementTestResponse> responses = 
            responseRepository.findByTestIdAndStudentId(testId, studentId);
        
        double scoreBrut = responses.stream()
            .mapToDouble(PlacementTestResponse::getPointsObtenus)
            .sum();
        
        double scoreSur20 = (scoreBrut / 33.0) * 20.0;
        String niveauTarl = determineNiveauTarl(scoreSur20);
        
        Map<String, Double> scoresParAxe = calculateScoresByAxe(responses);
        
        PlacementTestResult result = new PlacementTestResult();
        result.setTestId(testId);
        result.setStudentId(studentId);
        result.setScoreBrut(scoreBrut);
        result.setScoreSur20(scoreSur20);
        result.setNiveauTarl(niveauTarl);
        result.setScoresParAxe(scoresParAxe);
        
        return resultRepository.save(result);
    }
    
    private String determineNiveauTarl(double score) {
        if (score <= 5) return "Débutant";
        if (score <= 10) return "Intermédiaire";
        if (score <= 15) return "Avancé";
        return "Excellent";
    }
}
```

#### Étape 3 : Créer le controller REST

**Fichier : `PlacementTestController.java`**
```java
@RestController
@RequestMapping("/api/placement-tests")
public class PlacementTestController {
    
    @Autowired
    private PlacementTestService testService;
    
    @GetMapping("/{testId}")
    public ResponseEntity<PlacementTest> getTest(@PathVariable String testId) {
        return ResponseEntity.ok(testService.loadTest(testId));
    }
    
    @PostMapping("/responses")
    public ResponseEntity<Void> saveResponse(@RequestBody PlacementTestResponse response) {
        testService.saveResponse(response);
        return ResponseEntity.ok().build();
    }
    
    @PostMapping("/{testId}/students/{studentId}/complete")
    public ResponseEntity<PlacementTestResult> completeTest(
            @PathVariable String testId,
            @PathVariable Integer studentId) {
        PlacementTestResult result = testService.calculateResult(testId, studentId);
        return ResponseEntity.ok(result);
    }
    
    @GetMapping("/{testId}/students/{studentId}/results")
    public ResponseEntity<PlacementTestResult> getResults(
            @PathVariable String testId,
            @PathVariable Integer studentId) {
        return ResponseEntity.ok(testService.getResult(testId, studentId));
    }
}
```

#### Étape 4 : Créer le composant React

**Fichier : `PlacementTest.jsx`**
```jsx
import React, { useState, useEffect } from 'react';
import axios from 'axios';

const PlacementTest = ({ studentId }) => {
    const [testData, setTestData] = useState(null);
    const [currentQuestion, setCurrentQuestion] = useState(0);
    const [responses, setResponses] = useState({});
    const [startTime, setStartTime] = useState(Date.now());
    const [currentPart, setCurrentPart] = useState('partie_a');
    
    useEffect(() => {
        // Charger le test
        axios.get('/api/placement-tests/TARL_CE6_MATH_PLACEMENT_2025')
            .then(res => setTestData(res.data))
            .catch(err => console.error(err));
    }, []);
    
    const handleAnswerChange = (questionId, answer) => {
        setResponses({
            ...responses,
            [questionId]: answer
        });
    };
    
    const saveResponse = async (questionId, answer) => {
        const timeSpent = Math.floor((Date.now() - startTime) / 1000);
        
        await axios.post('/api/placement-tests/responses', {
            testId: 'TARL_CE6_MATH_PLACEMENT_2025',
            studentId: studentId,
            questionId: questionId,
            reponseDonnee: answer,
            tempsReponseSecondes: timeSpent
        });
    };
    
    const handleNextQuestion = () => {
        const currentQ = getCurrentQuestion();
        saveResponse(currentQ.id, responses[currentQ.id]);
        setCurrentQuestion(currentQuestion + 1);
        setStartTime(Date.now());
    };
    
    const handleSubmitTest = async () => {
        // Sauvegarder la dernière réponse
        const currentQ = getCurrentQuestion();
        await saveResponse(currentQ.id, responses[currentQ.id]);
        
        // Calculer le résultat
        const result = await axios.post(
            `/api/placement-tests/TARL_CE6_MATH_PLACEMENT_2025/students/${studentId}/complete`
        );
        
        // Rediriger vers la page de résultats
        window.location.href = `/results/${result.data.id}`;
    };
    
    const getCurrentQuestion = () => {
        if (!testData) return null;
        
        const allQuestions = [
            ...testData.partie_a.questions,
            ...testData.partie_b.questions,
            ...testData.partie_c.questions
        ];
        
        return allQuestions[currentQuestion];
    };
    
    const question = getCurrentQuestion();
    
    if (!testData || !question) {
        return <div className="loading">Chargement du test...</div>;
    }
    
    return (
        <div className="placement-test-container">
            <div className="test-header">
                <h1>{testData.metadata.titre}</h1>
                <div className="progress-bar">
                    Question {currentQuestion + 1} / 20
                </div>
            </div>
            
            <div className="question-card">
                <h2>Question {currentQuestion + 1}</h2>
                <p className="question-text">{question.enonce}</p>
                <p className="question-text-ar">{question.enonce_ar}</p>
                
                {question.choix ? (
                    <div className="choices">
                        {question.choix.map((choice, idx) => (
                            <button
                                key={idx}
                                className={responses[question.id] === choice ? 'selected' : ''}
                                onClick={() => handleAnswerChange(question.id, choice)}
                            >
                                {choice}
                            </button>
                        ))}
                    </div>
                ) : (
                    <input
                        type="text"
                        value={responses[question.id] || ''}
                        onChange={(e) => handleAnswerChange(question.id, e.target.value)}
                        placeholder="Écris ta réponse ici..."
                        className="answer-input"
                    />
                )}
                
                {question.aide && (
                    <div className="hint">
                        💡 Aide : {question.aide}
                    </div>
                )}
            </div>
            
            <div className="test-footer">
                {currentQuestion < 19 ? (
                    <button onClick={handleNextQuestion} className="btn-primary">
                        Question suivante →
                    </button>
                ) : (
                    <button onClick={handleSubmitTest} className="btn-success">
                        Terminer le test ✓
                    </button>
                )}
            </div>
        </div>
    );
};

export default PlacementTest;
```

---

## 📊 AFFICHAGE DES RÉSULTATS

### Composant React pour les résultats

**Fichier : `PlacementTestResults.jsx`**
```jsx
import React, { useState, useEffect } from 'react';
import axios from 'axios';
import { Chart as ChartJS, ArcElement, Tooltip, Legend } from 'chart.js';
import { Doughnut } from 'react-chartjs-2';

ChartJS.register(ArcElement, Tooltip, Legend);

const PlacementTestResults = ({ studentId }) => {
    const [results, setResults] = useState(null);
    
    useEffect(() => {
        axios.get(`/api/placement-tests/TARL_CE6_MATH_PLACEMENT_2025/students/${studentId}/results`)
            .then(res => setResults(res.data))
            .catch(err => console.error(err));
    }, [studentId]);
    
    if (!results) {
        return <div>Chargement des résultats...</div>;
    }
    
    const chartData = {
        labels: ['Numération', 'Calculs', 'Mesures', 'Géométrie', 'Données', 'Problèmes'],
        datasets: [{
            data: Object.values(results.scoresParAxe),
            backgroundColor: [
                '#FF6384',
                '#36A2EB',
                '#FFCE56',
                '#4BC0C0',
                '#9966FF',
                '#FF9F40'
            ]
        }]
    };
    
    const getNiveauColor = (niveau) => {
        switch(niveau) {
            case 'Débutant': return '#e74c3c';
            case 'Intermédiaire': return '#f39c12';
            case 'Avancé': return '#3498db';
            case 'Excellent': return '#2ecc71';
            default: return '#95a5a6';
        }
    };
    
    return (
        <div className="results-container">
            <h1>🎉 Résultats du Test de Positionnement</h1>
            
            <div className="score-card" style={{ backgroundColor: getNiveauColor(results.niveauTarl) }}>
                <h2>Ton niveau TARL</h2>
                <div className="score-display">
                    {results.scoreSur20.toFixed(1)} / 20
                </div>
                <div className="niveau-badge">
                    {results.niveauTarl}
                </div>
            </div>
            
            <div className="chart-section">
                <h3>Tes résultats par axe de compétence</h3>
                <Doughnut data={chartData} />
            </div>
            
            <div className="strengths-section">
                <h3>✅ Tes points forts</h3>
                <ul>
                    {results.pointsForts.map((point, idx) => (
                        <li key={idx}>{point}</li>
                    ))}
                </ul>
            </div>
            
            <div className="improvements-section">
                <h3>📈 À améliorer</h3>
                <ul>
                    {results.pointsAmeliorer.map((point, idx) => (
                        <li key={idx}>{point}</li>
                    ))}
                </ul>
            </div>
            
            <div className="recommendations-section">
                <h3>💡 Recommandations</h3>
                <p>{results.recommandations}</p>
            </div>
        </div>
    );
};

export default PlacementTestResults;
```

---

## 🎨 STYLES CSS

**Fichier : `PlacementTest.css`**
```css
.placement-test-container {
    max-width: 800px;
    margin: 0 auto;
    padding: 20px;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    min-height: 100vh;
}

.test-header {
    background: white;
    padding: 20px;
    border-radius: 15px;
    margin-bottom: 20px;
    box-shadow: 0 4px 6px rgba(0,0,0,0.1);
}

.test-header h1 {
    margin: 0 0 15px 0;
    color: #2c3e50;
    font-size: 24px;
}

.progress-bar {
    height: 30px;
    background: #ecf0f1;
    border-radius: 15px;
    padding: 5px 15px;
    text-align: center;
    font-weight: bold;
    color: #34495e;
}

.question-card {
    background: white;
    padding: 30px;
    border-radius: 15px;
    margin-bottom: 20px;
    box-shadow: 0 4px 6px rgba(0,0,0,0.1);
}

.question-card h2 {
    color: #667eea;
    margin-bottom: 15px;
}

.question-text {
    font-size: 18px;
    color: #2c3e50;
    margin-bottom: 10px;
    line-height: 1.6;
}

.question-text-ar {
    font-size: 16px;
    color: #7f8c8d;
    direction: rtl;
    margin-bottom: 20px;
}

.choices {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 15px;
    margin: 20px 0;
}

.choices button {
    padding: 15px;
    font-size: 16px;
    border: 2px solid #ecf0f1;
    background: white;
    border-radius: 10px;
    cursor: pointer;
    transition: all 0.3s ease;
}

.choices button:hover {
    border-color: #667eea;
    transform: translateY(-2px);
}

.choices button.selected {
    background: #667eea;
    color: white;
    border-color: #667eea;
}

.answer-input {
    width: 100%;
    padding: 15px;
    font-size: 16px;
    border: 2px solid #ecf0f1;
    border-radius: 10px;
    margin: 20px 0;
}

.hint {
    background: #fff3cd;
    padding: 15px;
    border-radius: 10px;
    border-left: 4px solid #ffc107;
    margin-top: 20px;
}

.test-footer {
    text-align: center;
}

.btn-primary, .btn-success {
    padding: 15px 40px;
    font-size: 18px;
    border: none;
    border-radius: 10px;
    cursor: pointer;
    transition: all 0.3s ease;
}

.btn-primary {
    background: #667eea;
    color: white;
}

.btn-success {
    background: #2ecc71;
    color: white;
}

.btn-primary:hover, .btn-success:hover {
    transform: translateY(-2px);
    box-shadow: 0 6px 12px rgba(0,0,0,0.2);
}

/* Résultats */
.results-container {
    max-width: 900px;
    margin: 0 auto;
    padding: 20px;
}

.score-card {
    text-align: center;
    padding: 40px;
    border-radius: 15px;
    color: white;
    margin-bottom: 30px;
}

.score-display {
    font-size: 64px;
    font-weight: bold;
    margin: 20px 0;
}

.niveau-badge {
    font-size: 32px;
    font-weight: bold;
    text-transform: uppercase;
}

.chart-section {
    background: white;
    padding: 30px;
    border-radius: 15px;
    margin-bottom: 20px;
}

.strengths-section, .improvements-section, .recommendations-section {
    background: white;
    padding: 25px;
    border-radius: 15px;
    margin-bottom: 20px;
}
```

---

## 📝 SCRIPT D'IMPORTATION DU TEST

**Fichier : `import-placement-test.ps1`**
```powershell
# Script PowerShell pour importer le test dans PostgreSQL

$testJson = Get-Content "test_positionnement_ce6_maths.json" -Raw

# Connexion à la base de données
$env:PGPASSWORD = "tarl2024"

$query = @"
INSERT INTO placement_tests (test_id, titre, niveau, discipline, duree_minutes, bareme_total, json_data)
VALUES (
    'TARL_CE6_MATH_PLACEMENT_2025',
    'Test de Positionnement en Mathématiques - CE6',
    'CE6',
    'Mathématiques',
    45,
    20,
    '$testJson'::jsonb
)
ON CONFLICT (test_id) DO UPDATE
SET json_data = EXCLUDED.json_data;
"@

psql -h localhost -U tarl_user -d tarl_assessments -c $query

Write-Host "✅ Test importé avec succès!" -ForegroundColor Green
```

---

## 🚀 DÉMARRAGE RAPIDE

### 1. Importer le test
```powershell
.\import-placement-test.ps1
```

### 2. Démarrer le backend
```powershell
cd backend
.\mvnw spring-boot:run
```

### 3. Démarrer le frontend
```powershell
cd frontend
npm install
npm start
```

### 4. Accéder au test
```
http://localhost:3000/placement-test/ce6/math
```

---

## 📊 RAPPORT ENSEIGNANT

Le système génère automatiquement :
- **Rapport individuel** : Score, niveau TARL, points forts/faibles
- **Rapport classe** : Moyenne, répartition par niveau, taux de réussite par axe
- **Groupes de niveau** : Liste des élèves par niveau TARL
- **Recommandations** : Activités de remédiation personnalisées

---

## ✅ CHECKLIST D'INTÉGRATION

- [ ] Créer les tables PostgreSQL
- [ ] Importer le JSON du test
- [ ] Créer les entités JPA
- [ ] Implémenter le service backend
- [ ] Créer les endpoints REST
- [ ] Développer le composant React
- [ ] Ajouter les styles CSS
- [ ] Tester le passage du test
- [ ] Vérifier le calcul des scores
- [ ] Tester l'affichage des résultats
- [ ] Créer le rapport enseignant

---

**Créé avec ❤️ par Salima Bougar pour la plateforme TARL**

