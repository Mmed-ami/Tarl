#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
Exemple simple de création de graphiques pour rapport PFE
Ce script crée plusieurs graphiques d'exemple prêts à utiliser
"""

import matplotlib.pyplot as plt
import numpy as np

print("=" * 70)
print("   📊 CRÉATION DE GRAPHIQUES D'EXEMPLE")
print("=" * 70)
print()

# 1. Graphique en barres - Résultats par niveau
print("1️⃣  Création du graphique en barres...")

plt.figure(figsize=(10, 6))
niveaux = ['CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6']
scores = [65, 70, 75, 78, 82, 85]

bars = plt.bar(niveaux, scores, color='#3498db', edgecolor='black', alpha=0.7)
plt.title('Scores Moyens par Niveau TARL', fontsize=16, fontweight='bold')
plt.xlabel('Niveau', fontsize=12)
plt.ylabel('Score Moyen (%)', fontsize=12)
plt.ylim(0, 100)
plt.grid(axis='y', alpha=0.3, linestyle='--')

# Ajouter les valeurs sur les barres
for bar in bars:
    height = bar.get_height()
    plt.text(bar.get_x() + bar.get_width()/2., height + 1,
             f'{height}%', ha='center', va='bottom', fontweight='bold')

plt.tight_layout()
plt.savefig('exemple_barres.png', dpi=300, bbox_inches='tight')
plt.close()
print("   ✅ exemple_barres.png créé")

# 2. Graphique en courbes - Évolution de la performance
print("2️⃣  Création du graphique en courbes...")

plt.figure(figsize=(12, 6))
semaines = np.arange(1, 13)
performance_avant = [55, 56, 58, 60, 62, 64, 65, 66, 68, 69, 70, 71]
performance_apres = [55, 59, 63, 67, 71, 74, 77, 79, 81, 83, 85, 87]

plt.plot(semaines, performance_avant, marker='o', label='Sans méthode TARL', 
         linewidth=2.5, markersize=8, color='#e74c3c')
plt.plot(semaines, performance_apres, marker='s', label='Avec méthode TARL', 
         linewidth=2.5, markersize=8, color='#2ecc71')

plt.title('Impact de la Méthode TARL sur la Performance des Élèves', 
          fontsize=16, fontweight='bold')
plt.xlabel('Semaines', fontsize=12)
plt.ylabel('Score Moyen (%)', fontsize=12)
plt.legend(loc='upper left', fontsize=11, frameon=True, shadow=True)
plt.grid(True, alpha=0.3, linestyle='--')
plt.ylim(50, 90)

plt.tight_layout()
plt.savefig('exemple_evolution.png', dpi=300, bbox_inches='tight')
plt.close()
print("   ✅ exemple_evolution.png créé")

# 3. Camembert - Répartition des élèves
print("3️⃣  Création du camembert...")

plt.figure(figsize=(10, 8))
effectifs = [45, 52, 48, 50, 43, 47]
colors = ['#ff9999', '#66b3ff', '#99ff99', '#ffcc99', '#ff99cc', '#c2c2f0']
explode = (0.1, 0, 0, 0, 0, 0)

plt.pie(effectifs, labels=niveaux, colors=colors, autopct='%1.1f%%',
        startangle=90, explode=explode, shadow=True,
        textprops={'fontsize': 11, 'fontweight': 'bold'})

plt.title('Répartition des Élèves par Niveau', fontsize=16, fontweight='bold', pad=20)
plt.tight_layout()
plt.savefig('exemple_repartition.png', dpi=300, bbox_inches='tight')
plt.close()
print("   ✅ exemple_repartition.png créé")

# 4. Graphique multiple - Comparaison par matière
print("4️⃣  Création du graphique comparatif...")

plt.figure(figsize=(14, 7))
semaines = np.arange(1, 13)
maths = [60, 63, 66, 69, 72, 75, 77, 79, 81, 83, 84, 86]
francais = [55, 58, 61, 64, 67, 70, 72, 74, 76, 78, 80, 82]
arabe = [58, 61, 64, 67, 70, 73, 75, 77, 79, 81, 83, 85]

plt.plot(semaines, maths, marker='o', label='Mathématiques', 
         linewidth=2.5, markersize=8, color='#f39c12')
plt.plot(semaines, francais, marker='s', label='Français', 
         linewidth=2.5, markersize=8, color='#e74c3c')
plt.plot(semaines, arabe, marker='^', label='Arabe', 
         linewidth=2.5, markersize=8, color='#2ecc71')

plt.title('Évolution de la Performance par Matière', fontsize=16, fontweight='bold')
plt.xlabel('Semaine', fontsize=12)
plt.ylabel('Score Moyen (%)', fontsize=12)
plt.legend(loc='lower right', fontsize=11, frameon=True, shadow=True)
plt.grid(True, alpha=0.3, linestyle='--')
plt.ylim(50, 90)

plt.tight_layout()
plt.savefig('exemple_matieres.png', dpi=300, bbox_inches='tight')
plt.close()
print("   ✅ exemple_matieres.png créé")

# 5. Graphique en barres horizontales - Taux de réussite
print("5️⃣  Création du graphique horizontal...")

plt.figure(figsize=(10, 6))
matieres = ['Français\nLecture', 'Français\nÉcriture', 'Arabe\nLecture', 
            'Arabe\nÉcriture', 'Mathématiques\nNombres', 'Mathématiques\nOpérations']
taux = [78, 75, 82, 80, 77, 73]
colors_bar = ['#e74c3c', '#c0392b', '#2ecc71', '#27ae60', '#f39c12', '#e67e22']

y_pos = np.arange(len(matieres))
plt.barh(y_pos, taux, color=colors_bar, edgecolor='black', alpha=0.7)
plt.yticks(y_pos, matieres, fontsize=10)
plt.xlabel('Taux de Réussite (%)', fontsize=12)
plt.title('Taux de Réussite par Compétence', fontsize=16, fontweight='bold')
plt.grid(axis='x', alpha=0.3, linestyle='--')
plt.xlim(0, 100)

# Ajouter les valeurs
for i, v in enumerate(taux):
    plt.text(v + 1, i, f'{v}%', va='center', fontweight='bold')

plt.tight_layout()
plt.savefig('exemple_competences.png', dpi=300, bbox_inches='tight')
plt.close()
print("   ✅ exemple_competences.png créé")

print()
print("=" * 70)
print("   ✅ TOUS LES GRAPHIQUES ONT ÉTÉ CRÉÉS AVEC SUCCÈS !")
print("=" * 70)
print()
print("📁 Fichiers créés (haute résolution 300 DPI) :")
print("   • exemple_barres.png")
print("   • exemple_evolution.png")
print("   • exemple_repartition.png")
print("   • exemple_matieres.png")
print("   • exemple_competences.png")
print()
print("💡 Ces graphiques sont prêts à être insérés dans Word !")
print("   Insertion → Images → Sélectionnez le fichier")
print()
print("🎨 Pour personnaliser, éditez : exemple_graphique_simple.py")
print("=" * 70)



