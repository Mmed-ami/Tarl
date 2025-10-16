# Diagramme de Cas d'Utilisation - Plateforme TARL

## Vue d'ensemble des Intervenants (Acteurs)

### 👥 **Acteurs Principaux**
1. **Élève** - Utilisateur final qui passe les tests et suit son parcours
2. **Enseignant** - Gère les classes, consulte les résultats, forme les groupes TARL
3. **Administrateur** - Gère le système, les utilisateurs, les contenus

### 🤖 **Acteurs Système**
4. **Module IA** - Système intelligent pour clustering et recommandation
5. **Système de Tests** - Gestionnaire des tests de positionnement

---

## 📊 **DIAGRAMME DE CAS D'UTILISATION COMPLET**

```
                    PLATEFORME TARL - CAS D'UTILISATION
                           
    ┌─────────────────────────────────────────────────────────────────────────────┐
    │                           ÉLÈVE                                            │
    │  ┌─────────────────────────────────────────────────────────────────────┐    │
    │  │ • Se connecter                                                     │    │
    │  │ • Passer test de positionnement TARL                               │    │
    │  │ • Consulter résultats personnels                                   │    │
    │  │ • Suivre parcours d'apprentissage personnalisé                     │    │
    │  │ • Accéder aux exercices recommandés                                │    │
    │  │ • Consulter progression individuelle                               │    │
    │  └─────────────────────────────────────────────────────────────────────┘    │
    └─────────────────────────────────────────────────────────────────────────────┘
                                    │
                                    │
    ┌─────────────────────────────────────────────────────────────────────────────┐
    │                         ENSEIGNANT                                         │
    │  ┌─────────────────────────────────────────────────────────────────────┐    │
    │  │ • Se connecter                                                     │    │
    │  │ • Gérer ses classes                                                │    │
    │  │ • Consulter résultats élèves                                       │    │
    │  │ • Former groupes TARL (avec IA)                                    │    │
    │  │ • Consulter tableau de bord analytique                             │    │
    │  │ • Générer rapports de progression                                  │    │
    │  │ • Affecter contenus aux groupes                                    │    │
    │  │ • Suivre évolution des groupes                                     │    │
    │  │ • Consulter recommandations IA                                     │    │
    │  └─────────────────────────────────────────────────────────────────────┘    │
    └─────────────────────────────────────────────────────────────────────────────┘
                                    │
                                    │
    ┌─────────────────────────────────────────────────────────────────────────────┐
    │                        ADMINISTRATEUR                                      │
    │  ┌─────────────────────────────────────────────────────────────────────┐    │
    │  │ • Gérer utilisateurs (élèves, enseignants)                         │    │
    │  │ • Gérer classes et établissements                                   │    │
    │  │ • Gérer contenus pédagogiques                                       │    │
    │  │ • Configurer tests TARL                                             │    │
    │  │ • Consulter statistiques globales                                   │    │
    │  │ • Gérer paramètres système                                          │    │
    │  └─────────────────────────────────────────────────────────────────────┘    │
    └─────────────────────────────────────────────────────────────────────────────┘

    ┌─────────────────────────────────────────────────────────────────────────────┐
    │                          MODULE IA                                         │
    │  ┌─────────────────────────────────────────────────────────────────────┐    │
    │  │ • Analyser profils d'apprentissage                                  │    │
    │  │ • Former groupes homogènes (clustering)                            │    │
    │  │ • Recommander contenus pédagogiques                                │    │
    │  │ • Prédire progression des élèves                                    │    │
    │  │ • Optimiser algorithmes                                             │    │
    │  └─────────────────────────────────────────────────────────────────────┘    │
    └─────────────────────────────────────────────────────────────────────────────┘

    ┌─────────────────────────────────────────────────────────────────────────────┐
    │                      SYSTÈME DE TESTS                                      │
    │  ┌─────────────────────────────────────────────────────────────────────┐    │
    │  │ • Gérer banque de questions                                         │    │
    │  │ • Générer tests adaptatifs                                          │    │
    │  │ • Évaluer réponses                                                  │    │
    │  │ • Calculer scores par axe                                           │    │
    │  │ • Déterminer niveau TARL                                            │    │
    │  └─────────────────────────────────────────────────────────────────────┘    │
    └─────────────────────────────────────────────────────────────────────────────┘
```

---

## 🔄 **FLUX PRINCIPAUX D'INTERACTION**

### **1. Processus TARL Complet**
```
ÉLÈVE → [Passer test] → SYSTÈME DE TESTS → [Analyser résultats] → MODULE IA 
    → [Former groupes] → ENSEIGNANT → [Valider groupes] → [Affecter contenus] 
    → ÉLÈVE → [Suivre parcours personnalisé]
```

### **2. Gestion des Groupes par l'Enseignant**
```
ENSEIGNANT → [Consulter résultats classe] → MODULE IA → [Recevoir proposition groupes] 
    → ENSEIGNANT → [Ajuster si nécessaire] → [Valider groupes] → [Affecter contenus]
```

### **3. Recommandations Personnalisées**
```
MODULE IA → [Analyser profil élève] → [Consulter banque contenus] 
    → [Calculer pertinence] → ÉLÈVE → [Recevoir exercices recommandés]
```

---

## 📋 **CAS D'UTILISATION DÉTAILLÉS**

### **ÉLÈVE**
| Cas d'utilisation | Description | Prérequis |
|------------------|-------------|-----------|
| **UC-01** : Se connecter | L'élève se connecte avec ses identifiants | Compte créé par admin |
| **UC-02** : Passer test TARL | L'élève passe le test de positionnement | Connexion réussie |
| **UC-03** : Consulter résultats | L'élève voit ses scores par axe et niveau TARL | Test terminé |
| **UC-04** : Suivre parcours | L'élève accède à ses exercices personnalisés | Groupe TARL assigné |
| **UC-05** : Consulter progression | L'élève voit son évolution dans le temps | Activité dans la plateforme |

### **ENSEIGNANT**
| Cas d'utilisation | Description | Prérequis |
|------------------|-------------|-----------|
| **UC-06** : Gérer classes | L'enseignant visualise et gère ses classes | Connexion réussie |
| **UC-07** : Former groupes TARL | L'enseignant lance la formation de groupes via IA | Tests élèves terminés |
| **UC-08** : Consulter tableau de bord | L'enseignant accède aux analytics de sa classe | Données disponibles |
| **UC-09** : Générer rapports | L'enseignant exporte des rapports de progression | Données collectées |
| **UC-10** : Affecter contenus | L'enseignant assigne des exercices aux groupes | Groupes formés |

### **ADMINISTRATEUR**
| Cas d'utilisation | Description | Prérequis |
|------------------|-------------|-----------|
| **UC-11** : Gérer utilisateurs | L'admin crée/modifie/supprime des comptes | Droits administrateur |
| **UC-12** : Gérer contenus | L'admin ajoute/modifie des exercices | Contenu validé |
| **UC-13** : Configurer tests | L'admin paramètre les tests TARL | Tests développés |
| **UC-14** : Consulter statistiques | L'admin accède aux métriques globales | Données collectées |

### **MODULE IA**
| Cas d'utilisation | Description | Déclencheur |
|------------------|-------------|-------------|
| **UC-15** : Analyser profils | Le module IA analyse les profils d'apprentissage | Nouveaux résultats tests |
| **UC-16** : Former groupes | Le module IA exécute l'algorithme de clustering | Demande enseignant |
| **UC-17** : Recommander contenus | Le module IA suggère des exercices adaptés | Profil élève disponible |
| **UC-18** : Prédire progression | Le module IA prédit l'évolution des élèves | Historique suffisant |

---

## 🔗 **RELATIONS ENTRE ACTEURS**

### **Relations d'Héritage (Généralisation)**
- **Utilisateur Authentifié** ← Élève
- **Utilisateur Authentifié** ← Enseignant  
- **Utilisateur Authentifié** ← Administrateur

### **Relations d'Association**
- **Élève** ↔ **Système de Tests** : passe des tests
- **Enseignant** ↔ **Module IA** : demande formation groupes
- **Module IA** ↔ **Système de Tests** : analyse les résultats
- **Administrateur** ↔ **Système de Tests** : configure les tests

### **Relations d'Inclusion (Include)**
- Tous les cas d'utilisation incluent : **Se connecter**
- **Former groupes TARL** inclut : **Analyser profils**
- **Suivre parcours** inclut : **Recevoir recommandations**

### **Relations d'Extension (Extend)**
- **Consulter progression** étend : **Suivre parcours** (si demande explicite)
- **Générer rapports** étend : **Consulter tableau de bord** (optionnel)

---

## 🎯 **PRIORITÉS ET SÉQUENCE**

### **Séquence Principale (Happy Path)**
1. **Élève** se connecte → passe test TARL
2. **Système de Tests** évalue → transmet résultats au **Module IA**
3. **Module IA** analyse → propose groupes à l'**Enseignant**
4. **Enseignant** valide → assigne contenus
5. **Élève** suit parcours personnalisé → consulte progression

### **Séquences Alternatives**
- **Enseignant** peut ajuster manuellement les groupes proposés par l'IA
- **Administrateur** peut configurer les paramètres des algorithmes IA
- **Module IA** s'améliore automatiquement avec plus de données

---

Ce diagramme de cas d'utilisation montre clairement les interactions entre tous les intervenants de votre plateforme TARL et peut être facilement converti en diagramme UML avec des outils comme PlantUML ou draw.io.
