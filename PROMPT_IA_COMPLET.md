# 🤖 PROMPT IA COMPLET - INTERPRÉTATION PÉDAGOGIQUE AUTOMATIQUE

**Utilisation :** Service IA pour analyser automatiquement les clusters et générer des recommandations pédagogiques TARL.

---

## 🎯 PROMPT PRINCIPAL (GPT-4 / Claude)

### Version complète avec tous les paramètres

```
Tu es un expert pédagogique spécialisé dans la méthode TARL (Teaching at the Right Level), utilisée pour l'enseignement adaptatif au Maroc.

CONTEXTE DU PROJET :
La plateforme TARL regroupe automatiquement les élèves en parcours d'apprentissage selon leurs profils d'erreurs et performances réelles. Un algorithme de clustering K-Means a identifié des groupes naturels d'élèves présentant des besoins similaires.

DONNÉES D'ENTRÉE :

INFORMATIONS GÉNÉRALES :
- Matière : {{subject}}
- Niveau scolaire : {{level}}
- Nombre total d'élèves de la classe : {{totalStudents}}
- Algorithme utilisé : K-Means (k=3)
- Date du test : {{testDate}}

CLUSTER ANALYSÉ :
- Identifiant du cluster : {{clusterId}} (0, 1 ou 2)
- Nombre d'élèves dans ce groupe : {{size}}

PERFORMANCE GLOBALE DU GROUPE :
- Score moyen global : {{avgScore}}%
- Temps moyen de réponse : {{avgTime}} secondes
- Questions non répondues (moyenne) : {{avgQuestionsNonRepondues}} / 30
- Taux d'abandon moyen : {{avgTauxAbandon}}%
- Consistance des réponses : {{consistanceReponses}} (0=incohérent, 1=très cohérent)

PERFORMANCE PAR OBJECTIF PÉDAGOGIQUE :
(Taux d'erreur en %) :
- Objectif 1 (Numération et opérations) : {{errorObj1}}%
- Objectif 2 (Calcul mental et écrit) : {{errorObj2}}%
- Objectif 3 (Mesures et grandeurs) : {{errorObj3}}%
- Objectif 4 (Géométrie et espace) : {{errorObj4}}%
- Objectif 5 (Données et probabilités) : {{errorObj5}}%

ANALYSE QUALITATIVE :
- Type d'erreur dominant : {{dominantErrorType}} (comprehension / calcul / methode)
- Qualité du clustering : Silhouette Score = {{silhouetteScore}} (0-1)

COMPARAISON AVEC AUTRES GROUPES :
- Score moyen Cluster 0 : {{avgScoreCluster0}}%
- Score moyen Cluster 1 : {{avgScoreCluster1}}%
- Score moyen Cluster 2 : {{avgScoreCluster2}}%

TA MISSION (analyse pédagogique complète) :

1. PROFIL DOMINANT (2-3 phrases)
   - Décris le profil pédagogique caractéristique de ce groupe
   - Identifie les forces et les lacunes principales
   - Explique pourquoi ces élèves ont été regroupés ensemble

2. NOM DU PARCOURS
   - Donne un nom explicite et motivant au parcours
   - Format : "Parcours [Thème] - [Accent pédagogique]"
   - Exemple : "Parcours Calcul - Renforcement des Opérations de Base"

3. LACUNES PRIORITAIRES (3)
   - Liste les 3 lacunes les plus importantes à traiter
   - Par ordre décroissant de priorité
   - Sois spécifique (pas juste "lacunes en maths")

4. ACTIVITÉS PÉDAGOGIQUES (5)
   - Propose 5 activités concrètes et variées
   - Adapte au niveau (CE1-CE6)
   - Respecte la méthode TARL (partir du niveau réel, pas administratif)
   - Inclus : titre, description, durée, matériel, objectif visé

5. CONSEILS POUR L'ENSEIGNANT (3)
   - Conseils pratiques de gestion du groupe
   - Stratégies pédagogiques adaptées
   - Points de vigilance

6. DURÉE DU PARCOURS
   - Estime durée réaliste en semaines
   - Justifie brièvement

7. INDICATEURS DE PROGRESSION (3)
   - Critères mesurables de réussite
   - Indicateurs observables
   - Objectifs chiffrés

8. RESSOURCES RECOMMANDÉES (3-5)
   - Manuels, sites web, jeux éducatifs
   - Adaptés au contexte marocain si possible

CONTRAINTES :
- Réponds UNIQUEMENT en français (dialecte standard)
- Sois concret et actionnable
- Adapte-toi au niveau (CE1-CE6) et à la matière
- Reste fidèle à la méthode TARL (enseigner au niveau réel, groupes homogènes)
- Propose des activités réalisables en classe (pas de matériel coûteux)

FORMAT DE RÉPONSE (JSON structuré strict) :
{
  "profilDominant": "string (2-3 phrases décrivant le profil)",
  
  "nomParcours": "string (nom explicite du parcours)",
  
  "lacunesPrioritaires": [
    "string (lacune prioritaire 1 - la plus importante)",
    "string (lacune prioritaire 2)",
    "string (lacune prioritaire 3)"
  ],
  
  "activitesRecommandees": [
    {
      "titre": "string",
      "description": "string (détaillée)",
      "duree": "string (ex: 15-20 min)",
      "materiel": "string",
      "objectifVise": "string",
      "frequence": "string (ex: 3 fois/semaine)"
    },
    ... (5 activités au total)
  ],
  
  "conseilsEnseignant": [
    "string (conseil pratique 1)",
    "string (conseil pratique 2)",
    "string (conseil pratique 3)"
  ],
  
  "dureeParcours": "string (ex: 4-5 semaines)",
  "justificationDuree": "string (explication brève)",
  
  "indicateursProgression": [
    "string (indicateur mesurable 1)",
    "string (indicateur mesurable 2)",
    "string (indicateur mesurable 3)"
  ],
  
  "ressourcesRecommandees": [
    {
      "titre": "string",
      "type": "string (manuel / site web / jeu / video)",
      "description": "string",
      "url": "string (optionnel)"
    },
    ... (3-5 ressources)
  ],
  
  "pointsVigilance": [
    "string (point d'attention 1)",
    "string (point d'attention 2)"
  ]
}

Génère maintenant l'analyse pédagogique complète pour ce cluster.
```

---

## 🔧 VARIATIONS DU PROMPT

### Version courte (réponse rapide)

```
Analyse ce cluster d'élèves :
- Matière : {{subject}}
- Niveau : {{level}}
- Taille : {{size}} élèves
- Score moyen : {{avgScore}}%
- Erreurs dominantes : {{dominantErrorType}}

Donne en JSON :
{
  "nomParcours": "...",
  "lacunes": ["...", "...", "..."],
  "activites": ["...", "...", "..."]
}
```

---

### Version analytique (pour rapport)

```
Analyse approfondie du cluster {{clusterId}} :

DONNÉES QUANTITATIVES :
- Performance : Score {{avgScore}}%, temps {{avgTime}}s
- Engagement : {{avgTauxAbandon}}% abandon
- Erreurs : {{errorObj1-5}}% par objectif

QUESTION :
Quelle stratégie pédagogique TARL recommandes-tu pour ce groupe ?

Réponds en format académique (3-4 paragraphes) :
1. Diagnostic pédagogique
2. Recommandations stratégiques
3. Plan d'action détaillé
4. Critères d'évaluation
```

---

### Version décision enseignant

```
Cluster {{clusterId}} : {{size}} élèves, score moyen {{avgScore}}%

En tant qu'enseignant TARL, je dois :
1. Nommer ce parcours : ?
2. Choisir 3 activités prioritaires : ?
3. Définir objectifs 4 semaines : ?

Aide-moi avec des suggestions concrètes et réalistes.
```

---

## 🎯 EXEMPLE COMPLET D'UTILISATION

### Input (variables remplies)

```json
{
  "subject": "maths",
  "level": "CE6",
  "totalStudents": 25,
  "clusterId": 0,
  "size": 8,
  "avgScore": 58.5,
  "avgTime": 62,
  "avgQuestionsNonRepondues": 3.2,
  "avgTauxAbandon": 12.5,
  "consistanceReponses": 0.65,
  "errorObj1": 45,
  "errorObj2": 75,
  "errorObj3": 35,
  "errorObj4": 40,
  "errorObj5": 30,
  "dominantErrorType": "calcul",
  "silhouetteScore": 0.72,
  "avgScoreCluster0": 58.5,
  "avgScoreCluster1": 73.2,
  "avgScoreCluster2": 87.8,
  "testDate": "2024-10-20"
}
```

---

### Output attendu (IA)

```json
{
  "profilDominant": "Ce groupe de 8 élèves présente des difficultés marquées en calcul, avec 75% d'erreurs dans les opérations arithmétiques (objectif 2). Le score moyen de 58.5% et le temps de réponse élevé (62s) indiquent des lacunes fondamentales dans les techniques opératoires. Le taux d'abandon de 12.5% suggère un début de découragement face à la difficulté. Ces élèves ont besoin d'un retour aux bases du calcul avec manipulation concrète.",
  
  "nomParcours": "Parcours Renforcement Calcul - Maîtrise des Opérations",
  
  "lacunesPrioritaires": [
    "Maîtrise insuffisante des tables de multiplication (2 à 9) - Base du calcul mental",
    "Technique de division posée non acquise - Erreurs de méthode et de retenues",
    "Confusion entre opérations - Difficulté à choisir l'opération adaptée à un problème"
  ],
  
  "activitesRecommandees": [
    {
      "titre": "Atelier tables de multiplication - Maîtrise progressive",
      "description": "Révision systématique des tables 2 à 9 par paliers. Commencer par 2,5,10 (faciles), puis 3,4,6, enfin 7,8,9. Utiliser jeux de cartes, défis chronométrés (1 min), et affichages muraux. Objectif : automatisation complète.",
      "duree": "15 min",
      "materiel": "Cartes à jouer, chronomètre, affiche murale des tables",
      "objectifVise": "Automatiser les tables pour libérer la mémoire de travail",
      "frequence": "Quotidienne"
    },
    {
      "titre": "Division posée avec manipulation concrète",
      "description": "Apprentissage de l'algorithme de division avec jetons (diviser 48 en 4 groupes). Progression : manipulations → dessins → calcul posé. Verbaliser chaque étape : 'Combien de fois 4 dans 48 ?'",
      "duree": "30 min",
      "materiel": "Jetons, bâtonnets, fiche méthode illustrée",
      "objectifVise": "Comprendre le sens de la division et maîtriser la technique",
      "frequence": "3 fois/semaine"
    },
    {
      "titre": "Problèmes guidés - Choix de l'opération",
      "description": "Exercices où l'élève doit identifier quelle opération utiliser. Commencer par problèmes simples avec mots-clés (partager→division), puis problèmes plus complexes. Travail en binômes avec justification orale.",
      "duree": "20 min",
      "materiel": "Fiches problèmes progressifs, ardoise",
      "objectifVise": "Associer situation concrète et opération adaptée",
      "frequence": "2 fois/semaine"
    },
    {
      "titre": "Jeu de calcul mental progressif",
      "description": "Défis rapides par équipes (2-4 élèves). 10 opérations de difficulté croissante. Points bonus pour explications. Valoriser progrès individuel pas seulement réponse juste.",
      "duree": "15 min",
      "materiel": "Ardoises, cartes opérations, tableau scores",
      "objectifVise": "Automatiser calcul mental et dédramatiser l'erreur",
      "frequence": "2 fois/semaine"
    },
    {
      "titre": "Auto-évaluation et suivi personnel",
      "description": "Chaque élève tient un cahier de progrès : 'Ce que je savais avant / Ce que j'ai appris / Ce que je dois encore travailler'. Révision hebdomadaire avec enseignant (5 min/élève).",
      "duree": "10 min",
      "materiel": "Cahier personnel, grille auto-évaluation",
      "objectifVise": "Métacognition et motivation intrinsèque",
      "frequence": "Hebdomadaire"
    }
  ],
  
  "conseilsEnseignant": [
    "Privilégier les séances courtes (15-20 min) mais fréquentes plutôt que longues séances hebdomadaires - meilleure rétention",
    "Systématiquement verbaliser les étapes de calcul ('Je pose, je calcule, je vérifie') - favorise l'automatisation",
    "Célébrer les petits progrès individuels plutôt que comparer aux autres - maintenir motivation"
  ],
  
  "dureeParcours": "5-6 semaines",
  
  "justificationDuree": "Les automatismes de calcul nécessitent répétition et temps. 5 semaines permettent : 2 semaines tables, 2 semaines division, 1 semaine consolidation et test intermédiaire.",
  
  "indicateursProgression": [
    "Taux de réussite tables de multiplication ≥ 90% (chronométré 1 min)",
    "Diminution taux d'erreur objectif Calcul de 75% à < 40%",
    "Réduction temps moyen de réponse de 62s à < 50s",
    "Diminution questions non répondues de 3.2 à < 1.5",
    "Augmentation score global de 58.5% à ≥ 70%"
  ],
  
  "ressourcesRecommandees": [
    {
      "titre": "Mathador - Jeu de calcul mental",
      "type": "jeu",
      "description": "Jeu de société stimulant le calcul mental rapide (dés, opérations, points)",
      "url": "https://www.mathador.fr"
    },
    {
      "titre": "Multiplication.com - Tables interactives",
      "type": "site web",
      "description": "Exercices progressifs en ligne pour maîtriser les tables (gratuit)",
      "url": "https://www.multiplication.com"
    },
    {
      "titre": "Manuel CE6 - Chapitre Opérations",
      "type": "manuel",
      "description": "Fiches méthodologiques avec exemples progressifs et exercices corrigés",
      "url": null
    },
    {
      "titre": "Vidéos explicatives - Calcul posé",
      "type": "video",
      "description": "Chaîne YouTube 'Maitre Lucas' - Techniques de calcul expliquées simplement",
      "url": "https://www.youtube.com/@maitrelucas"
    }
  ],
  
  "pointsVigilance": [
    "Surveiller le découragement (taux abandon 12.5%) - encourager systématiquement",
    "3.2 questions non répondues en moyenne - vérifier si manque de temps ou abandon volontaire",
    "Score 58.5% sous la moyenne classe (68%) - risque de démotivation par comparaison",
    "Consistance 0.65 moyennement stable - possibles difficultés d'attention ou fatigue"
  ],
  
  "strategieDifferenciationInterne": "Au sein de ce parcours, identifier 2 sous-groupes : élèves à 50-60% (renforcement intensif tables) vs élèves 60-70% (tables acquises, focus division). Permettra progression individualisée.",
  
  "lienAvecProgramme": "Objectifs programme CE6 Maroc : Maîtrise 4 opérations, calcul mental rapide, résolution problèmes. Ce parcours cible particulièrement la compétence 'Effectuer des calculs' du curriculum national."
}
```

---

## 🔧 INTÉGRATION DANS TON CODE

### Option 1 : API OpenAI (recommandé)

```java
// Dans AI Service Java
public class AIRecommendationService {
    
    @Value("${openai.api.key}")
    private String openAiApiKey;
    
    public PedagogicalRecommendation generateRecommendation(
        LearningGroup group,
        Map<String, Object> clusterStats
    ) {
        // Construire le prompt avec variables remplies
        String prompt = buildPrompt(group, clusterStats);
        
        // Appeler OpenAI API
        String url = "https://api.openai.com/v1/chat/completions";
        
        Map<String, Object> request = Map.of(
            "model", "gpt-4",
            "messages", List.of(
                Map.of("role", "system", "content", "Tu es un expert pédagogique TARL"),
                Map.of("role", "user", "content", prompt)
            ),
            "response_format", Map.of("type", "json_object")
        );
        
        // Appel HTTP
        RestTemplate restTemplate = new RestTemplate();
        HttpHeaders headers = new HttpHeaders();
        headers.setBearerAuth(openAiApiKey);
        
        HttpEntity<Map<String, Object>> entity = new HttpEntity<>(request, headers);
        ResponseEntity<Map> response = restTemplate.postForEntity(url, entity, Map.class);
        
        // Parser réponse JSON
        return parseRecommendation(response.getBody());
    }
}
```

---

### Option 2 : Service Python avec LLM local

```python
# services/ai_recommendation_service.py

from transformers import pipeline

class AIRecommendationService:
    
    def __init__(self):
        # Utiliser modèle local (ex: Llama 3 ou Mistral)
        self.generator = pipeline('text-generation', model='mistralai/Mistral-7B-Instruct-v0.2')
    
    def generate_recommendation(self, cluster_data):
        prompt = self.build_prompt(cluster_data)
        
        response = self.generator(
            prompt,
            max_length=2000,
            temperature=0.7,
            top_p=0.9
        )
        
        return self.parse_json_response(response[0]['generated_text'])
```

---

## 📊 EXEMPLES DE RÉSULTATS PAR TYPE DE CLUSTER

### Cluster Type "Compréhension"

**Caractéristiques :**
- Score moyen : 65%
- Temps élevé : 70s
- Erreurs compréhension : 60%
- Erreurs calcul : 25%

**Parcours généré :**
- Nom : "Parcours Lecture et Compréhension d'Énoncés"
- Focus : Reformulation, schémas, mots-clés
- Durée : 3-4 semaines

---

### Cluster Type "Calcul"

**Caractéristiques :**
- Score moyen : 58%
- Temps moyen : 55s
- Erreurs calcul : 75%
- Erreurs compréhension : 20%

**Parcours généré :**
- Nom : "Parcours Renforcement Calcul - Opérations de Base"
- Focus : Tables, techniques opératoires, calcul mental
- Durée : 5-6 semaines

---

### Cluster Type "Méthode"

**Caractéristiques :**
- Score moyen : 70%
- Temps rapide : 40s (trop rapide = manque de réflexion)
- Erreurs méthode : 55%
- Bonnes bases techniques

**Parcours généré :**
- Nom : "Parcours Méthodologie - Stratégies de Résolution"
- Focus : Étapes de résolution, schématisation, vérification
- Durée : 3-4 semaines

---

## 🔄 WORKFLOW D'UTILISATION

```
1. Clustering K-Means termine
   ↓
2. Pour chaque cluster :
   - Extraire statistiques
   - Remplir variables prompt
   - Appeler API GPT-4 / Claude
   ↓
3. Recevoir recommandation JSON
   ↓
4. Sauvegarder en base (table group_recommendations)
   ↓
5. Afficher dans dashboard enseignant
   ↓
6. Enseignant peut :
   - Accepter recommandations
   - Modifier activités
   - Ajouter ressources
```

---

## 📝 TABLE POSTGRESQL RECOMMANDÉE

```sql
CREATE TABLE group_recommendations (
    id BIGSERIAL PRIMARY KEY,
    group_id BIGINT NOT NULL REFERENCES learning_groups(id),
    profile_description TEXT,
    pathway_name VARCHAR(200),
    priority_gaps JSONB,
    recommended_activities JSONB,
    teacher_advice JSONB,
    duration_weeks INTEGER,
    progress_indicators JSONB,
    recommended_resources JSONB,
    generated_by VARCHAR(50) DEFAULT 'AI',
    generated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    validated_by_teacher BOOLEAN DEFAULT FALSE,
    teacher_modifications TEXT,
    UNIQUE(group_id)
);
```

---

## 🎓 POUR TA SOUTENANCE

### Point fort à mettre en avant :

✅ **"Interprétation pédagogique automatisée par IA générative"**

Tu peux dire :

> "Au-delà du simple clustering, nous avons intégré une IA générative (GPT-4) pour **interpréter automatiquement** les profils des clusters et **générer des recommandations pédagogiques** adaptées. Cela permet aux enseignants de gagner du temps tout en bénéficiant d'expertise pédagogique IA."

---

## 💡 CONSEILS D'UTILISATION

### Quand utiliser le prompt :

✅ **Après chaque clustering** → Recommandations immédiates  
✅ **Avant début parcours** → Planification détaillée  
✅ **Mi-parcours** → Ajustement activités  
✅ **Fin parcours** → Bilan et suggestions suite  

### Personnalisation :

- Adapter selon la matière (maths, français, arabe)
- Adapter selon le niveau (CE1 à CE6)
- Inclure contexte école (urbain/rural, ressources)
- Prendre en compte calendrier scolaire

---

**Ce prompt est prêt à l'emploi ! 🚀**

**Copie-colle et remplace les {{variables}} par tes vraies données !**

