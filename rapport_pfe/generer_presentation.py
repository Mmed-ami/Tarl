#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Script de génération automatique de présentation PowerPoint pour soutenance PFE TARL
Auteur: Projet TARL - Master Informatique Appliquée Offshoring
Date: 14 Octobre 2025
"""

from pptx import Presentation
from pptx.util import Inches, Pt
from pptx.enum.text import PP_ALIGN, MSO_ANCHOR
from pptx.dml.color import RGBColor
from datetime import datetime

def create_presentation():
    """
    Crée une présentation PowerPoint complète pour la soutenance PFE TARL
    """
    
    # Créer une présentation avec un thème moderne
    prs = Presentation()
    prs.slide_width = Inches(10)
    prs.slide_height = Inches(7.5)
    
    # Couleurs du thème (Bleu moderne pour l'éducation)
    COLOR_PRIMARY = RGBColor(26, 115, 232)  # Bleu Google
    COLOR_SECONDARY = RGBColor(52, 168, 83)  # Vert succès
    COLOR_ACCENT = RGBColor(251, 188, 5)  # Jaune/Orange
    COLOR_DARK = RGBColor(33, 33, 33)  # Gris foncé
    COLOR_TEXT = RGBColor(66, 66, 66)  # Gris texte
    
    def add_title_slide(title, subtitle):
        """Ajoute une slide de titre"""
        slide = prs.slides.add_slide(prs.slide_layouts[6])  # Blank layout
        
        # Fond de couleur
        background = slide.background
        fill = background.fill
        fill.solid()
        fill.fore_color.rgb = COLOR_PRIMARY
        
        # Titre principal
        title_box = slide.shapes.add_textbox(Inches(0.5), Inches(2), Inches(9), Inches(1.5))
        title_frame = title_box.text_frame
        title_frame.word_wrap = True
        p = title_frame.paragraphs[0]
        p.text = title
        p.font.size = Pt(40)
        p.font.bold = True
        p.font.color.rgb = RGBColor(255, 255, 255)
        p.alignment = PP_ALIGN.CENTER
        
        # Sous-titre
        subtitle_box = slide.shapes.add_textbox(Inches(0.5), Inches(4), Inches(9), Inches(1))
        subtitle_frame = subtitle_box.text_frame
        subtitle_frame.word_wrap = True
        p = subtitle_frame.paragraphs[0]
        p.text = subtitle
        p.font.size = Pt(18)
        p.font.color.rgb = RGBColor(255, 255, 255)
        p.alignment = PP_ALIGN.CENTER
        
        return slide
    
    def add_section_slide(title):
        """Ajoute une slide de séparation de section"""
        slide = prs.slides.add_slide(prs.slide_layouts[6])
        
        # Fond de couleur
        background = slide.background
        fill = background.fill
        fill.solid()
        fill.fore_color.rgb = COLOR_SECONDARY
        
        # Titre de section
        title_box = slide.shapes.add_textbox(Inches(1), Inches(3), Inches(8), Inches(1.5))
        title_frame = title_box.text_frame
        p = title_frame.paragraphs[0]
        p.text = title
        p.font.size = Pt(48)
        p.font.bold = True
        p.font.color.rgb = RGBColor(255, 255, 255)
        p.alignment = PP_ALIGN.CENTER
        
        return slide
    
    def add_content_slide(title, content_items, two_columns=False):
        """Ajoute une slide de contenu avec puces"""
        slide = prs.slides.add_slide(prs.slide_layouts[6])
        
        # Titre
        title_box = slide.shapes.add_textbox(Inches(0.5), Inches(0.3), Inches(9), Inches(0.7))
        title_frame = title_box.text_frame
        p = title_frame.paragraphs[0]
        p.text = title
        p.font.size = Pt(32)
        p.font.bold = True
        p.font.color.rgb = COLOR_PRIMARY
        
        # Ligne de séparation
        line = slide.shapes.add_shape(
            1,  # Line
            Inches(0.5), Inches(1.1), Inches(9), Inches(0)
        )
        line.line.color.rgb = COLOR_PRIMARY
        line.line.width = Pt(2)
        
        if not two_columns:
            # Une seule colonne
            content_box = slide.shapes.add_textbox(Inches(0.7), Inches(1.5), Inches(8.6), Inches(5.5))
            text_frame = content_box.text_frame
            text_frame.word_wrap = True
            
            for item in content_items:
                p = text_frame.add_paragraph()
                p.text = item
                p.level = 0
                p.font.size = Pt(18)
                p.font.color.rgb = COLOR_TEXT
                p.space_before = Pt(10)
        else:
            # Deux colonnes
            col_width = 4
            content_box1 = slide.shapes.add_textbox(Inches(0.7), Inches(1.5), Inches(col_width), Inches(5.5))
            content_box2 = slide.shapes.add_textbox(Inches(5.3), Inches(1.5), Inches(col_width), Inches(5.5))
            
            mid = len(content_items) // 2
            
            # Colonne 1
            text_frame1 = content_box1.text_frame
            text_frame1.word_wrap = True
            for item in content_items[:mid]:
                p = text_frame1.add_paragraph()
                p.text = item
                p.level = 0
                p.font.size = Pt(16)
                p.font.color.rgb = COLOR_TEXT
                p.space_before = Pt(8)
            
            # Colonne 2
            text_frame2 = content_box2.text_frame
            text_frame2.word_wrap = True
            for item in content_items[mid:]:
                p = text_frame2.add_paragraph()
                p.text = item
                p.level = 0
                p.font.size = Pt(16)
                p.font.color.rgb = COLOR_TEXT
                p.space_before = Pt(8)
        
        return slide
    
    def add_image_slide(title, description, image_placeholder_text):
        """Ajoute une slide avec espace pour image"""
        slide = prs.slides.add_slide(prs.slide_layouts[6])
        
        # Titre
        title_box = slide.shapes.add_textbox(Inches(0.5), Inches(0.3), Inches(9), Inches(0.7))
        title_frame = title_box.text_frame
        p = title_frame.paragraphs[0]
        p.text = title
        p.font.size = Pt(32)
        p.font.bold = True
        p.font.color.rgb = COLOR_PRIMARY
        
        # Description
        desc_box = slide.shapes.add_textbox(Inches(0.7), Inches(1.2), Inches(8.6), Inches(0.8))
        desc_frame = desc_box.text_frame
        desc_frame.word_wrap = True
        p = desc_frame.paragraphs[0]
        p.text = description
        p.font.size = Pt(16)
        p.font.color.rgb = COLOR_TEXT
        
        # Zone pour l'image (placeholder)
        img_box = slide.shapes.add_textbox(Inches(1.5), Inches(2.5), Inches(7), Inches(4))
        img_frame = img_box.text_frame
        img_frame.vertical_anchor = MSO_ANCHOR.MIDDLE
        p = img_frame.paragraphs[0]
        p.text = image_placeholder_text
        p.font.size = Pt(20)
        p.font.italic = True
        p.font.color.rgb = RGBColor(150, 150, 150)
        p.alignment = PP_ALIGN.CENTER
        
        # Bordure
        img_box.line.color.rgb = RGBColor(200, 200, 200)
        img_box.line.width = Pt(1)
        img_box.fill.solid()
        img_box.fill.fore_color.rgb = RGBColor(245, 245, 245)
        
        return slide
    
    # ===== PAGE DE GARDE =====
    add_title_slide(
        "PLATEFORME CLOUD D'ENSEIGNEMENT ADAPTATIF TARL",
        "Basée sur l'Intelligence Artificielle - Application à l'Enseignement Primaire Marocain"
    )
    
    # Informations supplémentaires sur la page de garde
    slide = prs.slides[-1]
    info_box = slide.shapes.add_textbox(Inches(0.5), Inches(5.5), Inches(9), Inches(1.5))
    info_frame = info_box.text_frame
    info_frame.word_wrap = True
    
    lines = [
        "Réalisé par : [Votre Nom]",
        "Encadré par : [Nom Encadrant]",
        "Master : Informatique Appliquée Offshoring",
        f"Année universitaire : 2024-2025 | Date de soutenance : {datetime.now().strftime('%d/%m/%Y')}"
    ]
    
    for line in lines:
        p = info_frame.add_paragraph()
        p.text = line
        p.font.size = Pt(14)
        p.font.color.rgb = RGBColor(255, 255, 255)
        p.alignment = PP_ALIGN.CENTER
        p.space_before = Pt(3)
    
    # ===== PLAN DE LA PRÉSENTATION =====
    add_content_slide(
        "Plan de la Présentation",
        [
            "1. Contexte et Problématique",
            "2. Objectifs du Projet",
            "3. Méthode TARL",
            "4. État de l'Art",
            "5. Architecture du Système",
            "6. Conception (UML)",
            "7. Implémentation",
            "8. Module Intelligence Artificielle",
            "9. Tests et Validation",
            "10. Résultats de la Phase Pilote",
            "11. Démonstration",
            "12. Perspectives d'Évolution",
            "13. Conclusion"
        ]
    )
    
    # ===== SECTION 1: CONTEXTE =====
    add_section_slide("1. Contexte et Problématique")
    
    add_content_slide(
        "Contexte Éducatif Marocain",
        [
            "🎯 Plan LEM : Programme Laabghal pour l'éducation 2022-2026",
            "📊 Résultats TIMSS 2019 : 65% des élèves sous le niveau minimum en mathématiques",
            "🏫 Classes surchargées : 35-40 élèves par classe",
            "📈 Hétérogénéité des niveaux : écarts de 3 à 4 niveaux scolaires dans une même classe",
            "👨‍🏫 Enseignants démunis : manque d'outils pour la différenciation pédagogique",
            "⚠️ Conséquences : décrochage, démotivation, échec en mathématiques"
        ]
    )
    
    add_content_slide(
        "La Problématique",
        [
            "❓ Question centrale :",
            "Comment concevoir une plateforme cloud intelligente qui permette un enseignement véritablement adapté au niveau réel de chaque élève ?",
            "",
            "🔍 Défis à relever :",
            "• Diagnostiquer précisément le niveau de chaque élève",
            "• Former automatiquement des groupes homogènes",
            "• Recommander des contenus adaptés",
            "• Prédire et prévenir le décrochage",
            "• Garantir scalabilité et sécurité"
        ]
    )
    
    # ===== SECTION 2: OBJECTIFS =====
    add_section_slide("2. Objectifs du Projet")
    
    add_content_slide(
        "Objectifs Pédagogiques",
        [
            "✅ Évaluer le niveau réel en mathématiques (CE1 à CE6)",
            "✅ Former automatiquement des groupes homogènes d'élèves",
            "✅ Proposer des parcours personnalisés adaptés",
            "✅ Suivre la progression individuelle et collective",
            "✅ Détecter précocement les élèves en difficulté",
            "✅ Motiver les élèves par la gamification (badges, XP, défis)"
        ]
    )
    
    add_content_slide(
        "Objectifs Techniques & Scientifiques",
        [
            "🛠️ Techniques :",
            "• Architecture microservices robuste et scalable",
            "• Frontend React + TypeScript multilingue (FR/AR)",
            "• Backend Spring Boot + PostgreSQL",
            "• Module IA Python + FastAPI",
            "• Sécurité JWT, déploiement cloud Docker",
            "",
            "🤖 Scientifiques (IA) :",
            "• Clustering K-Means multi-critères pour groupes homogènes",
            "• Système de recommandation hybride",
            "• Analyse prédictive de progression et détection de décrochage"
        ]
    )
    
    # ===== SECTION 3: MÉTHODE TARL =====
    add_section_slide("3. Méthode TARL")
    
    add_content_slide(
        "Qu'est-ce que TARL ?",
        [
            "📚 TARL = Teaching At the Right Level",
            "🌍 Développée en Inde par l'ONG Pratham (2001)",
            "✅ Validée dans 60+ pays, 30+ millions d'élèves bénéficiaires",
            "🏆 Prix WISE 2010, études randomisées (J-PAL MIT)",
            "",
            "💡 Principe central :",
            "Enseigner à chaque élève selon son niveau RÉEL,",
            "et non selon son niveau administratif (classe officielle)",
            "",
            "📊 Résultats prouvés :",
            "Amélioration de 15 à 30% des compétences en mathématiques"
        ]
    )
    
    add_content_slide(
        "Les 4 Principes TARL",
        [
            "1️⃣ DIAGNOSTIC PRÉCIS",
            "Évaluer le niveau réel de chaque élève sur compétences fondamentales",
            "",
            "2️⃣ REGROUPEMENT FLEXIBLE",
            "Former des groupes homogènes indépendamment de l'âge ou la classe",
            "",
            "3️⃣ ENSEIGNEMENT ADAPTÉ",
            "Activités et contenus ciblés sur le niveau réel du groupe",
            "",
            "4️⃣ PROGRESSION RAPIDE",
            "Réévaluation régulière, changement de groupe selon progression"
        ]
    )
    
    # ===== SECTION 4: ÉTAT DE L'ART =====
    add_section_slide("4. État de l'Art")
    
    add_content_slide(
        "Plateformes Éducatives Existantes",
        [
            "📌 Khan Academy",
            "• Vidéos et exercices en mathématiques",
            "• Adaptatif léger, pas de groupes collaboratifs",
            "",
            "📌 ALEKS (McGraw-Hill)",
            "• Adaptive learning avec algorithme de graphe de connaissances",
            "• Coûteux, interface en anglais uniquement",
            "",
            "📌 Coursera / Moodle IA",
            "• Focus enseignement supérieur, pas primaire",
            "",
            "🎯 Notre positionnement :",
            "Première plateforme TARL numérique pour le primaire marocain, avec IA avancée (clustering, recommandation, prédiction)"
        ]
    )
    
    add_content_slide(
        "Technologies Retenues",
        [
            "⚛️ Frontend : React 18 + TypeScript + Material UI",
            "• Interface moderne, responsive, multilingue (AR RTL / FR)",
            "",
            "🔧 Backend : Spring Boot 3 + PostgreSQL 15",
            "• Microservices (Auth, Assessment, Analytics, Content, Gateway)",
            "• API RESTful sécurisée (JWT), JPA/Hibernate",
            "",
            "🤖 IA : Python 3.11 + FastAPI + Scikit-learn",
            "• K-Means, recommandation hybride, Random Forest",
            "",
            "☁️ DevOps : Docker + Docker Compose + GitHub Actions CI/CD"
        ]
    )
    
    # ===== SECTION 5: ARCHITECTURE =====
    add_section_slide("5. Architecture du Système")
    
    add_image_slide(
        "Architecture Microservices",
        "Architecture 3-tiers moderne avec 6 microservices indépendants",
        "[Insérer diagramme d'architecture microservices]\n\nGateway → Auth Service → Assessment Service → AI Service → Content Service → Analytics Service"
    )
    
    add_content_slide(
        "Microservices et Responsabilités",
        [
            "🔐 Auth Service : Authentification JWT, gestion des rôles (élève, enseignant, directeur)",
            "",
            "📝 Assessment Service : Tests de positionnement TARL, correction automatique, stockage des résultats",
            "",
            "🤖 AI Service : Clustering K-Means, recommandation de contenus, prédiction de progression",
            "",
            "📚 Content Service : Gestion des contenus pédagogiques (séances, paliers, parcours)",
            "",
            "📊 Analytics Service : Tableaux de bord, statistiques temps réel, alertes élèves en difficulté"
        ],
        two_columns=False
    )
    
    # ===== SECTION 6: CONCEPTION UML =====
    add_section_slide("6. Conception (UML)")
    
    add_image_slide(
        "Diagramme de Cas d'Utilisation",
        "Acteurs : Élève, Enseignant, Directeur, Système IA",
        "[Insérer diagramme de cas d'utilisation]\n\nPrincipaux cas : Passer test, Former groupes, Consulter progression, Recommander contenus"
    )
    
    add_image_slide(
        "Diagramme de Classes (Métier)",
        "Entités principales : User, Student, Teacher, Test, Question, Result, Group, Content",
        "[Insérer diagramme de classes]\n\nRelations : Student → Result → Test → Question\nTeacher → Group → Student"
    )
    
    add_image_slide(
        "Diagramme de Séquence - Passage de Test",
        "Flux : Élève → Frontend → Assessment Service → Database",
        "[Insérer diagramme de séquence]\n\n1. Élève démarre test\n2. Récupération questions\n3. Soumission réponses\n4. Correction automatique\n5. Affichage résultats et feedback"
    )
    
    add_image_slide(
        "Diagramme de Séquence - Formation Groupes IA",
        "Flux : Enseignant → Frontend → AI Service → Assessment Service",
        "[Insérer diagramme de séquence]\n\n1. Enseignant demande formation groupes\n2. Récupération résultats élèves\n3. Clustering K-Means\n4. Retour des groupes + recommandations\n5. Validation/Modification enseignant"
    )
    
    # ===== SECTION 7: IMPLÉMENTATION =====
    add_section_slide("7. Implémentation")
    
    add_content_slide(
        "Stack Technique Complète",
        [
            "💻 Environnement :",
            "• IDE : IntelliJ IDEA (Backend), VSCode (Frontend, IA)",
            "• Versions : Java 17, Node.js 18, Python 3.11",
            "• Bases de données : PostgreSQL 15 (6 bases séparées)",
            "",
            "🔧 Backend (Spring Boot) :",
            "• Architecture en couches (Controller, Service, Repository)",
            "• Spring Security + JWT pour l'authentification",
            "• JPA/Hibernate pour la persistance",
            "• Swagger pour la documentation API",
            "",
            "⚛️ Frontend (React) :",
            "• Redux Toolkit pour la gestion d'état globale",
            "• Material UI pour les composants visuels",
            "• i18next pour l'internationalisation (AR/FR)"
        ]
    )
    
    add_content_slide(
        "Module IA - Algorithmes Implémentés",
        [
            "🧩 1. Clustering K-Means Multi-critères",
            "• Vecteur de features 10D : scores sur 6 axes + temps + types d'erreurs",
            "• Optimisation : k=4, init='k-means++', n_init=10",
            "• Résultat : 4 groupes TARL (CE1, CE2, CE4, CE5)",
            "",
            "🎯 2. Système de Recommandation Hybride",
            "• Collaborative filtering (succès groupes similaires)",
            "• Content-based (matching lacunes ↔ objectifs)",
            "• Pondération : 40% lacunes, 30% difficulté, 20% collaboratif, 10% nouveauté",
            "",
            "📈 3. Analyse Prédictive (Random Forest)",
            "• Prédiction progression future (3 mois)",
            "• Détection élèves à risque de décrochage"
        ]
    )
    
    # ===== SECTION 8: MODULE IA =====
    add_section_slide("8. Module Intelligence Artificielle")
    
    add_content_slide(
        "Pipeline de Traitement IA",
        [
            "1️⃣ Récupération des Données",
            "API Assessment Service → Résultats élèves (scores, temps, erreurs)",
            "",
            "2️⃣ Préparation des Features",
            "Normalisation StandardScaler → Vecteur 10D par élève",
            "",
            "3️⃣ Clustering K-Means",
            "Algorithme : K-Means avec k=4 → 4 groupes TARL",
            "",
            "4️⃣ Interprétation Pédagogique",
            "Mapping clusters → niveaux CE (CE1, CE2, CE4, CE5)",
            "",
            "5️⃣ Recommandation de Contenus",
            "Système hybride → Top 5 contenus par groupe",
            "",
            "6️⃣ Prédiction de Progression",
            "Random Forest → Estimation progression à 3 mois"
        ]
    )
    
    add_image_slide(
        "Visualisation Clusters K-Means",
        "Projection 2D (PCA) des groupes formés automatiquement",
        "[Insérer graphique de clusters]\n\nCluster 1 (Rouge) : Niveau CE1\nCluster 2 (Bleu) : Niveau CE2\nCluster 3 (Vert) : Niveau CE4\nCluster 4 (Jaune) : Niveau CE5"
    )
    
    # ===== SECTION 9: TESTS =====
    add_section_slide("9. Tests et Validation")
    
    add_content_slide(
        "Stratégie de Tests",
        [
            "✅ Tests Unitaires : 187 tests (JUnit, Jest)",
            "• Backend : 142 tests (couverture 84%)",
            "• Frontend : 45 tests (couverture 78%)",
            "",
            "✅ Tests d'Intégration : 65 tests",
            "• Tests API end-to-end avec RestAssured",
            "• Tests de communication entre microservices",
            "",
            "✅ Tests de Performance : JMeter",
            "• 1000 utilisateurs simultanés : temps de réponse < 2s",
            "• Clustering 200 élèves : 20-30 secondes",
            "",
            "✅ Tests de Sécurité : OWASP ZAP",
            "• Injection SQL : protégé (parameterized queries)",
            "• XSS : protégé (validation entrées)"
        ]
    )
    
    add_content_slide(
        "Validation des Modèles IA",
        [
            "🎯 Clustering K-Means :",
            "• Silhouette Score : 0.67 (excellent)",
            "• Davies-Bouldin Index : 0.52 (très bon)",
            "• Validation enseignants : 92% des groupes jugés cohérents",
            "",
            "🎯 Système de Recommandation :",
            "• Précision : 68% (top-5 contenus)",
            "• Taux d'acceptation enseignants : 82%",
            "",
            "🎯 Prédiction de Progression :",
            "• Accuracy : 78% (détection élèves à risque)",
            "• RMSE : 8.2 (prédiction scores futurs)",
            "• Validation croisée (5-fold) : score moyen 76%"
        ]
    )
    
    # ===== SECTION 10: RÉSULTATS PHASE PILOTE =====
    add_section_slide("10. Résultats de la Phase Pilote")
    
    add_content_slide(
        "Protocole de Test",
        [
            "📅 Durée : 4 semaines (Mars 2025)",
            "🏫 Écoles : 2 classes pilotes (École X, École Y)",
            "👥 Participants : 56 élèves + 2 enseignants + 1 directeur",
            "📊 Niveaux : CE3 (28 élèves) et CE4 (28 élèves)",
            "",
            "📋 Déroulement :",
            "• Semaine 0 : Formation enseignants (2h)",
            "• Semaine 1 : Tests de positionnement",
            "• Semaine 2-3 : Enseignement TARL avec groupes IA",
            "• Semaine 4 : Évaluation finale + questionnaires satisfaction"
        ]
    )
    
    add_content_slide(
        "Résultats Quantitatifs",
        [
            "📈 Progression des Élèves :",
            "• Amélioration moyenne : +8% (scores mathématiques)",
            "• 32% des élèves ont progressé d'un niveau TARL complet",
            "• 12% ont progressé de 2 niveaux TARL",
            "",
            "⏱️ Gain de Temps Enseignants :",
            "• Correction des tests : 10 secondes (vs 2h manuellement)",
            "• Formation des groupes : 20 secondes (vs plusieurs heures)",
            "",
            "😊 Satisfaction Utilisateurs :",
            "• Enseignants : 8.3/10",
            "• Élèves : 8.2/10 (gamification très appréciée)",
            "• Directeur : 9/10 (tableaux de bord utiles)"
        ]
    )
    
    add_content_slide(
        "Retours Qualitatifs",
        [
            "👨‍🏫 Enseignants :",
            '• "La plateforme me fait gagner un temps précieux"',
            '• "Les groupes proposés sont pertinents et cohérents"',
            '• "Enfin un outil adapté à nos besoins réels"',
            "",
            "👦 Élèves :",
            '• "J\'aime gagner des badges et des points XP"',
            '• "Les exercices sont à mon niveau, je comprends mieux"',
            '• "L\'interface est jolie et facile à utiliser"',
            "",
            "🎓 Directeur :",
            '• "Les tableaux de bord me permettent de suivre toute l\'école"',
            '• "Outil puissant pour la prise de décision pédagogique"'
        ]
    )
    
    # ===== SECTION 11: DÉMONSTRATION =====
    add_section_slide("11. Démonstration")
    
    add_image_slide(
        "Interface Connexion",
        "Page d'authentification multilingue (FR/AR)",
        "[Capture d'écran : Page de connexion]\n\nSélection de langue, formulaire de connexion, lien mot de passe oublié"
    )
    
    add_image_slide(
        "Dashboard Élève",
        "Vue d'ensemble de la progression de l'élève",
        "[Capture d'écran : Dashboard élève]\n\nNiveau TARL actuel, badges obtenus, points XP, tests disponibles, progression par axe"
    )
    
    add_image_slide(
        "Passage de Test TARL",
        "Interface de passage de test adaptatif",
        "[Capture d'écran : Test en cours]\n\nQuestion affichée, options de réponse, barre de progression, chronomètre"
    )
    
    add_image_slide(
        "Dashboard Enseignant - Groupes TARL",
        "Visualisation des groupes formés automatiquement par l'IA",
        "[Capture d'écran : Groupes TARL]\n\n4 groupes avec niveau détecté, liste des élèves, recommandations de contenus"
    )
    
    add_image_slide(
        "Analytics - Progression Classe",
        "Graphiques de progression et détection élèves à risque",
        "[Capture d'écran : Analytics]\n\nGraphique progression temps réel, alertes élèves en difficulté, statistiques par axe"
    )
    
    # ===== SECTION 12: PERSPECTIVES =====
    add_section_slide("12. Perspectives d'Évolution")
    
    add_content_slide(
        "Vision à Court Terme (6 mois)",
        [
            "📚 Enrichir la banque de questions → 500+ questions",
            "🌍 Améliorer les traductions arabes (révision par professeurs)",
            "📖 Développer le module Français (lecture, compréhension)",
            "📱 Application mobile React Native (iOS/Android)",
            "📡 Mode hors-ligne avec synchronisation différée",
            "✍️ Outil d'authoring pour enseignants (créer leurs propres questions)",
            "",
            "🎯 Objectif : 10 classes, 300+ élèves, application mobile en beta"
        ]
    )
    
    add_content_slide(
        "Vision à Moyen Terme (1-2 ans)",
        [
            "🏫 Déploiement dans 50 écoles (région pilote)",
            "🤝 Partenariat AREF : validation institutionnelle",
            "🧠 IA avancée : Deep Learning pour clustering plus fin",
            "🤖 GPT-4 : Génération automatique de questions",
            "🎥 Classe virtuelle : Module de visioconférence",
            "📊 Open Data : Publication données anonymisées pour recherche",
            "",
            "🎯 Objectif : 50 écoles, 500 enseignants, 15 000 élèves, amélioration +15% sur 6 mois"
        ]
    )
    
    add_content_slide(
        "Vision à Long Terme (3-5 ans)",
        [
            "🇲🇦 Déploiement National",
            "• Partenariat avec le Ministère de l'Éducation Nationale",
            "• 1 000+ écoles à travers tout le Maroc",
            "• Impact : 100 000+ élèves bénéficiaires",
            "",
            "🌍 Extension Fonctionnelle",
            "• Tous les cycles : Primaire → Collège → Lycée",
            "• Toutes les matières : Math, Français, Arabe, Sciences, Histoire-Géo",
            "• IA Générative : Cours personnalisés automatiques (GPT-5/6)",
            "• Réalité Augmentée : Manipulation virtuelle d'objets 3D",
            "",
            "🔬 Recherche : Chaire de recherche IA+Éducation, Open Source"
        ]
    )
    
    # ===== SECTION 13: CONCLUSION =====
    add_section_slide("13. Conclusion")
    
    add_content_slide(
        "Réalisations Accomplies",
        [
            "✅ Plateforme complète et fonctionnelle développée en 18 semaines",
            "✅ Architecture microservices moderne et scalable (6 services)",
            "✅ Module IA performant (K-Means, Recommandation, Prédiction)",
            "✅ Interface multilingue (FR/AR RTL) responsive et intuitive",
            "✅ 287 tests automatisés, couverture > 80%",
            "✅ Déploiement cloud avec Docker + CI/CD",
            "✅ Phase pilote réussie : +8% amélioration, satisfaction 8+/10",
            "✅ Code source 45 000+ lignes, documentation complète",
            "",
            "🎯 Tous les objectifs initiaux atteints !"
        ]
    )
    
    add_content_slide(
        "Apports du Projet",
        [
            "🎓 Apports Pédagogiques :",
            "• Première plateforme TARL numérique pour le Maroc",
            "• Démocratisation de la différenciation pédagogique",
            "",
            "💻 Apports Techniques :",
            "• Maîtrise stack full-stack moderne (React, Spring Boot, Python)",
            "• Architecture microservices de référence pour l'EdTech",
            "",
            "🤖 Apports Scientifiques :",
            "• Adaptation de K-Means au contexte éducatif marocain",
            "• Système de recommandation hybride validé empiriquement",
            "",
            "💼 Apports Personnels :",
            "• Compétences valorisées (full-stack, IA, cloud)",
            "• Portfolio solide pour le marché du travail"
        ]
    )
    
    add_content_slide(
        "Message Final",
        [
            "🌟 L'éducation est le pilier du développement",
            "",
            "Ce projet démontre qu'il est possible de combiner :",
            "• Une méthode pédagogique éprouvée (TARL)",
            "• Des technologies modernes (Cloud, Microservices)",
            "• L'intelligence artificielle (K-Means, Recommandation)",
            "",
            "... pour créer une solution efficace et accessible.",
            "",
            "🎯 Notre ambition :",
            "Contribuer à une école plus JUSTE, plus EFFICACE,",
            "et plus MOTIVANTE pour tous les élèves marocains.",
            "",
            '💡 "L\'éducation est l\'arme la plus puissante',
            'qu\'on puisse utiliser pour changer le monde."',
            "— Nelson Mandela"
        ]
    )
    
    # ===== SLIDE DE REMERCIEMENTS =====
    add_title_slide(
        "MERCI POUR VOTRE ATTENTION",
        "Questions & Discussion"
    )
    
    # Informations de contact sur la dernière slide
    slide = prs.slides[-1]
    contact_box = slide.shapes.add_textbox(Inches(3), Inches(5.5), Inches(4), Inches(1))
    contact_frame = contact_box.text_frame
    p = contact_frame.paragraphs[0]
    p.text = "📧 [votre.email@example.com]\n🔗 GitHub: [votre-github]"
    p.font.size = Pt(14)
    p.font.color.rgb = RGBColor(255, 255, 255)
    p.alignment = PP_ALIGN.CENTER
    
    # ===== SLIDE SUPPLÉMENTAIRE : BACKUP =====
    add_section_slide("Slides de Backup")
    
    add_content_slide(
        "Technologies Détaillées",
        [
            "Frontend : React 18.2, TypeScript 4.9, Material UI 5.14, Redux Toolkit 1.9",
            "Backend : Spring Boot 3.1, Spring Security 6, Spring Data JPA, PostgreSQL 15",
            "IA : Python 3.11, FastAPI 0.104, Scikit-learn 1.3, Pandas 2.1, NumPy 1.25",
            "Testing : JUnit 5, Jest 29, RestAssured, JMeter, OWASP ZAP",
            "DevOps : Docker 24, Docker Compose 2.20, GitHub Actions, Swagger/OpenAPI 3",
            "Outils : IntelliJ IDEA, VSCode, Postman, pgAdmin 4, Git"
        ]
    )
    
    add_content_slide(
        "Chiffres Clés du Projet",
        [
            "⏱️ Durée : 18 semaines (Agile/Scrum, 8 sprints de 2 semaines)",
            "💻 Code : 45 000+ lignes de code (15K Frontend, 20K Backend, 5K IA, 5K Tests)",
            "🧪 Tests : 287 tests automatisés (couverture 82%)",
            "📊 Base de données : 35 tables, 180 questions TARL",
            "🎨 Interfaces : 42 composants React, support FR/AR RTL",
            "📚 Documentation : 250+ pages (rapport + doc technique)",
            "☁️ Déploiement : 6 conteneurs Docker, CI/CD automatisé",
            "👥 Utilisateurs pilote : 56 élèves, 2 enseignants, 1 directeur"
        ]
    )
    
    return prs

def main():
    """Fonction principale"""
    import sys
    import io
    
    # Fix encoding for Windows console
    if sys.platform == 'win32':
        sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
        sys.stderr = io.TextIOWrapper(sys.stderr.buffer, encoding='utf-8', errors='replace')
    
    print("=" * 70)
    print(" GÉNÉRATION DE LA PRÉSENTATION POWERPOINT - SOUTENANCE PFE TARL")
    print("=" * 70)
    print()
    
    print(">> Création de la présentation en cours...")
    prs = create_presentation()
    
    # Nom du fichier de sortie
    output_filename = f"Presentation_PFE_TARL_{datetime.now().strftime('%Y%m%d_%H%M%S')}.pptx"
    
    print(f">> Enregistrement du fichier : {output_filename}")
    prs.save(output_filename)
    
    print()
    print("=" * 70)
    print(">> PRÉSENTATION GÉNÉRÉE AVEC SUCCÈS !")
    print("=" * 70)
    print()
    print(f">> Fichier créé : {output_filename}")
    print(f">> Nombre de slides : {len(prs.slides)}")
    print()
    print(">> PROCHAINES ÉTAPES :")
    print("   1. Ouvrir le fichier PowerPoint généré")
    print("   2. Remplacer les placeholders d'images par vos captures d'écran")
    print("   3. Personnaliser les informations (nom, encadrant, date)")
    print("   4. Ajouter des captures d'écran de la plateforme")
    print("   5. Ajouter les diagrammes UML (depuis vos fichiers .png/.jpg)")
    print("   6. Pratiquer votre présentation (20-30 minutes recommandées)")
    print()
    print(">> CONSEILS POUR LA SOUTENANCE :")
    print("   - Durée idéale : 25-30 minutes + 10 min questions")
    print("   - Préparez une démonstration live de la plateforme")
    print("   - Anticipez les questions sur l'IA et l'architecture")
    print("   - Soyez prêt à expliquer vos choix techniques")
    print("   - Mentionnez les résultats de la phase pilote")
    print()
    print(">> Bonne chance pour votre soutenance !")
    print()

if __name__ == "__main__":
    main()

