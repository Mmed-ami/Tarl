# 📊 Guide Complet - Création de Diagrammes pour Rapports

## 🎯 Vue d'ensemble

Ce guide vous permet de créer automatiquement des diagrammes professionnels pour vos rapports PFE.

## 📦 Bibliothèques installées

✅ **diagrams** - Diagrammes d'architecture système/cloud  
✅ **matplotlib** - Graphiques statistiques (barres, courbes, camemberts)  
✅ **seaborn** - Visualisations statistiques avancées  
✅ **plotly** - Graphiques interactifs HTML  
✅ **graphviz** - Diagrammes de flux et processus  
✅ **plantuml-markdown** - Diagrammes UML dans Markdown  

## 🚀 Utilisation

### Méthode 1 : Script interactif (Recommandé)

```bash
python creer_diagrammes_rapport.py
```

Ou double-cliquez sur : `generer-diagrammes.bat`

### Méthode 2 : Depuis votre code Python

```python
# Importer et utiliser directement
from creer_diagrammes_rapport import creer_graphiques_statistiques

creer_graphiques_statistiques()
```

## 📚 Types de diagrammes disponibles

### 1. 🏗️ Diagrammes d'Architecture

**Utilisation :**
```python
from diagrams import Diagram, Cluster
from diagrams.onprem.database import PostgreSQL
from diagrams.programming.framework import React, Spring

with Diagram("Mon Architecture", show=False):
    frontend = React("Frontend")
    backend = Spring("Backend")
    db = PostgreSQL("Database")
    
    frontend >> backend >> db
```

**Parfait pour :**
- Architecture système
- Infrastructure cloud
- Diagrammes de déploiement
- Composants techniques

**Format de sortie :** PNG

### 2. 📈 Graphiques Statistiques

**Utilisation :**
```python
import matplotlib.pyplot as plt

# Graphique en barres
niveaux = ['CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6']
scores = [65, 70, 75, 80, 85, 90]

plt.bar(niveaux, scores)
plt.title('Scores par Niveau')
plt.savefig('scores.png', dpi=300)
```

**Types disponibles :**
- Barres (verticales/horizontales)
- Courbes (lignes)
- Camemberts (pie charts)
- Histogrammes
- Nuages de points
- Boîtes à moustaches (box plots)

**Format de sortie :** PNG haute résolution (300 DPI)

### 3. 🔄 Diagrammes de Flux

**Utilisation :**
```python
import graphviz

dot = graphviz.Digraph(format='png')

dot.node('A', 'Début')
dot.node('B', 'Traitement')
dot.node('C', 'Fin')

dot.edge('A', 'B', label='Étape 1')
dot.edge('B', 'C', label='Étape 2')

dot.render('flux', cleanup=True)
```

**Parfait pour :**
- Processus métier
- Workflows
- Organigrammes
- Diagrammes de séquence simplifiés

**Format de sortie :** PNG

### 4. 📊 Graphiques Interactifs (Plotly)

**Utilisation :**
```python
import plotly.graph_objects as go

fig = go.Figure(data=go.Bar(x=['A', 'B', 'C'], y=[10, 20, 30]))
fig.write_html('graphique_interactif.html')
fig.write_image('graphique_statique.png')
```

**Avantages :**
- Interactif (zoom, pan, hover)
- Export HTML ou PNG
- Animations possibles
- Aspect professionnel

**Formats de sortie :** HTML (interactif) + PNG (statique)

### 5. 🎨 Diagrammes UML (PlantUML)

**Utilisation :**
```python
# Dans un fichier .md avec plantuml-markdown
```uml
@startuml
class Eleve {
  +id: Long
  +nom: String
  +niveau: String
}

class Test {
  +id: Long
  +type: String
}

Eleve "1" -- "*" Test
@enduml
```

**Types UML :**
- Diagrammes de classes
- Diagrammes de séquence
- Diagrammes d'activité
- Diagrammes de cas d'utilisation

## 💡 Exemples pratiques pour votre rapport PFE

### Exemple 1 : Statistiques de réussite

```python
import matplotlib.pyplot as plt

matieres = ['Français', 'Arabe', 'Mathématiques']
taux_reussite = [78.5, 82.3, 75.8]

plt.figure(figsize=(10, 6))
bars = plt.bar(matieres, taux_reussite, color=['#e74c3c', '#2ecc71', '#f39c12'])
plt.title('Taux de Réussite par Matière', fontsize=16, fontweight='bold')
plt.ylabel('Taux de réussite (%)')
plt.ylim(0, 100)
plt.grid(axis='y', alpha=0.3)

# Ajouter les valeurs sur les barres
for bar in bars:
    height = bar.get_height()
    plt.text(bar.get_x() + bar.get_width()/2., height,
             f'{height:.1f}%', ha='center', va='bottom')

plt.savefig('taux_reussite.png', dpi=300, bbox_inches='tight')
```

### Exemple 2 : Évolution de la performance

```python
import matplotlib.pyplot as plt
import numpy as np

semaines = np.arange(1, 13)
performance_avant = [55, 56, 58, 60, 62, 64, 65, 66, 68, 69, 70, 71]
performance_apres = [55, 59, 63, 67, 71, 74, 77, 79, 81, 83, 85, 87]

plt.figure(figsize=(12, 6))
plt.plot(semaines, performance_avant, marker='o', label='Sans TARL', linewidth=2)
plt.plot(semaines, performance_apres, marker='s', label='Avec TARL', linewidth=2)
plt.title('Impact de la Méthode TARL sur la Performance', fontsize=16)
plt.xlabel('Semaines')
plt.ylabel('Score moyen (%)')
plt.legend()
plt.grid(True, alpha=0.3)
plt.savefig('impact_tarl.png', dpi=300, bbox_inches='tight')
```

### Exemple 3 : Architecture système

```python
from diagrams import Diagram, Cluster, Edge
from diagrams.onprem.client import Users
from diagrams.onprem.database import PostgreSQL
from diagrams.programming.framework import React, Spring

with Diagram("Architecture Plateforme TARL", 
             filename="architecture",
             show=False,
             direction="TB"):
    
    users = Users("Utilisateurs")
    
    with Cluster("Couche Présentation"):
        frontend = React("Interface Web\nReact")
    
    with Cluster("Couche Métier"):
        api = Spring("API REST\nSpring Boot")
        ai = Spring("Service IA\nRecommandations")
    
    with Cluster("Couche Données"):
        db_main = PostgreSQL("BD Principale")
        db_tarl = PostgreSQL("BD Évaluations")
    
    users >> frontend >> api
    api >> [db_main, db_tarl]
    api >> ai
```

## 🎨 Conseils de présentation pour rapports

### 1. Résolution et qualité
```python
plt.savefig('mon_graphique.png', 
            dpi=300,              # Haute résolution
            bbox_inches='tight',  # Pas de bordures blanches
            transparent=False)     # Fond blanc
```

### 2. Taille des figures
```python
plt.figure(figsize=(12, 8))  # Largeur, Hauteur en pouces
```

### 3. Polices et titres
```python
plt.title('Mon Titre', fontsize=16, fontweight='bold')
plt.xlabel('Axe X', fontsize=12)
plt.ylabel('Axe Y', fontsize=12)
plt.tick_params(labelsize=10)
```

### 4. Couleurs professionnelles
```python
# Palette cohérente
couleurs = ['#3498db', '#e74c3c', '#2ecc71', '#f39c12', '#9b59b6']
```

### 5. Grilles et légendes
```python
plt.grid(True, alpha=0.3, linestyle='--')
plt.legend(loc='best', fontsize=10)
```

## 📥 Intégration dans Word

1. **Générez vos diagrammes** avec ce script
2. **Fichiers créés** :
   - `architecture_systeme.png`
   - `statistiques_rapport.png`
   - `flux_processus_tarl.png`
   - `dashboard_interactif.html` / `.png`

3. **Dans Word** :
   - `Insertion` → `Images` → Sélectionner le fichier PNG
   - Clic droit sur l'image → `Insérer une légende`
   - Format : "Figure X : Description du diagramme"

4. **Numérotation automatique** :
   - `Références` → `Insérer une légende` → `Figure`

## 🔧 Personnalisation avancée

### Modifier les données du script

Éditez `creer_diagrammes_rapport.py` et changez les valeurs dans les fonctions :

```python
# Exemple : Modifier les niveaux
niveaux = ['CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6']
nombre_eleves = [45, 52, 48, 50, 43, 47]  # ← Vos données ici
```

### Créer vos propres diagrammes

Copiez les fonctions existantes et adaptez-les :

```python
def mon_diagramme_personnalise():
    import matplotlib.pyplot as plt
    
    # Votre code ici
    mes_donnees = [10, 20, 30, 40]
    
    plt.bar(range(len(mes_donnees)), mes_donnees)
    plt.savefig('mon_diagramme.png', dpi=300)
```

## ⚠️ Résolution de problèmes

### Erreur "Graphviz not found"

**Solution :** Installer Graphviz système
```bash
# Windows - avec Chocolatey
choco install graphviz

# Ou télécharger : https://graphviz.org/download/
```

Après installation, ajouter à PATH :
`C:\Program Files\Graphviz\bin`

### Erreur "kaleido not found" (Plotly PNG)

**Solution :**
```bash
pip install kaleido
```

### Diagrammes architecture ne s'affichent pas

**Vérifier :**
```bash
dot -V
```

Si erreur → Réinstaller Graphviz et redémarrer le terminal

## 📖 Ressources supplémentaires

- **Matplotlib** : https://matplotlib.org/stable/gallery/
- **Plotly** : https://plotly.com/python/
- **Diagrams** : https://diagrams.mingrammer.com/
- **Graphviz** : https://graphviz.org/gallery/
- **PlantUML** : https://plantuml.com/

## 🎯 Checklist pour vos rapports

- [ ] Tous les diagrammes en haute résolution (300 DPI)
- [ ] Légendes claires et numérotées (Figure 1, Figure 2, etc.)
- [ ] Couleurs cohérentes dans tout le rapport
- [ ] Titres explicites pour chaque graphique
- [ ] Axes bien étiquetés avec unités
- [ ] Sources des données mentionnées
- [ ] Graphiques référencés dans le texte

## 🎨 Exemples de combinaisons pour PFE

### Chapitre 1 : Introduction
- Diagramme de contexte (Graphviz)
- Statistiques du domaine (Matplotlib)

### Chapitre 2 : État de l'art
- Tableaux comparatifs (Matplotlib)
- Chronologie (Plotly)

### Chapitre 3 : Conception
- Diagrammes UML (PlantUML)
- Architecture système (Diagrams)

### Chapitre 4 : Réalisation
- Captures d'écran avec annotations
- Diagrammes de flux (Graphviz)

### Chapitre 5 : Tests et déploiement
- Graphiques de performance (Matplotlib/Plotly)
- Résultats statistiques (Seaborn)

---

**Bon courage pour votre rapport PFE ! 🎓**



