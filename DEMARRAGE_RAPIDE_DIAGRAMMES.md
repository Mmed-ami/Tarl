# 🚀 Démarrage Rapide - Diagrammes pour Rapport

## ✅ Installation Terminée !

Tous les outils Python pour créer des diagrammes sont installés et fonctionnels.

## 🎯 Pour Créer des Diagrammes MAINTENANT

### Option 1 : Menu Interactif (Plus Facile)

Double-cliquez sur :
```
generer-diagrammes.bat
```

Ou dans le terminal :
```bash
python creer_diagrammes_rapport.py
```

### Option 2 : Code Python Direct

Créez un fichier `mes_graphiques.py` :

```python
import matplotlib.pyplot as plt

# Vos données
niveaux = ['CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6']
scores = [65, 70, 75, 78, 82, 85]

# Créer le graphique
plt.figure(figsize=(10, 6))
plt.bar(niveaux, scores, color='#3498db')
plt.title('Scores par Niveau', fontsize=16, fontweight='bold')
plt.xlabel('Niveau')
plt.ylabel('Score (%)')
plt.grid(axis='y', alpha=0.3)

# Sauvegarder
plt.savefig('mon_graphique.png', dpi=300, bbox_inches='tight')
print("✅ Graphique créé : mon_graphique.png")
```

Exécutez :
```bash
python mes_graphiques.py
```

## 📊 Types de Diagrammes Disponibles

### ✅ IMMÉDIATEMENT (sans installation supplémentaire)

1. **Graphiques Statistiques** (Matplotlib)
   - Barres, courbes, camemberts
   - Histogrammes, scatter plots
   - Export PNG haute résolution

2. **Graphiques Interactifs** (Plotly)
   - Dashboards dynamiques
   - Export HTML + PNG
   - Zoom, pan, hover

### ⏳ AVEC INSTALLATION SUPPLÉMENTAIRE

3. **Diagrammes d'Architecture** (Diagrams + Graphviz)
   - Nécessite : `powershell .\installer-graphviz.ps1`

4. **Diagrammes de Flux** (Graphviz)
   - Nécessite : `powershell .\installer-graphviz.ps1`

## 💡 Exemples Rapides

### Graphique en Barres
```python
import matplotlib.pyplot as plt

plt.bar(['A', 'B', 'C'], [10, 20, 15])
plt.title('Mon Graphique')
plt.savefig('barres.png', dpi=300)
```

### Graphique en Courbes
```python
import matplotlib.pyplot as plt

plt.plot([1, 2, 3, 4], [10, 20, 25, 30], marker='o')
plt.title('Évolution')
plt.savefig('courbe.png', dpi=300)
```

### Camembert
```python
import matplotlib.pyplot as plt

plt.pie([30, 40, 30], labels=['A', 'B', 'C'], autopct='%1.1f%%')
plt.title('Répartition')
plt.savefig('camembert.png', dpi=300)
```

### Graphique Interactif
```python
import plotly.graph_objects as go

fig = go.Figure(data=go.Bar(x=['X', 'Y', 'Z'], y=[5, 10, 7]))
fig.write_html('interactif.html')
fig.write_image('interactif.png')
```

## 📖 Documentation Complète

- **Guide complet** : `GUIDE_DIAGRAMMES_RAPPORT.md`
- **README** : `README_DIAGRAMMES.md`

## 🎯 Pour Votre Rapport PFE

1. **Générez vos diagrammes** :
   ```bash
   python creer_diagrammes_rapport.py
   ```

2. **Fichiers créés** : Vérifiez les fichiers `.png` générés

3. **Dans Word** :
   - Insertion → Images
   - Sélectionnez votre `.png`
   - Ajoutez une légende

## ✨ Prêt à Commencer !

```bash
# Lancez le générateur
python creer_diagrammes_rapport.py

# Ou créez votre propre script
code mes_graphiques.py
```

---

**Questions ?** Consultez `GUIDE_DIAGRAMMES_RAPPORT.md`



