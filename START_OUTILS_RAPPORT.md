# 🚀 Outils pour Rapports PFE - START HERE

## ⚡ Démarrage en 30 Secondes

### Créer des Graphiques
```bash
python exemple_graphique_simple.py
```
✅ Crée 5 graphiques professionnels PNG

### Convertir Markdown → Word
```bash
python convert_md_to_word.py mon_fichier.md
```
✅ Crée un fichier .docx

---

## 📖 Vous cherchez quoi ?

### "Je veux créer des graphiques pour mon rapport"
👉 Lire : **`DEMARRAGE_RAPIDE_DIAGRAMMES.md`**  
👉 Lancer : `python exemple_graphique_simple.py`

### "Je veux convertir mes fichiers MD en Word"
👉 Lire : **`GUIDE_CONVERSION_MD_WORD.md`**  
👉 Lancer : `python convert_md_to_word.py`

### "Je veux tout comprendre"
👉 Lire : **`INDEX_OUTILS_RAPPORT.md`** (Table des matières complète)  
👉 Puis : **`RESUME_OUTILS_INSTALLES.md`** (Vue d'ensemble)

---

## 📁 Fichiers Importants

| Fichier | Pour Qui | Contenu |
|---------|----------|---------|
| **`INDEX_OUTILS_RAPPORT.md`** | 🌟 Tous | Table des matières complète |
| **`DEMARRAGE_RAPIDE_DIAGRAMMES.md`** | Débutants | Guide rapide diagrammes |
| **`RESUME_OUTILS_INSTALLES.md`** | Vue d'ensemble | Ce qui est installé |
| **`GUIDE_DIAGRAMMES_RAPPORT.md`** | Apprentissage | Guide complet avec exemples |
| **`GUIDE_CONVERSION_MD_WORD.md`** | Conversion | Guide MD → Word |

---

## 🎯 Scripts à Lancer

### Windows (Double-clic)
- `creer-exemples-graphiques.bat` → Créer 5 exemples
- `generer-diagrammes.bat` → Menu interactif
- `convert-md-to-word.bat` → Convertir MD

### Ligne de commande
```bash
# Exemples de graphiques
python exemple_graphique_simple.py

# Générateur interactif
python creer_diagrammes_rapport.py

# Conversion MD → Word
python convert_md_to_word.py
```

---

## ✅ Ce qui est installé et fonctionnel

- ✅ **Matplotlib** - Graphiques statistiques
- ✅ **Plotly** - Graphiques interactifs  
- ✅ **Seaborn** - Visualisations avancées
- ✅ **pypandoc + pandoc** - Conversion MD → Word
- ✅ **Kaleido** - Export PNG Plotly
- ✅ **PlantUML** - Diagrammes UML
- ⏳ **Graphviz** - Optionnel (diagrammes architecture/flux)

---

## 🎨 Types de Graphiques Disponibles

**Immédiatement disponibles :**
- 📊 Barres (verticales/horizontales)
- 📈 Courbes (évolution, tendances)
- 🥧 Camemberts (répartition)
- 📉 Histogrammes
- 🎯 Scatter plots
- 📦 Box plots
- 🌐 Graphiques interactifs (HTML)

**Avec Graphviz (optionnel) :**
- 🏗️ Diagrammes d'architecture
- 🔄 Diagrammes de flux
- 📐 Organigrammes

---

## 💡 Exemples de Code

### Graphique Simple
```python
import matplotlib.pyplot as plt

plt.bar(['CE1', 'CE2', 'CE3'], [65, 70, 75])
plt.title('Scores par Niveau')
plt.savefig('scores.png', dpi=300)
```

### Graphique Interactif
```python
import plotly.graph_objects as go

fig = go.Figure(data=go.Bar(x=['A', 'B', 'C'], y=[10, 20, 15]))
fig.write_html('graph.html')
fig.write_image('graph.png')
```

### Conversion MD → Word
```python
import pypandoc

pypandoc.convert_file('rapport.md', 'docx', outputfile='rapport.docx')
```

---

## 🆘 Aide Rapide

| Problème | Solution |
|----------|----------|
| Module introuvable | `pip install matplotlib plotly pypandoc` |
| Graphviz manquant | `powershell .\installer-graphviz.ps1` |
| Besoin d'aide | Lire `INDEX_OUTILS_RAPPORT.md` |

---

## 📚 Documentation Complète

1. **`INDEX_OUTILS_RAPPORT.md`** ← **START HERE** (Table des matières)
2. `RESUME_OUTILS_INSTALLES.md` ← Vue d'ensemble
3. `DEMARRAGE_RAPIDE_DIAGRAMMES.md` ← Quick start
4. `GUIDE_DIAGRAMMES_RAPPORT.md` ← Guide détaillé
5. `GUIDE_CONVERSION_MD_WORD.md` ← Conversion MD

---

## ⚡ Actions Rapides

```bash
# Créer des exemples maintenant
python exemple_graphique_simple.py

# Ou utiliser le générateur
python creer_diagrammes_rapport.py

# Ou convertir en Word
python convert_md_to_word.py fichier.md
```

---

## 🎯 Prochaine Étape

**Recommandation :**
1. Lancez `python exemple_graphique_simple.py`
2. Regardez les PNG créés
3. Lisez `DEMARRAGE_RAPIDE_DIAGRAMMES.md`
4. Personnalisez selon vos besoins

**Navigation :**
- **Vue d'ensemble** → `INDEX_OUTILS_RAPPORT.md`
- **Démarrer vite** → `DEMARRAGE_RAPIDE_DIAGRAMMES.md`
- **Tout savoir** → `GUIDE_DIAGRAMMES_RAPPORT.md`

---

✨ **Vous êtes prêt à créer des rapports professionnels !**



