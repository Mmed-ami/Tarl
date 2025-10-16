# 📊 Outils de Création de Diagrammes - INSTALLÉ ✅

## ✅ Ce qui est installé et fonctionnel

### 1. **Matplotlib** ✅ (v3.9.2)
- **Usage** : Graphiques statistiques professionnels
- **Types** : Barres, courbes, camemberts, histogrammes, scatter plots
- **Format** : PNG haute résolution (300 DPI)
- **Parfait pour** : Statistiques, résultats d'analyse, comparaisons

### 2. **Plotly** ✅ (v6.3.1)
- **Usage** : Graphiques interactifs et dashboards
- **Types** : Tous types de graphiques avec interactivité
- **Format** : HTML (interactif) + PNG (statique)
- **Parfait pour** : Dashboards, visualisations dynamiques, rapports web

### 3. **Seaborn** ✅ (v0.13.2)
- **Usage** : Visualisations statistiques avancées
- **Types** : Heatmaps, distributions, corrélations
- **Format** : PNG
- **Parfait pour** : Analyses statistiques complexes

### 4. **Kaleido** ✅ (v1.1.0)
- **Usage** : Export PNG des graphiques Plotly
- **Permet** : Conversion des graphiques interactifs en images statiques

## ⚠️ Installation optionnelle (pour diagrammes avancés)

### 5. **Graphviz** ⏳ (Installation système requise)
- **Usage** : Diagrammes de flux, organigrammes, graphes
- **Installation** : 
  ```powershell
  powershell .\installer-graphviz.ps1
  ```
- **Alternative** : Télécharger depuis https://graphviz.org/download/

### 6. **Diagrams** ⏳ (Requiert Graphviz)
- **Usage** : Diagrammes d'architecture cloud/système
- **Dépend de** : Graphviz système installé

## 🚀 Utilisation Rapide

### Générer des diagrammes interactivement
```bash
python creer_diagrammes_rapport.py
```
Ou double-cliquez : `generer-diagrammes.bat`

### Tester l'installation
```bash
python test_diagrammes.py
```

## 📖 Exemples de Code

### Exemple 1 : Graphique Statistique Simple (Matplotlib)

```python
import matplotlib.pyplot as plt

# Données
niveaux = ['CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6']
scores = [65, 70, 75, 78, 82, 85]

# Créer le graphique
plt.figure(figsize=(10, 6))
plt.bar(niveaux, scores, color='#3498db', edgecolor='black')
plt.title('Scores Moyens par Niveau', fontsize=16, fontweight='bold')
plt.xlabel('Niveau')
plt.ylabel('Score (%)')
plt.grid(axis='y', alpha=0.3)

# Sauvegarder en haute résolution
plt.savefig('scores_par_niveau.png', dpi=300, bbox_inches='tight')
plt.show()
```

### Exemple 2 : Graphique Interactif (Plotly)

```python
import plotly.graph_objects as go

# Données
semaines = list(range(1, 13))
performance = [55, 59, 63, 67, 71, 74, 77, 79, 81, 83, 85, 87]

# Créer le graphique
fig = go.Figure()
fig.add_trace(go.Scatter(
    x=semaines, 
    y=performance,
    mode='lines+markers',
    name='Performance',
    line=dict(color='#2ecc71', width=3)
))

fig.update_layout(
    title='Évolution de la Performance',
    xaxis_title='Semaine',
    yaxis_title='Score (%)',
    template='plotly_white'
)

# Sauvegarder
fig.write_html('performance_interactive.html')  # Version interactive
fig.write_image('performance.png')               # Version statique
```

### Exemple 3 : Graphique Avancé avec Plusieurs Séries

```python
import matplotlib.pyplot as plt
import numpy as np

# Données
semaines = np.arange(1, 13)
maths = [60, 63, 66, 69, 72, 75, 77, 79, 81, 83, 84, 86]
francais = [55, 58, 61, 64, 67, 70, 72, 74, 76, 78, 80, 82]
arabe = [58, 61, 64, 67, 70, 73, 75, 77, 79, 81, 83, 85]

# Créer le graphique
plt.figure(figsize=(12, 7))
plt.plot(semaines, maths, marker='o', label='Mathématiques', linewidth=2)
plt.plot(semaines, francais, marker='s', label='Français', linewidth=2)
plt.plot(semaines, arabe, marker='^', label='Arabe', linewidth=2)

plt.title('Évolution de la Performance par Matière', fontsize=16, fontweight='bold')
plt.xlabel('Semaine', fontsize=12)
plt.ylabel('Score moyen (%)', fontsize=12)
plt.legend(loc='lower right', fontsize=11)
plt.grid(True, alpha=0.3)
plt.ylim(50, 90)

plt.savefig('evolution_matieres.png', dpi=300, bbox_inches='tight')
plt.show()
```

### Exemple 4 : Camembert (Pie Chart)

```python
import matplotlib.pyplot as plt

# Données
niveaux = ['CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6']
effectifs = [45, 52, 48, 50, 43, 47]
colors = ['#ff9999', '#66b3ff', '#99ff99', '#ffcc99', '#ff99cc', '#c2c2f0']

# Créer le camembert
plt.figure(figsize=(10, 8))
plt.pie(effectifs, labels=niveaux, colors=colors, autopct='%1.1f%%',
        startangle=90, explode=(0.1, 0, 0, 0, 0, 0))
plt.title('Répartition des Élèves par Niveau', fontsize=16, fontweight='bold')

plt.savefig('repartition_eleves.png', dpi=300, bbox_inches='tight')
plt.show()
```

## 📋 Checklist pour Rapports PFE

- [ ] Tous les graphiques en **300 DPI minimum**
- [ ] **Titres explicites** sur chaque graphique
- [ ] **Légendes** claires avec unités
- [ ] **Numérotation** des figures (Figure 1, Figure 2, etc.)
- [ ] **Cohérence** des couleurs dans tout le rapport
- [ ] **Axes étiquetés** avec noms et unités
- [ ] **Grilles** pour faciliter la lecture
- [ ] **Référence** à chaque figure dans le texte

## 🎨 Palette de Couleurs Recommandées

```python
# Couleurs professionnelles
couleurs_principales = {
    'bleu': '#3498db',
    'rouge': '#e74c3c',
    'vert': '#2ecc71',
    'orange': '#f39c12',
    'violet': '#9b59b6',
    'turquoise': '#1abc9c'
}

# Palette pour graphiques multiples
palette_6 = ['#3498db', '#e74c3c', '#2ecc71', '#f39c12', '#9b59b6', '#1abc9c']
```

## 📁 Fichiers Créés

| Fichier | Description |
|---------|-------------|
| `creer_diagrammes_rapport.py` | Script principal interactif |
| `generer-diagrammes.bat` | Lanceur Windows |
| `test_diagrammes.py` | Script de test des bibliothèques |
| `installer-graphviz.ps1` | Installation de Graphviz (optionnel) |
| `GUIDE_DIAGRAMMES_RAPPORT.md` | Guide complet d'utilisation |
| `README_DIAGRAMMES.md` | Ce fichier |

## 🎯 Cas d'Usage par Chapitre de Rapport

### Chapitre 1 : Introduction
- Graphiques statistiques du domaine
- Camemberts de répartition

### Chapitre 2 : État de l'Art
- Tableaux comparatifs
- Chronologies

### Chapitre 3 : Conception
- Diagrammes UML (avec PlantUML)
- Diagrammes d'architecture (nécessite Graphviz)

### Chapitre 4 : Réalisation
- Captures d'écran
- Diagrammes de flux (nécessite Graphviz)

### Chapitre 5 : Tests et Résultats
- **Graphiques de performance** ✅
- **Statistiques de tests** ✅
- **Comparaisons avant/après** ✅
- **Dashboards interactifs** ✅

## 💡 Conseils Pro

### 1. Haute Résolution
```python
plt.savefig('graphique.png', dpi=300, bbox_inches='tight')
```

### 2. Taille Appropriée
```python
plt.figure(figsize=(12, 8))  # Large pour rapport
```

### 3. Polices Lisibles
```python
plt.title('Titre', fontsize=16, fontweight='bold')
plt.xlabel('Axe X', fontsize=12)
plt.tick_params(labelsize=10)
```

### 4. Export Multiple Formats
```python
# Matplotlib
plt.savefig('graph.png', dpi=300)
plt.savefig('graph.pdf')  # Pour LaTeX

# Plotly
fig.write_html('graph.html')  # Interactif
fig.write_image('graph.png')  # Statique
```

## 🆘 Support

### Problème : "Module not found"
```bash
pip install matplotlib plotly seaborn
```

### Problème : Export PNG Plotly
```bash
pip install kaleido
pip install --upgrade plotly
```

### Problème : Graphviz
```bash
powershell .\installer-graphviz.ps1
```

## 🎓 Ressources

- **Matplotlib Gallery** : https://matplotlib.org/stable/gallery/
- **Plotly Examples** : https://plotly.com/python/
- **Seaborn Examples** : https://seaborn.pydata.org/examples/

---

**✨ Vous êtes prêt à créer des diagrammes professionnels pour votre rapport PFE !**

Pour commencer :
```bash
python creer_diagrammes_rapport.py
```



