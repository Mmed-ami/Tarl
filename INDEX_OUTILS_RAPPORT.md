# 🗂️ INDEX - Outils pour Rapports PFE

## 🎯 Démarrage Ultra-Rapide

### Je veux créer des graphiques MAINTENANT
```bash
python exemple_graphique_simple.py
```
→ Crée 5 graphiques professionnels prêts à utiliser

### Je veux convertir Markdown en Word MAINTENANT
```bash
python convert_md_to_word.py mon_fichier.md
```
→ Crée un fichier .docx

---

## 📚 Documentation Complète

### 📊 DIAGRAMMES ET GRAPHIQUES

| Fichier | Description | Quand l'utiliser |
|---------|-------------|------------------|
| `DEMARRAGE_RAPIDE_DIAGRAMMES.md` | ⭐ **START HERE** | Premier contact |
| `README_DIAGRAMMES.md` | Documentation technique | Référence complète |
| `GUIDE_DIAGRAMMES_RAPPORT.md` | Guide détaillé + exemples | Apprentissage |
| `RESUME_OUTILS_INSTALLES.md` | Vue d'ensemble | Récapitulatif |

### 📝 CONVERSION MARKDOWN → WORD

| Fichier | Description | Quand l'utiliser |
|---------|-------------|------------------|
| `GUIDE_CONVERSION_MD_WORD.md` | Guide complet | Tout savoir |

---

## 🛠️ Scripts et Outils

### 🎨 Création de Diagrammes

| Script | Usage | Lancement |
|--------|-------|-----------|
| `creer_diagrammes_rapport.py` | Générateur interactif complet | `python creer_diagrammes_rapport.py` |
| `exemple_graphique_simple.py` | Exemples prêts à l'emploi | `python exemple_graphique_simple.py` |
| `generer-diagrammes.bat` | Lanceur Windows (interactif) | Double-clic |
| `creer-exemples-graphiques.bat` | Lanceur Windows (exemples) | Double-clic |

### 📄 Conversion MD → Word

| Script | Usage | Lancement |
|--------|-------|-----------|
| `convert_md_to_word.py` | Convertisseur MD → DOCX | `python convert_md_to_word.py` |
| `convert-md-to-word.bat` | Lanceur Windows | Double-clic |

### 🔧 Installation

| Script | Usage | Lancement |
|--------|-------|-----------|
| `installer-graphviz.ps1` | Installer Graphviz (optionnel) | `powershell .\installer-graphviz.ps1` |

---

## 📖 Par Type de Besoin

### Je veux créer des graphiques pour mon rapport

**Niveau débutant :**
1. Lire : `DEMARRAGE_RAPIDE_DIAGRAMMES.md`
2. Lancer : `python exemple_graphique_simple.py`
3. Personnaliser en éditant le fichier

**Niveau intermédiaire :**
1. Lire : `README_DIAGRAMMES.md`
2. Lancer : `python creer_diagrammes_rapport.py`
3. Choisir le type de diagramme

**Niveau avancé :**
1. Lire : `GUIDE_DIAGRAMMES_RAPPORT.md`
2. Créer votre propre script Python
3. Utiliser les exemples comme base

### Je veux convertir mes rapports MD en Word

1. Lire : `GUIDE_CONVERSION_MD_WORD.md`
2. Lancer : `python convert_md_to_word.py votre_fichier.md`
3. Récupérer le .docx généré

### Je veux tout comprendre

Lire dans l'ordre :
1. `RESUME_OUTILS_INSTALLES.md` - Vue d'ensemble
2. `DEMARRAGE_RAPIDE_DIAGRAMMES.md` - Démarrer rapidement
3. `README_DIAGRAMMES.md` - Détails techniques
4. `GUIDE_DIAGRAMMES_RAPPORT.md` - Guide complet

---

## 🎓 Par Chapitre de Rapport

### Chapitre 1 : Introduction
**Outils :** Matplotlib, Plotly  
**Fichiers :** `exemple_graphique_simple.py`  
**Types :** Camemberts, barres, statistiques

### Chapitre 2 : État de l'Art
**Outils :** Matplotlib, Plotly  
**Fichiers :** `creer_diagrammes_rapport.py`  
**Types :** Tableaux comparatifs, chronologies

### Chapitre 3 : Conception
**Outils :** PlantUML, Diagrams (+ Graphviz)  
**Fichiers :** `creer_diagrammes_rapport.py`  
**Types :** UML, architecture

### Chapitre 4 : Réalisation
**Outils :** Graphviz  
**Fichiers :** `creer_diagrammes_rapport.py`  
**Types :** Flux, processus

### Chapitre 5 : Tests et Résultats
**Outils :** Matplotlib, Plotly, Seaborn  
**Fichiers :** `exemple_graphique_simple.py`  
**Types :** Performance, statistiques, comparaisons

---

## ⚡ Commandes Rapides

```bash
# Créer 5 exemples de graphiques
python exemple_graphique_simple.py

# Générateur interactif complet
python creer_diagrammes_rapport.py

# Convertir MD en Word
python convert_md_to_word.py fichier.md

# Convertir tous les MD du dossier
python convert_md_to_word.py
# → Choisir option 2

# Installer Graphviz (optionnel)
powershell .\installer-graphviz.ps1
```

---

## 🆘 Résolution de Problèmes

| Problème | Solution | Fichier |
|----------|----------|---------|
| Module not found | `pip install matplotlib plotly` | - |
| Pandoc not found | Relancer le script (auto-install) | `convert_md_to_word.py` |
| Graphviz not found | `powershell .\installer-graphviz.ps1` | `installer-graphviz.ps1` |
| Qualité image faible | Utiliser `dpi=300` | `GUIDE_DIAGRAMMES_RAPPORT.md` |
| Conversion MD échoue | Vérifier format Markdown | `GUIDE_CONVERSION_MD_WORD.md` |

---

## 📦 Bibliothèques Installées

| Bibliothèque | Version | Usage | État |
|--------------|---------|-------|------|
| pypandoc | 1.15 | Conversion MD → Word | ✅ |
| pandoc | 3.8.2 | Moteur de conversion | ✅ |
| matplotlib | 3.9.2 | Graphiques statistiques | ✅ |
| plotly | 6.3.1 | Graphiques interactifs | ✅ |
| seaborn | 0.13.2 | Visualisations avancées | ✅ |
| kaleido | 1.1.0 | Export PNG Plotly | ✅ |
| graphviz (Python) | 0.20.3 | Diagrammes de flux | ✅ |
| diagrams | 0.24.4 | Architecture système | ✅ |
| plantuml-markdown | 3.11.1 | UML dans Markdown | ✅ |
| Graphviz (système) | - | Moteur de rendu | ⏳ Optionnel |

---

## 🎯 Workflows Recommandés

### Workflow 1 : Débutant
```
1. Double-cliquer sur creer-exemples-graphiques.bat
2. Récupérer les PNG générés
3. Les insérer dans Word
```

### Workflow 2 : Intermédiaire
```
1. Lancer : python creer_diagrammes_rapport.py
2. Choisir le type de diagramme
3. Personnaliser les données dans le script
4. Relancer pour régénérer
```

### Workflow 3 : Avancé
```
1. Créer votre propre script Python
2. Copier les exemples du guide
3. Adapter à vos données
4. Automatiser la génération
```

---

## 📞 Où Trouver de l'Aide

### Pour les graphiques
- **Quick start** : `DEMARRAGE_RAPIDE_DIAGRAMMES.md`
- **Exemples** : `GUIDE_DIAGRAMMES_RAPPORT.md` (section Exemples)
- **Référence** : `README_DIAGRAMMES.md`

### Pour la conversion MD → Word
- **Guide complet** : `GUIDE_CONVERSION_MD_WORD.md`

### Pour l'installation
- **Vue d'ensemble** : `RESUME_OUTILS_INSTALLES.md`
- **Graphviz** : `installer-graphviz.ps1`

---

## ✨ En Résumé

**VOUS AVEZ :**
- ✅ Convertisseur Markdown → Word
- ✅ Générateur de graphiques statistiques
- ✅ Générateur de graphiques interactifs
- ✅ Scripts d'exemples prêts à l'emploi
- ✅ Documentation complète

**VOUS POUVEZ :**
- ✅ Créer des graphiques professionnels
- ✅ Convertir vos rapports MD en Word
- ✅ Générer des visualisations interactives
- ✅ Personnaliser tous les diagrammes

**POUR COMMENCER :**
```bash
python exemple_graphique_simple.py
```

**POUR ALLER PLUS LOIN :**
```bash
python creer_diagrammes_rapport.py
```

---

📌 **Ce fichier est votre point d'entrée - bookmark-le !**



