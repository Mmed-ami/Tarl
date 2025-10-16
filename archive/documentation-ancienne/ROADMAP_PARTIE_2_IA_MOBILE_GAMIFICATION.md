# 🚀 Roadmap Plateforme TARL Ultra-Moderne - PARTIE 2

**Suite de : ROADMAP_PLATEFORME_ULTRA_MODERNE.md**

---

# PHASE 4 : Intelligence Artificielle Avancée

**Durée :** 8-12 semaines  
**Priorité :** 🟠 HAUTE  
**Impact :** ⭐⭐⭐⭐⭐

## 4.1 Recommandations Personnalisées

### Objectif
Utiliser le machine learning pour recommander le contenu optimal à chaque élève

### Actions

#### 4.1.1 Modèle de Recommandation avec Python

```python
# backend/ai-service/ml/recommendation_engine.py

import numpy as np
import pandas as pd
from sklearn.ensemble import RandomForestClassifier
from sklearn.preprocessing import StandardScaler
import joblib

class TARLRecommendationEngine:
    def __init__(self):
        self.model = None
        self.scaler = StandardScaler()
        
    def train(self, student_data, performance_data):
        """
        Entraîner le modèle sur les données historiques
        """
        # Features: niveau actuel, scores précédents, temps passé, etc.
        features = self._extract_features(student_data, performance_data)
        
        # Labels: niveau recommandé suivant
        labels = self._extract_labels(performance_data)
        
        # Normalisation
        features_scaled = self.scaler.fit_transform(features)
        
        # Entraînement Random Forest
        self.model = RandomForestClassifier(
            n_estimators=100,
            max_depth=10,
            random_state=42
        )
        self.model.fit(features_scaled, labels)
        
        # Sauvegarder le modèle
        joblib.dump(self.model, 'models/recommendation_model.pkl')
        joblib.dump(self.scaler, 'models/scaler.pkl')
        
    def recommend_next_content(self, student_id, subject):
        """
        Recommander le prochain contenu pour un élève
        """
        # Charger les données de l'élève
        student_features = self._get_student_features(student_id, subject)
        
        # Prédire
        features_scaled = self.scaler.transform([student_features])
        recommended_level = self.model.predict(features_scaled)[0]
        confidence = self.model.predict_proba(features_scaled).max()
        
        # Récupérer le contenu recommandé
        content = self._get_content_for_level(subject, recommended_level)
        
        return {
            'student_id': student_id,
            'subject': subject,
            'recommended_level': recommended_level,
            'confidence': float(confidence),
            'content': content,
            'reasons': self._explain_recommendation(student_features)
        }
    
    def _extract_features(self, student_data, performance_data):
        """
        Extraire les features pour le ML
        """
        features = []
        for _, row in performance_data.iterrows():
            feature_vector = [
                row['current_level'],
                row['avg_score_last_5'],
                row['time_spent_minutes'],
                row['tests_completed'],
                row['days_since_last_test'],
                row['consistency_score'],
                row['difficulty_preference']
            ]
            features.append(feature_vector)
        return np.array(features)
    
    def _explain_recommendation(self, features):
        """
        Expliquer pourquoi cette recommandation
        """
        reasons = []
        
        if features[1] > 0.7:  # avg_score_last_5
            reasons.append("Performance élevée récente")
        elif features[1] < 0.5:
            reasons.append("Besoin de renforcement")
            
        if features[4] < 3:  # days_since_last_test
            reasons.append("Élève régulier et engagé")
            
        if features[5] > 0.8:  # consistency_score
            reasons.append("Progression constante")
            
        return reasons
```

#### 4.1.2 API Endpoint pour Recommandations

```java
// backend/ai-service/src/main/java/com/tarl/aiservice/controller/RecommendationController.java

@RestController
@RequestMapping("/api/ai/recommendations")
public class RecommendationController {
    
    @Autowired
    private PythonMLService pythonMLService;
    
    @GetMapping("/student/{studentId}/next-content")
    public ResponseEntity<RecommendationResponse> getRecommendations(
        @PathVariable Long studentId,
        @RequestParam String subject
    ) {
        // Appeler le service Python ML
        RecommendationResponse recommendations = pythonMLService.getRecommendations(studentId, subject);
        return ResponseEntity.ok(recommendations);
    }
    
    @PostMapping("/student/{studentId}/feedback")
    public ResponseEntity<Void> submitFeedback(
        @PathVariable Long studentId,
        @RequestBody RecommendationFeedback feedback
    ) {
        // Utiliser le feedback pour améliorer le modèle
        pythonMLService.submitFeedback(studentId, feedback);
        return ResponseEntity.ok().build();
    }
}

// Service pour interfacer avec Python
@Service
public class PythonMLService {
    
    public RecommendationResponse getRecommendations(Long studentId, String subject) {
        // Appel HTTP au service Python ML
        RestTemplate restTemplate = new RestTemplate();
        String url = "http://ai-service-python:5000/recommend";
        
        Map<String, Object> request = new HashMap<>();
        request.put("student_id", studentId);
        request.put("subject", subject);
        
        return restTemplate.postForObject(url, request, RecommendationResponse.class);
    }
}
```

#### 4.1.3 UI de Recommandations

```jsx
// frontend/src/components/ai/RecommendationsPanel.jsx

import { motion } from 'framer-motion';
import { useEffect, useState } from 'react';
import { AIService } from '../../services/aiService';

export const RecommendationsPanel = ({ studentId, subject }) => {
  const [recommendations, setRecommendations] = useState(null);
  const [isLoading, setIsLoading] = useState(true);

  useEffect(() => {
    loadRecommendations();
  }, [studentId, subject]);

  const loadRecommendations = async () => {
    setIsLoading(true);
    try {
      const data = await AIService.getRecommendations(studentId, subject);
      setRecommendations(data);
    } catch (error) {
      console.error('Error loading recommendations:', error);
    } finally {
      setIsLoading(false);
    }
  };

  if (isLoading) {
    return <RecommendationsSkeleton />;
  }

  return (
    <motion.div
      initial={{ opacity: 0, y: 20 }}
      animate={{ opacity: 1, y: 0 }}
      className="glass-card p-6"
    >
      {/* Header */}
      <div className="flex items-center gap-3 mb-6">
        <div className="w-12 h-12 bg-gradient-to-br from-purple-500 to-pink-500 rounded-2xl flex items-center justify-center text-2xl">
          🤖
        </div>
        <div>
          <h3 className="font-bold text-lg">Recommandations IA</h3>
          <p className="text-sm text-gray-500">
            Basées sur vos performances
          </p>
        </div>
        <div className="ml-auto">
          <span className="px-3 py-1 bg-purple-100 dark:bg-purple-900/30 text-purple-600 dark:text-purple-400 text-xs font-medium rounded-full">
            {Math.round(recommendations.confidence * 100)}% de confiance
          </span>
        </div>
      </div>

      {/* Contenu recommandé */}
      <div className="space-y-4">
        <div className="bg-gradient-to-br from-blue-50 to-purple-50 dark:from-blue-900/20 dark:to-purple-900/20 rounded-2xl p-4 border-2 border-blue-200 dark:border-blue-700">
          <div className="flex items-start gap-3">
            <div className="text-3xl">📚</div>
            <div className="flex-1">
              <h4 className="font-semibold text-lg mb-1">
                {recommendations.content.title}
              </h4>
              <p className="text-sm text-gray-600 dark:text-gray-400 mb-2">
                {recommendations.content.description}
              </p>
              <div className="flex items-center gap-2">
                <span className="px-2 py-1 bg-blue-100 dark:bg-blue-900/50 text-blue-700 dark:text-blue-300 text-xs rounded-lg">
                  Niveau {recommendations.recommended_level}
                </span>
                <span className="px-2 py-1 bg-purple-100 dark:bg-purple-900/50 text-purple-700 dark:text-purple-300 text-xs rounded-lg">
                  ~{recommendations.content.estimated_time} min
                </span>
              </div>
            </div>
          </div>
        </div>

        {/* Raisons de la recommandation */}
        <div className="space-y-2">
          <p className="text-sm font-medium text-gray-700 dark:text-gray-300">
            Pourquoi cette recommandation ?
          </p>
          {recommendations.reasons.map((reason, index) => (
            <motion.div
              key={index}
              initial={{ opacity: 0, x: -10 }}
              animate={{ opacity: 1, x: 0 }}
              transition={{ delay: index * 0.1 }}
              className="flex items-center gap-2 text-sm text-gray-600 dark:text-gray-400"
            >
              <span className="text-green-500">✓</span>
              <span>{reason}</span>
            </motion.div>
          ))}
        </div>

        {/* Actions */}
        <div className="flex gap-3 pt-4">
          <motion.button
            whileHover={{ scale: 1.02 }}
            whileTap={{ scale: 0.98 }}
            className="flex-1 bg-gradient-to-r from-blue-500 to-purple-500 text-white font-semibold py-3 rounded-xl shadow-lg hover:shadow-xl transition-shadow"
          >
            Commencer maintenant
          </motion.button>
          <motion.button
            whileHover={{ scale: 1.02 }}
            whileTap={{ scale: 0.98 }}
            className="px-6 py-3 bg-gray-100 dark:bg-gray-800 text-gray-700 dark:text-gray-300 font-medium rounded-xl hover:bg-gray-200 dark:hover:bg-gray-700 transition-colors"
          >
            Autres options
          </motion.button>
        </div>
      </div>
    </motion.div>
  );
};
```

## 4.2 Prédiction de Performance

### Actions

#### 4.2.1 Modèle Prédictif

```python
# backend/ai-service/ml/performance_predictor.py

from sklearn.neural_network import MLPRegressor
import numpy as np

class PerformancePredictor:
    def __init__(self):
        self.model = MLPRegressor(
            hidden_layer_sizes=(128, 64, 32),
            activation='relu',
            solver='adam',
            max_iter=1000,
            random_state=42
        )
    
    def predict_next_test_score(self, student_id, subject):
        """
        Prédire le score du prochain test
        """
        # Récupérer l'historique
        history = self._get_student_history(student_id, subject)
        
        # Extraire features temporelles
        features = self._extract_temporal_features(history)
        
        # Prédiction
        predicted_score = self.model.predict([features])[0]
        
        # Intervalle de confiance
        confidence_interval = self._calculate_confidence_interval(predicted_score, features)
        
        return {
            'predicted_score': float(predicted_score),
            'confidence_interval': confidence_interval,
            'trend': 'improving' if self._is_improving(history) else 'declining',
            'risk_level': self._assess_risk(predicted_score)
        }
    
    def identify_at_risk_students(self, class_id):
        """
        Identifier les élèves à risque dans une classe
        """
        students = self._get_class_students(class_id)
        at_risk = []
        
        for student in students:
            for subject in ['maths', 'francais', 'arabe']:
                prediction = self.predict_next_test_score(student.id, subject)
                
                if prediction['risk_level'] == 'high':
                    at_risk.append({
                        'student': student,
                        'subject': subject,
                        'predicted_score': prediction['predicted_score'],
                        'recommendations': self._generate_intervention_plan(student, subject)
                    })
        
        return at_risk
    
    def _assess_risk(self, predicted_score):
        """
        Évaluer le niveau de risque
        """
        if predicted_score < 50:
            return 'high'
        elif predicted_score < 65:
            return 'medium'
        else:
            return 'low'
```

#### 4.2.2 Dashboard Prédictif pour Enseignants

```jsx
// frontend/src/pages/teacher/PredictiveAnalytics.jsx

export const PredictiveAnalytics = ({ classId }) => {
  const [atRiskStudents, setAtRiskStudents] = useState([]);
  const [predictions, setPredictions] = useState({});

  useEffect(() => {
    loadPredictiveData();
  }, [classId]);

  const loadPredictiveData = async () => {
    const data = await AIService.getAtRiskStudents(classId);
    setAtRiskStudents(data);
  };

  return (
    <div className="space-y-6">
      {/* Header */}
      <div className="glass-card p-6">
        <div className="flex items-center gap-3">
          <div className="w-16 h-16 bg-gradient-to-br from-red-500 to-orange-500 rounded-2xl flex items-center justify-center text-3xl">
            ⚠️
          </div>
          <div>
            <h2 className="text-2xl font-bold">Analytics Prédictifs</h2>
            <p className="text-gray-600 dark:text-gray-400">
              {atRiskStudents.length} élèves nécessitent une attention particulière
            </p>
          </div>
        </div>
      </div>

      {/* Liste des élèves à risque */}
      <div className="space-y-4">
        {atRiskStudents.map((item, index) => (
          <motion.div
            key={index}
            initial={{ opacity: 0, x: -20 }}
            animate={{ opacity: 1, x: 0 }}
            transition={{ delay: index * 0.1 }}
            className="glass-card p-6"
          >
            <div className="flex items-start gap-4">
              {/* Avatar & Info */}
              <div className="w-12 h-12 bg-gradient-to-br from-blue-400 to-blue-600 rounded-full flex items-center justify-center text-white font-bold text-lg">
                {item.student.firstName[0]}{item.student.lastName[0]}
              </div>
              
              <div className="flex-1">
                <h3 className="font-semibold text-lg">
                  {item.student.firstName} {item.student.lastName}
                </h3>
                <p className="text-sm text-gray-600 dark:text-gray-400">
                  Classe {item.student.classLevel} - {item.subject}
                </p>
                
                {/* Prédiction */}
                <div className="mt-3 flex items-center gap-3">
                  <div className="flex-1 bg-gray-200 dark:bg-gray-700 rounded-full h-2">
                    <motion.div
                      initial={{ width: 0 }}
                      animate={{ width: `${item.predicted_score}%` }}
                      transition={{ duration: 1, delay: 0.5 }}
                      className={`h-full rounded-full ${
                        item.predicted_score < 50 ? 'bg-red-500' :
                        item.predicted_score < 65 ? 'bg-orange-500' :
                        'bg-green-500'
                      }`}
                    />
                  </div>
                  <span className="text-sm font-medium">
                    {Math.round(item.predicted_score)}%
                  </span>
                </div>
                
                {/* Recommandations */}
                <div className="mt-4 space-y-2">
                  <p className="text-sm font-medium">Plan d'intervention recommandé :</p>
                  {item.recommendations.map((rec, i) => (
                    <div key={i} className="flex items-start gap-2 text-sm">
                      <span className="text-blue-500">→</span>
                      <span className="text-gray-700 dark:text-gray-300">{rec}</span>
                    </div>
                  ))}
                </div>
              </div>
              
              {/* Actions */}
              <div className="flex flex-col gap-2">
                <button className="px-4 py-2 bg-blue-500 text-white rounded-xl hover:bg-blue-600 transition-colors text-sm font-medium">
                  Créer un plan
                </button>
                <button className="px-4 py-2 bg-gray-100 dark:bg-gray-800 text-gray-700 dark:text-gray-300 rounded-xl hover:bg-gray-200 dark:hover:bg-gray-700 transition-colors text-sm font-medium">
                  Contacter parents
                </button>
              </div>
            </div>
          </motion.div>
        ))}
      </div>
    </div>
  );
};
```

## 4.3 Chatbot IA pour Support

### Actions

#### 4.3.1 Chatbot avec OpenAI / Claude

```javascript
// backend/ai-service/chatbot/tarl_chatbot.js

const { OpenAI } = require('openai');

class TARLChatbot {
  constructor() {
    this.openai = new OpenAI({
      apiKey: process.env.OPENAI_API_KEY
    });
    
    this.systemPrompt = `
Tu es un assistant pédagogique pour la plateforme TARL (Teaching at the Right Level).
Tu aides les élèves, enseignants et parents avec :
- Questions sur la méthodologie TARL
- Explications des résultats de tests
- Conseils d'apprentissage personnalisés
- Support technique

Reste toujours bienveillant, pédagogue et encourageant.
Réponds en français marocain adapté au niveau de l'utilisateur.
    `;
  }
  
  async chat(userId, message, history = []) {
    // Récupérer le contexte de l'utilisateur
    const userContext = await this.getUserContext(userId);
    
    // Construire les messages
    const messages = [
      { role: 'system', content: this.systemPrompt },
      { role: 'system', content: `Contexte utilisateur: ${JSON.stringify(userContext)}` },
      ...history,
      { role: 'user', content: message }
    ];
    
    // Appel à OpenAI
    const response = await this.openai.chat.completions.create({
      model: 'gpt-4-turbo-preview',
      messages: messages,
      temperature: 0.7,
      max_tokens: 500
    });
    
    return {
      message: response.choices[0].message.content,
      suggestions: this.generateSuggestions(userContext, message)
    };
  }
  
  async getUserContext(userId) {
    // Récupérer les données pertinentes de l'utilisateur
    const user = await User.findById(userId);
    const recentTests = await TestResult.find({ userId }).sort('-date').limit(5);
    const currentLevel = await StudentLevel.find({ userId });
    
    return {
      role: user.role,
      name: user.firstName,
      classLevel: user.classLevel,
      subjects: currentLevel.map(l => ({ subject: l.subject, level: l.level })),
      recentScores: recentTests.map(t => ({ subject: t.subject, score: t.score }))
    };
  }
  
  generateSuggestions(userContext, message) {
    // Générer des suggestions de questions
    const suggestions = [];
    
    if (message.toLowerCase().includes('test')) {
      suggestions.push("Comment me préparer pour mon prochain test ?");
      suggestions.push("Pourquoi ai-je eu ce score ?");
    }
    
    if (message.toLowerCase().includes('niveau')) {
      suggestions.push("Comment améliorer mon niveau ?");
      suggestions.push("Quel est mon niveau actuel ?");
    }
    
    return suggestions;
  }
}

module.exports = TARLChatbot;
```

#### 4.3.2 Interface Chatbot

```jsx
// frontend/src/components/chatbot/TARLChatbot.jsx

import { motion, AnimatePresence } from 'framer-motion';
import { useState, useRef, useEffect } from 'react';
import { ChatbotService } from '../../services/chatbotService';

export const TARLChatbot = ({ userId }) => {
  const [isOpen, setIsOpen] = useState(false);
  const [messages, setMessages] = useState([
    {
      role: 'assistant',
      content: '👋 Bonjour ! Je suis TARL Bot, votre assistant pédagogique. Comment puis-je vous aider aujourd\'hui ?',
      timestamp: new Date()
    }
  ]);
  const [input, setInput] = useState('');
  const [isTyping, setIsTyping] = useState(false);
  const [suggestions, setSuggestions] = useState([]);
  const messagesEndRef = useRef(null);

  const scrollToBottom = () => {
    messagesEndRef.current?.scrollIntoView({ behavior: 'smooth' });
  };

  useEffect(() => {
    scrollToBottom();
  }, [messages]);

  const sendMessage = async () => {
    if (!input.trim()) return;

    // Ajouter le message de l'utilisateur
    const userMessage = {
      role: 'user',
      content: input,
      timestamp: new Date()
    };
    setMessages([...messages, userMessage]);
    setInput('');
    setIsTyping(true);

    try {
      // Appel au chatbot
      const response = await ChatbotService.sendMessage(userId, input, messages);
      
      // Ajouter la réponse
      const assistantMessage = {
        role: 'assistant',
        content: response.message,
        timestamp: new Date()
      };
      setMessages(prev => [...prev, assistantMessage]);
      setSuggestions(response.suggestions || []);
    } catch (error) {
      console.error('Chatbot error:', error);
      setMessages(prev => [...prev, {
        role: 'assistant',
        content: '😓 Désolé, j\'ai rencontré un problème. Pouvez-vous réessayer ?',
        timestamp: new Date()
      }]);
    } finally {
      setIsTyping(false);
    }
  };

  return (
    <>
      {/* Floating Button */}
      <motion.button
        onClick={() => setIsOpen(!isOpen)}
        className="fixed bottom-6 right-6 w-16 h-16 bg-gradient-to-br from-blue-500 to-purple-500 rounded-full shadow-2xl flex items-center justify-center text-3xl hover:scale-110 transition-transform z-50"
        whileHover={{ scale: 1.1 }}
        whileTap={{ scale: 0.95 }}
      >
        {isOpen ? '✕' : '💬'}
      </motion.button>

      {/* Chat Window */}
      <AnimatePresence>
        {isOpen && (
          <motion.div
            initial={{ opacity: 0, y: 20, scale: 0.95 }}
            animate={{ opacity: 1, y: 0, scale: 1 }}
            exit={{ opacity: 0, y: 20, scale: 0.95 }}
            className="fixed bottom-24 right-6 w-96 h-[600px] bg-white dark:bg-gray-900 rounded-3xl shadow-2xl border border-gray-200 dark:border-gray-700 flex flex-col overflow-hidden z-50"
          >
            {/* Header */}
            <div className="bg-gradient-to-r from-blue-500 to-purple-500 p-4 text-white">
              <div className="flex items-center gap-3">
                <div className="w-10 h-10 bg-white/20 rounded-full flex items-center justify-center text-2xl">
                  🤖
                </div>
                <div>
                  <h3 className="font-bold">TARL Bot</h3>
                  <p className="text-xs opacity-90">Assistant pédagogique IA</p>
                </div>
                <div className="ml-auto">
                  <span className="w-3 h-3 bg-green-400 rounded-full inline-block"></span>
                </div>
              </div>
            </div>

            {/* Messages */}
            <div className="flex-1 overflow-y-auto p-4 space-y-4">
              {messages.map((message, index) => (
                <motion.div
                  key={index}
                  initial={{ opacity: 0, y: 10 }}
                  animate={{ opacity: 1, y: 0 }}
                  className={`flex ${message.role === 'user' ? 'justify-end' : 'justify-start'}`}
                >
                  <div className={`
                    max-w-[80%] px-4 py-3 rounded-2xl
                    ${message.role === 'user'
                      ? 'bg-blue-500 text-white rounded-br-sm'
                      : 'bg-gray-100 dark:bg-gray-800 text-gray-900 dark:text-white rounded-bl-sm'
                    }
                  `}>
                    <p className="text-sm">{message.content}</p>
                    <p className="text-xs opacity-60 mt-1">
                      {message.timestamp.toLocaleTimeString('fr-FR', { hour: '2-digit', minute: '2-digit' })}
                    </p>
                  </div>
                </motion.div>
              ))}
              
              {/* Typing indicator */}
              {isTyping && (
                <motion.div
                  initial={{ opacity: 0 }}
                  animate={{ opacity: 1 }}
                  className="flex justify-start"
                >
                  <div className="bg-gray-100 dark:bg-gray-800 px-4 py-3 rounded-2xl rounded-bl-sm">
                    <div className="flex gap-1">
                      <motion.span
                        animate={{ y: [0, -5, 0] }}
                        transition={{ duration: 0.6, repeat: Infinity, delay: 0 }}
                        className="w-2 h-2 bg-gray-400 rounded-full"
                      />
                      <motion.span
                        animate={{ y: [0, -5, 0] }}
                        transition={{ duration: 0.6, repeat: Infinity, delay: 0.2 }}
                        className="w-2 h-2 bg-gray-400 rounded-full"
                      />
                      <motion.span
                        animate={{ y: [0, -5, 0] }}
                        transition={{ duration: 0.6, repeat: Infinity, delay: 0.4 }}
                        className="w-2 h-2 bg-gray-400 rounded-full"
                      />
                    </div>
                  </div>
                </motion.div>
              )}
              
              <div ref={messagesEndRef} />
            </div>

            {/* Suggestions */}
            {suggestions.length > 0 && (
              <div className="px-4 py-2 border-t border-gray-200 dark:border-gray-700">
                <p className="text-xs text-gray-500 mb-2">Suggestions :</p>
                <div className="flex flex-wrap gap-2">
                  {suggestions.map((suggestion, index) => (
                    <button
                      key={index}
                      onClick={() => setInput(suggestion)}
                      className="px-3 py-1 bg-gray-100 dark:bg-gray-800 text-xs rounded-full hover:bg-gray-200 dark:hover:bg-gray-700 transition-colors"
                    >
                      {suggestion}
                    </button>
                  ))}
                </div>
              </div>
            )}

            {/* Input */}
            <div className="p-4 border-t border-gray-200 dark:border-gray-700">
              <div className="flex gap-2">
                <input
                  type="text"
                  value={input}
                  onChange={(e) => setInput(e.target.value)}
                  onKeyPress={(e) => e.key === 'Enter' && sendMessage()}
                  placeholder="Posez votre question..."
                  className="flex-1 px-4 py-2 bg-gray-100 dark:bg-gray-800 rounded-xl focus:outline-none focus:ring-2 focus:ring-blue-500"
                />
                <motion.button
                  onClick={sendMessage}
                  disabled={!input.trim()}
                  whileHover={{ scale: 1.05 }}
                  whileTap={{ scale: 0.95 }}
                  className="px-4 py-2 bg-blue-500 text-white rounded-xl disabled:opacity-50 disabled:cursor-not-allowed hover:bg-blue-600 transition-colors"
                >
                  ➤
                </motion.button>
              </div>
            </div>
          </motion.div>
        )}
      </AnimatePresence>
    </>
  );
};
```

---

# PHASE 5 : Mobile & Progressive Web App

**Durée :** 6-8 semaines  
**Priorité :** 🟠 MOYENNE  
**Impact :** ⭐⭐⭐⭐⭐

## 5.1 Progressive Web App (PWA)

### Actions

#### 5.1.1 Manifest & Service Worker

```json
// frontend/public/manifest.json

{
  "name": "TARL - Teaching at the Right Level",
  "short_name": "TARL",
  "description": "Plateforme d'apprentissage adaptatif",
  "start_url": "/",
  "display": "standalone",
  "background_color": "#ffffff",
  "theme_color": "#3B82F6",
  "orientation": "portrait-primary",
  "icons": [
    {
      "src": "/icons/icon-72x72.png",
      "sizes": "72x72",
      "type": "image/png",
      "purpose": "any maskable"
    },
    {
      "src": "/icons/icon-96x96.png",
      "sizes": "96x96",
      "type": "image/png",
      "purpose": "any maskable"
    },
    {
      "src": "/icons/icon-128x128.png",
      "sizes": "128x128",
      "type": "image/png",
      "purpose": "any maskable"
    },
    {
      "src": "/icons/icon-144x144.png",
      "sizes": "144x144",
      "type": "image/png",
      "purpose": "any maskable"
    },
    {
      "src": "/icons/icon-152x152.png",
      "sizes": "152x152",
      "type": "image/png",
      "purpose": "any maskable"
    },
    {
      "src": "/icons/icon-192x192.png",
      "sizes": "192x192",
      "type": "image/png",
      "purpose": "any maskable"
    },
    {
      "src": "/icons/icon-384x384.png",
      "sizes": "384x384",
      "type": "image/png",
      "purpose": "any maskable"
    },
    {
      "src": "/icons/icon-512x512.png",
      "sizes": "512x512",
      "type": "image/png",
      "purpose": "any maskable"
    }
  ],
  "shortcuts": [
    {
      "name": "Mes Tests",
      "url": "/student-home",
      "icons": [{ "src": "/icons/tests-icon.png", "sizes": "96x96" }]
    },
    {
      "name": "Résultats",
      "url": "/results",
      "icons": [{ "src": "/icons/results-icon.png", "sizes": "96x96" }]
    }
  ],
  "categories": ["education", "productivity"],
  "screenshots": [
    {
      "src": "/screenshots/home.png",
      "sizes": "540x720",
      "type": "image/png"
    },
    {
      "src": "/screenshots/test.png",
      "sizes": "540x720",
      "type": "image/png"
    }
  ]
}
```

#### 5.1.2 Offline Support

```javascript
// frontend/public/sw-advanced.js

const CACHE_VERSION = 'v1.0.0';
const CACHE_NAMES = {
  static: `static-${CACHE_VERSION}`,
  dynamic: `dynamic-${CACHE_VERSION}`,
  images: `images-${CACHE_VERSION}`,
};

// Installation
self.addEventListener('install', (event) => {
  event.waitUntil(
    caches.open(CACHE_NAMES.static).then((cache) => {
      return cache.addAll([
        '/',
        '/index.html',
        '/offline.html',
        '/manifest.json',
        '/static/css/main.css',
        '/static/js/main.js',
      ]);
    })
  );
  self.skipWaiting();
});

// Activation
self.addEventListener('activate', (event) => {
  event.waitUntil(
    caches.keys().then((keys) => {
      return Promise.all(
        keys
          .filter((key) => !Object.values(CACHE_NAMES).includes(key))
          .map((key) => caches.delete(key))
      );
    })
  );
  self.clients.claim();
});

// Fetch avec stratégies multiples
self.addEventListener('fetch', (event) => {
  const { request } = event;
  const url = new URL(request.url);

  // API calls: Network First avec timeout
  if (url.pathname.startsWith('/api/')) {
    event.respondWith(networkFirstWithTimeout(request, 5000));
  }
  // Images: Cache First
  else if (request.destination === 'image') {
    event.respondWith(cacheFirst(request, CACHE_NAMES.images));
  }
  // Static assets: Cache First
  else {
    event.respondWith(cacheFirst(request, CACHE_NAMES.static));
  }
});

// Stratégie Network First avec timeout
async function networkFirstWithTimeout(request, timeout) {
  try {
    const networkPromise = fetch(request);
    const timeoutPromise = new Promise((_, reject) =>
      setTimeout(() => reject(new Error('Network timeout')), timeout)
    );

    const response = await Promise.race([networkPromise, timeoutPromise]);
    
    // Mettre en cache les réponses réussies
    if (response.ok) {
      const cache = await caches.open(CACHE_NAMES.dynamic);
      cache.put(request, response.clone());
    }
    
    return response;
  } catch (error) {
    // Fallback sur le cache
    const cachedResponse = await caches.match(request);
    if (cachedResponse) {
      return cachedResponse;
    }
    
    // Fallback sur la page offline pour les navigations
    if (request.mode === 'navigate') {
      return caches.match('/offline.html');
    }
    
    throw error;
  }
}

// Stratégie Cache First
async function cacheFirst(request, cacheName) {
  const cachedResponse = await caches.match(request);
  if (cachedResponse) {
    return cachedResponse;
  }

  try {
    const response = await fetch(request);
    const cache = await caches.open(cacheName);
    cache.put(request, response.clone());
    return response;
  } catch (error) {
    if (request.mode === 'navigate') {
      return caches.match('/offline.html');
    }
    throw error;
  }
}

// Background Sync pour tests offline
self.addEventListener('sync', (event) => {
  if (event.tag === 'sync-test-responses') {
    event.waitUntil(syncTestResponses());
  }
});

async function syncTestResponses() {
  const cache = await caches.open('pending-sync');
  const requests = await cache.keys();
  
  for (const request of requests) {
    try {
      const response = await fetch(request.clone());
      if (response.ok) {
        await cache.delete(request);
      }
    } catch (error) {
      console.error('Sync failed:', error);
    }
  }
}

// Push Notifications
self.addEventListener('push', (event) => {
  const data = event.data.json();
  
  const options = {
    body: data.body,
    icon: '/icons/icon-192x192.png',
    badge: '/icons/badge.png',
    vibrate: [200, 100, 200],
    data: {
      url: data.url
    },
    actions: [
      { action: 'open', title: 'Ouvrir' },
      { action: 'close', title: 'Fermer' }
    ]
  };
  
  event.waitUntil(
    self.registration.showNotification(data.title, options)
  );
});

// Notification click
self.addEventListener('notificationclick', (event) => {
  event.notification.close();
  
  if (event.action === 'open' || !event.action) {
    event.waitUntil(
      clients.openWindow(event.notification.data.url || '/')
    );
  }
});
```

#### 5.1.3 Install Prompt Component

```jsx
// frontend/src/components/pwa/InstallPrompt.jsx

import { motion, AnimatePresence } from 'framer-motion';
import { useState, useEffect } from 'react';

export const InstallPrompt = () => {
  const [deferredPrompt, setDeferredPrompt] = useState(null);
  const [showPrompt, setShowPrompt] = useState(false);

  useEffect(() => {
    const handler = (e) => {
      e.preventDefault();
      setDeferredPrompt(e);
      
      // Afficher après quelques secondes
      setTimeout(() => {
        const hasSeenPrompt = localStorage.getItem('pwa-install-dismissed');
        if (!hasSeenPrompt) {
          setShowPrompt(true);
        }
      }, 3000);
    };

    window.addEventListener('beforeinstallprompt', handler);
    return () => window.removeEventListener('beforeinstallprompt', handler);
  }, []);

  const handleInstall = async () => {
    if (!deferredPrompt) return;

    deferredPrompt.prompt();
    const { outcome } = await deferredPrompt.userChoice;
    
    console.log(`User ${outcome} the install prompt`);
    setDeferredPrompt(null);
    setShowPrompt(false);
  };

  const handleDismiss = () => {
    setShowPrompt(false);
    localStorage.setItem('pwa-install-dismissed', 'true');
  };

  return (
    <AnimatePresence>
      {showPrompt && (
        <motion.div
          initial={{ opacity: 0, y: 100 }}
          animate={{ opacity: 1, y: 0 }}
          exit={{ opacity: 0, y: 100 }}
          className="fixed bottom-6 left-6 right-6 md:left-auto md:w-96 bg-white dark:bg-gray-900 rounded-2xl shadow-2xl border border-gray-200 dark:border-gray-700 p-6 z-50"
        >
          <button
            onClick={handleDismiss}
            className="absolute top-2 right-2 text-gray-400 hover:text-gray-600 dark:hover:text-gray-200"
          >
            ✕
          </button>
          
          <div className="flex items-start gap-4">
            <div className="w-16 h-16 bg-gradient-to-br from-blue-500 to-purple-500 rounded-2xl flex items-center justify-center text-3xl">
              📱
            </div>
            
            <div className="flex-1">
              <h3 className="font-bold text-lg mb-1">Installer TARL</h3>
              <p className="text-sm text-gray-600 dark:text-gray-400 mb-4">
                Accédez à TARL depuis votre écran d'accueil pour une meilleure expérience !
              </p>
              
              <div className="flex gap-2">
                <motion.button
                  whileHover={{ scale: 1.05 }}
                  whileTap={{ scale: 0.95 }}
                  onClick={handleInstall}
                  className="flex-1 bg-gradient-to-r from-blue-500 to-purple-500 text-white font-semibold py-2 px-4 rounded-xl"
                >
                  Installer
                </motion.button>
                <button
                  onClick={handleDismiss}
                  className="px-4 py-2 bg-gray-100 dark:bg-gray-800 text-gray-700 dark:text-gray-300 rounded-xl hover:bg-gray-200 dark:hover:bg-gray-700 transition-colors"
                >
                  Plus tard
                </button>
              </div>
            </div>
          </div>
        </motion.div>
      )}
    </AnimatePresence>
  );
};
```

---

**Suite dans le prochain message...**

Voulez-vous que je continue avec la Gamification, Analytics, et les autres phases ?
