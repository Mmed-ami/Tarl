# 📘 GUIDE : ASSEMBLER LE RAPPORT COMPLET EN UN SEUL FICHIER WORD

---

## 🎯 Objectif

Assembler automatiquement tous les chapitres du rapport de PFE dans **un seul document Word** prêt à imprimer ou à soumettre.

---

## ✅ MÉTHODE AUTOMATIQUE (RECOMMANDÉE)

### Étape 1 : Vérifier que Pandoc est installé

Pandoc a déjà été installé. Pour vérifier :

```powershell
& "C:\Users\Toshiba\AppData\Local\Pandoc\pandoc.exe" --version
```

### Étape 2 : Exécuter le script d'assemblage

1. Ouvrez **PowerShell** dans le dossier `rapport_pfe`
2. Exécutez :

```powershell
.\ASSEMBLER_RAPPORT_COMPLET.ps1
```

### Étape 3 : Résultat

Le script va :
- ✅ Vérifier que tous les fichiers sont présents
- ✅ Les assembler dans l'ordre correct
- ✅ Ajouter une page de garde
- ✅ Générer la table des matières automatique
- ✅ Numéroter les sections
- ✅ Créer le fichier : `RAPPORT_PFE_COMPLET_FINAL.docx`

**Durée** : ~10-15 secondes

---

## 📋 ORDRE D'ASSEMBLAGE

Le rapport sera assemblé dans cet ordre :

1. **Page de garde** (générée automatiquement)
2. **INTRODUCTION_GENERALE.md** (5-6 pages)
3. **CHAPITRE_1_CONTEXTE_PROBLEMATIQUE.md** (10-12 pages)
4. **CHAPITRE_2_ETAT_ART.md** (15-16 pages)
5. **CHAPITRE_3_CONCEPTION.md** (22-24 pages)
6. **CHAPITRE_4_REALISATION.md** (22-24 pages)
7. **CONCLUSION_GENERALE.md** (5-6 pages)
8. **BIBLIOGRAPHIE.md** (4 pages)

**Total** : ~95-105 pages

---

## 🛠️ MÉTHODE MANUELLE (Alternative)

Si le script ne fonctionne pas, voici la méthode manuelle :

### Option A : Concaténer puis Convertir

```powershell
# 1. Concaténer tous les fichiers
Get-Content INTRODUCTION_GENERALE.md, `
    CHAPITRE_1_CONTEXTE_PROBLEMATIQUE.md, `
    CHAPITRE_2_ETAT_ART.md, `
    CHAPITRE_3_CONCEPTION.md, `
    CHAPITRE_4_REALISATION.md, `
    CONCLUSION_GENERALE.md, `
    BIBLIOGRAPHIE.md | `
    Out-File -FilePath RAPPORT_COMPLET_TEMP.md -Encoding UTF8

# 2. Convertir en Word
& "C:\Users\Toshiba\AppData\Local\Pandoc\pandoc.exe" `
    RAPPORT_COMPLET_TEMP.md `
    -o RAPPORT_PFE_COMPLET.docx `
    --toc `
    --number-sections
```

### Option B : Copier-Coller dans Word

1. Ouvrez Microsoft Word
2. Créez un nouveau document
3. Pour chaque fichier `.docx` :
   - Ouvrez-le
   - Sélectionnez tout (Ctrl+A)
   - Copiez (Ctrl+C)
   - Collez dans le document principal (Ctrl+V)
   - Ajoutez un saut de page (Ctrl+Enter)
4. À la fin, insérez une **Table des matières automatique** :
   - Références → Table des matières → Automatique

---

## 🎨 PERSONNALISATION

### Après Génération du Document

Une fois le document Word créé, vous pouvez :

1. **Personnaliser la page de garde** :
   - Remplacez `[VOTRE NOM]` par votre nom
   - Ajoutez le logo de l'université
   - Ajoutez les noms des encadrants

2. **Ajuster la mise en forme** :
   - Police : Times New Roman 12pt (corps), 14pt (titres)
   - Interligne : 1.5
   - Marges : 2.5 cm

3. **Ajouter les éléments manquants** :
   - Dédicace (avant l'introduction)
   - Remerciements
   - Résumé/Abstract
   - Liste des figures
   - Liste des tableaux

4. **Numéroter les pages** :
   - Insertion → Numéro de page
   - Format : 1, 2, 3...
   - Position : Bas de page, centré

5. **Vérifier la table des matières** :
   - Clic droit sur la table → Mettre à jour
   - Choisir "Mettre à jour toute la table"

---

## 📊 FICHIERS GÉNÉRÉS

Après exécution du script :

| Fichier | Taille | Description |
|---------|--------|-------------|
| `RAPPORT_PFE_COMPLET_FINAL.docx` | ~150-200 Ko | **Document final assemblé** |
| `TEMP_RAPPORT_COMBINE.md` | - | Fichier temporaire (supprimé auto) |

---

## ⚠️ DÉPANNAGE

### Problème : "Le terme 'pandoc' n'est pas reconnu"

**Solution** : Utilisez le chemin complet :

```powershell
$pandocPath = "C:\Users\Toshiba\AppData\Local\Pandoc\pandoc.exe"
```

### Problème : "Impossible d'exécuter des scripts"

**Solution** : Autoriser l'exécution de scripts PowerShell :

```powershell
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned
```

Puis réessayez.

### Problème : Fichier manquant

**Solution** : Vérifiez que vous êtes dans le bon dossier :

```powershell
cd C:\Users\Toshiba\Desktop\STIDRAK\Plateforme_Tarl\rapport_pfe
```

---

## ✨ RÉSULTAT FINAL

Vous obtenez :

✅ **Un seul fichier Word** de ~100 pages  
✅ **Table des matières automatique** avec numéros de pages  
✅ **Sections numérotées** (1.1, 1.2, etc.)  
✅ **Formatage uniforme** pour tout le rapport  
✅ **Prêt à imprimer** ou soumettre  

---

## 📞 BESOIN D'AIDE ?

Si vous rencontrez des problèmes :

1. Vérifiez que tous les fichiers `.md` sont présents
2. Vérifiez que Pandoc est installé
3. Lisez les messages d'erreur
4. Essayez la méthode manuelle (Option B)

---

**Bonne chance pour votre soutenance ! 🎓**

---

