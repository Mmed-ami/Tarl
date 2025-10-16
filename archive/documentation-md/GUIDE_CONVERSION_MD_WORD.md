# Guide de Conversion Markdown → Word

## Installation

Les outils nécessaires sont déjà installés :
- ✅ `pypandoc` (installé)
- ⏳ `pandoc` (s'installera automatiquement au premier usage)

## Utilisation

### Méthode 1 : Via le script Python (recommandé)

**Mode interactif :**
```bash
python convert_md_to_word.py
```
Puis suivez les instructions à l'écran.

**Convertir un fichier spécifique :**
```bash
python convert_md_to_word.py fichier.md
```

**Convertir avec un nom personnalisé :**
```bash
python convert_md_to_word.py fichier.md sortie.docx
```

### Méthode 2 : Via le fichier .bat (Windows)

Double-cliquez sur `convert-md-to-word.bat` et suivez les instructions.

### Méthode 3 : Utilisation directe en Python

```python
import pypandoc

# Convertir un fichier
pypandoc.convert_file('fichier.md', 'docx', outputfile='sortie.docx')
```

## Exemples d'utilisation

### Convertir un rapport spécifique
```bash
python convert_md_to_word.py RAPPORT_FINAL_COMPLET.md
```

### Convertir tous les rapports
```bash
python convert_md_to_word.py
# Puis choisir l'option 2
```

## Fonctionnalités

- ✅ Conversion Markdown → Word
- ✅ Préservation du formatage (titres, listes, tableaux, etc.)
- ✅ Support des images
- ✅ Support des tableaux
- ✅ Support du code formaté
- ✅ Conversion en batch (plusieurs fichiers)

## Options avancées

### Utiliser un modèle Word personnalisé

Si vous avez un fichier `reference.docx` dans le même dossier, il sera utilisé comme modèle pour définir les styles (polices, couleurs, marges, etc.).

### Depuis la ligne de commande

```bash
# Avec pypandoc directement
python -c "import pypandoc; pypandoc.convert_file('input.md', 'docx', outputfile='output.docx')"
```

## Dépannage

### Erreur "Pandoc not found"
Le script installera automatiquement pandoc au premier lancement.

### Erreur de conversion
Vérifiez que votre fichier .md est valide et bien formaté.

### Installation manuelle de pandoc (si nécessaire)
```bash
# Via chocolatey
choco install pandoc

# Ou téléchargez depuis : https://pandoc.org/installing.html
```

## Fichiers créés

- `convert_md_to_word.py` : Script principal
- `convert-md-to-word.bat` : Lanceur Windows
- `GUIDE_CONVERSION_MD_WORD.md` : Ce guide

## Notes

- Les fichiers .docx générés seront créés dans le même dossier que les fichiers .md sources
- Le formatage Markdown sera converti en formatage Word équivalent
- Les images référencées dans le Markdown doivent exister dans les chemins spécifiés

