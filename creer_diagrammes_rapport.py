#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
Générateur de diagrammes pour rapports PFE
Supporte : Architecture, UML, Graphiques statistiques, Flux de données
"""

import os
import sys

def menu_principal():
    """Affiche le menu principal"""
    print("=" * 70)
    print("   📊 GÉNÉRATEUR DE DIAGRAMMES POUR RAPPORTS")
    print("=" * 70)
    print("\n🎯 Types de diagrammes disponibles:\n")
    print("1. 🏗️  Diagramme d'Architecture (Infrastructure/Cloud)")
    print("2. 📈 Graphiques Statistiques (Barres, Courbes, Camemberts)")
    print("3. 🔄 Diagramme de Flux (Processus/Workflow)")
    print("4. 📊 Graphiques Interactifs (Plotly)")
    print("5. 🎨 Tous les exemples (Génère tous les diagrammes)")
    print("6. 📖 Guide d'utilisation")
    print("0. ❌ Quitter")
    print("\n" + "=" * 70)

def creer_diagramme_architecture():
    """Crée un diagramme d'architecture système"""
    try:
        from diagrams import Diagram, Cluster, Edge
        from diagrams.onprem.client import Users
        from diagrams.onprem.database import PostgreSQL
        from diagrams.programming.framework import React, Spring
        from diagrams.onprem.network import Nginx
        
        print("\n🏗️  Création du diagramme d'architecture...")
        
        with Diagram("Architecture Plateforme TARL", 
                     filename="architecture_systeme",
                     show=False,
                     direction="LR"):
            
            utilisateurs = Users("Utilisateurs\n(Élèves/Profs)")
            
            with Cluster("Frontend"):
                frontend = React("React App")
            
            with Cluster("Backend"):
                api = Spring("Spring Boot\nAPI")
                ai_service = Spring("AI Service")
            
            with Cluster("Base de Données"):
                db_main = PostgreSQL("DB Principale")
                db_tarl = PostgreSQL("DB TARL\nAssessments")
            
            # Connexions
            utilisateurs >> Edge(label="HTTPS") >> frontend
            frontend >> Edge(label="REST API") >> api
            api >> Edge(label="SQL") >> db_main
            api >> Edge(label="SQL") >> db_tarl
            api >> Edge(label="Recommandations") >> ai_service
        
        print("✅ Diagramme créé : architecture_systeme.png")
        return True
        
    except Exception as e:
        print(f"❌ Erreur : {e}")
        print("💡 Astuce : Graphviz doit être installé sur le système")
        return False

def creer_graphiques_statistiques():
    """Crée des graphiques statistiques pour le rapport"""
    try:
        import matplotlib.pyplot as plt
        import numpy as np
        
        print("\n📈 Création des graphiques statistiques...")
        
        # 1. Graphique en barres - Résultats par niveau
        fig, axes = plt.subplots(2, 2, figsize=(14, 10))
        fig.suptitle('Statistiques Plateforme TARL', fontsize=16, fontweight='bold')
        
        # Graphique 1: Répartition des élèves par niveau
        niveaux = ['CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6']
        nombre_eleves = [45, 52, 48, 50, 43, 47]
        
        axes[0, 0].bar(niveaux, nombre_eleves, color='#3498db', alpha=0.7, edgecolor='black')
        axes[0, 0].set_title('Répartition des Élèves par Niveau', fontweight='bold')
        axes[0, 0].set_xlabel('Niveau')
        axes[0, 0].set_ylabel('Nombre d\'élèves')
        axes[0, 0].grid(axis='y', alpha=0.3)
        
        # Graphique 2: Taux de réussite par matière
        matieres = ['Français', 'Arabe', 'Maths']
        taux_reussite = [78, 82, 75]
        colors = ['#e74c3c', '#2ecc71', '#f39c12']
        
        axes[0, 1].barh(matieres, taux_reussite, color=colors, alpha=0.7, edgecolor='black')
        axes[0, 1].set_title('Taux de Réussite par Matière (%)', fontweight='bold')
        axes[0, 1].set_xlabel('Taux de réussite (%)')
        axes[0, 1].grid(axis='x', alpha=0.3)
        axes[0, 1].set_xlim(0, 100)
        
        # Graphique 3: Évolution de la performance
        semaines = np.arange(1, 13)
        performance = [55, 58, 62, 65, 68, 70, 73, 75, 77, 79, 81, 83]
        
        axes[1, 0].plot(semaines, performance, marker='o', linewidth=2, 
                        color='#9b59b6', markersize=8, label='Performance moyenne')
        axes[1, 0].fill_between(semaines, performance, alpha=0.3, color='#9b59b6')
        axes[1, 0].set_title('Évolution de la Performance (12 semaines)', fontweight='bold')
        axes[1, 0].set_xlabel('Semaine')
        axes[1, 0].set_ylabel('Score moyen (%)')
        axes[1, 0].grid(True, alpha=0.3)
        axes[1, 0].legend()
        
        # Graphique 4: Camembert - Distribution des niveaux
        sizes = nombre_eleves
        explode = (0.1, 0, 0, 0, 0, 0)
        colors_pie = ['#ff9999', '#66b3ff', '#99ff99', '#ffcc99', '#ff99cc', '#c2c2f0']
        
        axes[1, 1].pie(sizes, explode=explode, labels=niveaux, colors=colors_pie,
                       autopct='%1.1f%%', shadow=True, startangle=90)
        axes[1, 1].set_title('Distribution des Élèves par Niveau', fontweight='bold')
        
        plt.tight_layout()
        plt.savefig('statistiques_rapport.png', dpi=300, bbox_inches='tight')
        plt.close()
        
        print("✅ Graphiques créés : statistiques_rapport.png")
        return True
        
    except Exception as e:
        print(f"❌ Erreur : {e}")
        return False

def creer_diagramme_flux():
    """Crée un diagramme de flux de processus"""
    try:
        import graphviz
        
        print("\n🔄 Création du diagramme de flux...")
        
        # Diagramme 1: Processus d'évaluation TARL
        dot = graphviz.Digraph(comment='Processus Évaluation TARL',
                               format='png',
                               graph_attr={'rankdir': 'TB', 'bgcolor': 'white'},
                               node_attr={'style': 'filled', 'shape': 'box', 'fontname': 'Arial'})
        
        # Nœuds
        dot.node('A', 'Connexion Élève', fillcolor='lightblue')
        dot.node('B', 'Sélection Matière\n(Français/Arabe/Maths)', fillcolor='lightgreen')
        dot.node('C', 'Test de Positionnement', fillcolor='lightyellow')
        dot.node('D', 'Évaluation Niveau', fillcolor='lightcoral')
        dot.node('E', 'Parcours Personnalisé', fillcolor='lightpink')
        dot.node('F', 'Exercices Adaptés', fillcolor='lavender')
        dot.node('G', 'Suivi Performance', fillcolor='lightcyan')
        
        # Connexions
        dot.edge('A', 'B', label='Authentification')
        dot.edge('B', 'C', label='Démarrage')
        dot.edge('C', 'D', label='Résultats')
        dot.edge('D', 'E', label='Recommandation AI')
        dot.edge('E', 'F', label='Génération')
        dot.edge('F', 'G', label='Progression')
        dot.edge('G', 'F', label='Adaptation', style='dashed')
        
        dot.render('flux_processus_tarl', cleanup=True)
        
        print("✅ Diagramme créé : flux_processus_tarl.png")
        return True
        
    except Exception as e:
        print(f"❌ Erreur : {e}")
        return False

def creer_graphiques_interactifs():
    """Crée des graphiques interactifs avec Plotly"""
    try:
        import plotly.graph_objects as go
        from plotly.subplots import make_subplots
        
        print("\n📊 Création des graphiques interactifs...")
        
        # Créer des sous-graphiques
        fig = make_subplots(
            rows=2, cols=2,
            subplot_titles=('Performance par Niveau', 'Taux de Complétion',
                          'Temps Moyen par Exercice', 'Progression Hebdomadaire'),
            specs=[[{'type': 'bar'}, {'type': 'scatter'}],
                   [{'type': 'box'}, {'type': 'scatter'}]]
        )
        
        # Graphique 1: Barres - Performance par niveau
        niveaux = ['CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6']
        scores = [65, 68, 72, 75, 78, 82]
        
        fig.add_trace(
            go.Bar(x=niveaux, y=scores, name='Score Moyen',
                   marker_color='rgb(55, 83, 109)'),
            row=1, col=1
        )
        
        # Graphique 2: Ligne - Taux de complétion
        semaines = list(range(1, 13))
        taux = [45, 52, 58, 64, 69, 73, 76, 79, 82, 84, 86, 88]
        
        fig.add_trace(
            go.Scatter(x=semaines, y=taux, name='Complétion %',
                      mode='lines+markers', line=dict(color='rgb(26, 118, 255)')),
            row=1, col=2
        )
        
        # Graphique 3: Box plot - Distribution temps par exercice
        import numpy as np
        temps_ce1 = np.random.normal(8, 2, 100)
        temps_ce6 = np.random.normal(5, 1, 100)
        
        fig.add_trace(go.Box(y=temps_ce1, name='CE1', marker_color='lightblue'), row=2, col=1)
        fig.add_trace(go.Box(y=temps_ce6, name='CE6', marker_color='lightgreen'), row=2, col=1)
        
        # Graphique 4: Progression
        maths = [60, 63, 66, 69, 72, 75, 77, 79, 81, 83, 84, 86]
        francais = [55, 58, 61, 64, 67, 70, 72, 74, 76, 78, 80, 82]
        
        fig.add_trace(
            go.Scatter(x=semaines, y=maths, name='Maths',
                      mode='lines+markers', line=dict(color='orange')),
            row=2, col=2
        )
        fig.add_trace(
            go.Scatter(x=semaines, y=francais, name='Français',
                      mode='lines+markers', line=dict(color='red')),
            row=2, col=2
        )
        
        # Mise à jour du layout
        fig.update_layout(height=800, width=1200, 
                         title_text="Dashboard Analytique - Plateforme TARL",
                         showlegend=True)
        
        # Sauvegarder
        fig.write_html('dashboard_interactif.html')
        fig.write_image('dashboard_interactif.png', width=1200, height=800)
        
        print("✅ Dashboard créé : dashboard_interactif.html")
        print("✅ Image créée : dashboard_interactif.png")
        return True
        
    except Exception as e:
        print(f"❌ Erreur : {e}")
        print("💡 Pour les images PNG, installez : pip install kaleido")
        return False

def afficher_guide():
    """Affiche le guide d'utilisation"""
    guide = """
╔══════════════════════════════════════════════════════════════════════╗
║              📖 GUIDE D'UTILISATION - DIAGRAMMES RAPPORT             ║
╚══════════════════════════════════════════════════════════════════════╝

🏗️  1. DIAGRAMMES D'ARCHITECTURE
   - Utilise: diagrams + graphviz
   - Parfait pour: Architecture système, infrastructure, cloud
   - Format: PNG
   - Personnalisation: Modifier le code dans creer_diagramme_architecture()

📈 2. GRAPHIQUES STATISTIQUES
   - Utilise: matplotlib
   - Parfait pour: Résultats, statistiques, comparaisons
   - Types: Barres, courbes, camemberts, histogrammes
   - Format: PNG haute résolution (300 DPI)

🔄 3. DIAGRAMMES DE FLUX
   - Utilise: graphviz
   - Parfait pour: Processus, workflows, organigrammes
   - Format: PNG
   - Personnalisation: Modifier les nœuds et connexions

📊 4. GRAPHIQUES INTERACTIFS
   - Utilise: plotly
   - Parfait pour: Dashboards, visualisations interactives
   - Format: HTML (interactif) + PNG (statique)
   - Avantage: Zoom, hover, export dynamique

💡 CONSEILS POUR VOS RAPPORTS:

   ✓ Utilisez des couleurs cohérentes
   ✓ Ajoutez des légendes claires
   ✓ Exportez en haute résolution (300 DPI minimum)
   ✓ Numérotez vos figures
   ✓ Ajoutez des titres explicites

📝 INTÉGRATION DANS WORD:

   1. Générez vos diagrammes avec ce script
   2. Les fichiers .png sont créés dans le dossier courant
   3. Dans Word: Insertion > Images > sélectionnez le fichier
   4. Clic droit > Légende pour ajouter "Figure X: Description"

🔧 PERSONNALISATION:

   - Éditez ce fichier Python pour adapter les données
   - Modifiez les couleurs, titres, labels selon vos besoins
   - Copiez/adaptez les fonctions pour vos propres diagrammes

📦 PRÉREQUIS SYSTÈME:

   ✅ Python 3.x
   ✅ pip install diagrams matplotlib plotly graphviz
   ⚠️  Graphviz système (télécharger: https://graphviz.org/download/)
   
   Pour vérifier: graphviz -V dans le terminal

═══════════════════════════════════════════════════════════════════════
"""
    print(guide)

def main():
    """Fonction principale"""
    while True:
        menu_principal()
        choix = input("\n👉 Votre choix: ").strip()
        
        if choix == '0':
            print("\n✨ Au revoir !\n")
            break
        elif choix == '1':
            creer_diagramme_architecture()
        elif choix == '2':
            creer_graphiques_statistiques()
        elif choix == '3':
            creer_diagramme_flux()
        elif choix == '4':
            creer_graphiques_interactifs()
        elif choix == '5':
            print("\n🎨 Génération de tous les diagrammes...\n")
            creer_diagramme_architecture()
            print()
            creer_graphiques_statistiques()
            print()
            creer_diagramme_flux()
            print()
            creer_graphiques_interactifs()
            print("\n✅ Tous les diagrammes ont été générés !")
        elif choix == '6':
            afficher_guide()
        else:
            print("\n❌ Choix invalide !")
        
        input("\n⏎ Appuyez sur Entrée pour continuer...")

if __name__ == "__main__":
    main()



