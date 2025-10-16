"""
============================================================================
MODULE IA - PLATEFORME TARL
============================================================================
Algorithmes d'Intelligence Artificielle pour:
- Clustering (Formation des groupes TARL)
- Système de Recommandation de contenu pédagogique
- Prédiction de progression des élèves
- Génération de feedbacks personnalisés

Version: 1.0
Date: 9 Octobre 2024
Langage: Python 3.11+
============================================================================
"""

import numpy as np
import pandas as pd
from sklearn.preprocessing import StandardScaler, MinMaxScaler
from sklearn.cluster import KMeans, DBSCAN
from sklearn.metrics import silhouette_score, davies_bouldin_score
from sklearn.ensemble import RandomForestRegressor, RandomForestClassifier
from sklearn.model_selection import train_test_split, cross_val_score
from sklearn.decomposition import PCA
from sklearn.metrics.pairwise import cosine_similarity
import warnings
from typing import Dict, List, Tuple, Optional
from dataclasses import dataclass
from enum import Enum

warnings.filterwarnings('ignore')

# ============================================================================
# CONSTANTES ET ENUMS
# ============================================================================

class NiveauTARL(Enum):
    DEBUTANT = 0
    INTERMEDIAIRE = 1
    AVANCE = 2
    EXCELLENT = 3

class AxeCompetence(Enum):
    NUMERATION = 0
    CALCUL = 1
    MESURES = 2
    GEOMETRIE = 3
    DONNEES = 4
    PROBLEMES = 5

# ============================================================================
# CLASSES DE DONNÉES
# ============================================================================

@dataclass
class ProfilEleve:
    """Profil d'un élève basé sur ses résultats"""
    eleve_id: int
    score_numeration: float
    score_calcul: float
    score_mesures: float
    score_geometrie: float
    score_donnees: float
    score_problemes: float
    temps_moyen_reponse: float  # en secondes
    taux_erreurs_calcul: float  # 0.0 à 1.0
    taux_erreurs_comprehension: float  # 0.0 à 1.0
    niveau_tarl_actuel: int  # 0-3
    
    def to_vector(self) -> np.ndarray:
        """Convertit le profil en vecteur de features"""
        return np.array([
            self.score_numeration,
            self.score_calcul,
            self.score_mesures,
            self.score_geometrie,
            self.score_donnees,
            self.score_problemes,
            self.temps_moyen_reponse,
            self.taux_erreurs_calcul,
            self.taux_erreurs_comprehension,
            self.niveau_tarl_actuel
        ])

@dataclass
class GroupeTARL:
    """Groupe TARL formé par clustering"""
    cluster_id: int
    niveau_tarl: NiveauTARL
    eleves_ids: List[int]
    centroide: np.ndarray
    score_moyen: float
    ecart_type: float
    lacunes_principales: List[AxeCompetence]
    forces_principales: List[AxeCompetence]
    
@dataclass
class Recommandation:
    """Recommandation de contenu pédagogique"""
    contenu_id: int
    score: float
    composantes: Dict[str, float]
    explication: str
    ordre: int

# ============================================================================
# CLASSE PRINCIPALE: CLUSTERING
# ============================================================================

class ClusteringEngine:
    """
    Moteur de clustering pour former des groupes TARL homogènes
    Utilise K-Means + DBSCAN pour raffinage
    """
    
    def __init__(self, k: int = 4, eps: float = 0.5, min_samples: int = 3):
        """
        Args:
            k: Nombre de clusters (correspond aux 4 niveaux TARL)
            eps: Paramètre epsilon pour DBSCAN
            min_samples: Nombre minimum d'échantillons pour DBSCAN
        """
        self.k = k
        self.eps = eps
        self.min_samples = min_samples
        self.scaler = StandardScaler()
        self.kmeans = None
        self.dbscan = None
        
    def preparer_donnees(self, profils: List[ProfilEleve]) -> Tuple[np.ndarray, pd.DataFrame]:
        """
        Prépare les données pour le clustering
        
        Args:
            profils: Liste des profils d'élèves
            
        Returns:
            Tuple (features_normalisées, dataframe_original)
        """
        # Convertir en DataFrame
        data = {
            'eleve_id': [p.eleve_id for p in profils],
            'score_numeration': [p.score_numeration for p in profils],
            'score_calcul': [p.score_calcul for p in profils],
            'score_mesures': [p.score_mesures for p in profils],
            'score_geometrie': [p.score_geometrie for p in profils],
            'score_donnees': [p.score_donnees for p in profils],
            'score_problemes': [p.score_problemes for p in profils],
            'temps_moyen_reponse': [p.temps_moyen_reponse for p in profils],
            'taux_erreurs_calcul': [p.taux_erreurs_calcul for p in profils],
            'taux_erreurs_comprehension': [p.taux_erreurs_comprehension for p in profils],
            'niveau_tarl_actuel': [p.niveau_tarl_actuel for p in profils]
        }
        df = pd.DataFrame(data)
        
        # Extraction des features (sans l'ID)
        features = df.drop('eleve_id', axis=1).values
        
        # Normalisation
        features_normalized = self.scaler.fit_transform(features)
        
        return features_normalized, df
    
    def clustering_kmeans(self, features: np.ndarray) -> np.ndarray:
        """
        Clustering K-Means avec initialisation K-Means++
        
        Args:
            features: Features normalisées
            
        Returns:
            Labels des clusters (0 à k-1)
        """
        self.kmeans = KMeans(
            n_clusters=self.k,
            init='k-means++',
            n_init=10,
            max_iter=300,
            random_state=42
        )
        labels = self.kmeans.fit_predict(features)
        
        return labels
    
    def raffiner_dbscan(self, features: np.ndarray, labels_kmeans: np.ndarray) -> np.ndarray:
        """
        Raffine les clusters avec DBSCAN pour détecter les outliers
        
        Args:
            features: Features normalisées
            labels_kmeans: Labels issus de K-Means
            
        Returns:
            Labels raffinés (outliers = -1)
        """
        self.dbscan = DBSCAN(eps=self.eps, min_samples=self.min_samples)
        labels_dbscan = self.dbscan.fit_predict(features)
        
        # Les outliers de DBSCAN (-1) sont conservés
        # Les autres suivent les labels K-Means
        labels_raffines = np.where(labels_dbscan == -1, -1, labels_kmeans)
        
        return labels_raffines
    
    def calculer_metriques(self, features: np.ndarray, labels: np.ndarray) -> Dict[str, float]:
        """
        Calcule les métriques de validation du clustering
        
        Args:
            features: Features normalisées
            labels: Labels des clusters
            
        Returns:
            Dictionnaire des métriques
        """
        # Filtrer les outliers pour le calcul des métriques
        mask = labels != -1
        features_clean = features[mask]
        labels_clean = labels[mask]
        
        if len(np.unique(labels_clean)) < 2:
            return {
                'silhouette_score': 0.0,
                'davies_bouldin_index': 999.0,
                'inertie': 0.0
            }
        
        silhouette = silhouette_score(features_clean, labels_clean)
        davies_bouldin = davies_bouldin_score(features_clean, labels_clean)
        inertie = self.kmeans.inertia_ if self.kmeans else 0.0
        
        return {
            'silhouette_score': float(silhouette),
            'davies_bouldin_index': float(davies_bouldin),
            'inertie': float(inertie)
        }
    
    def profiler_clusters(self, df: pd.DataFrame, labels: np.ndarray) -> List[GroupeTARL]:
        """
        Crée le profil détaillé de chaque cluster
        
        Args:
            df: DataFrame original avec toutes les données
            labels: Labels des clusters
            
        Returns:
            Liste des groupes TARL profilés
        """
        df['cluster'] = labels
        groupes = []
        
        # Pour chaque cluster (sauf outliers)
        for cluster_id in range(self.k):
            cluster_data = df[df['cluster'] == cluster_id]
            
            if len(cluster_data) == 0:
                continue
            
            # Calcul des scores moyens par axe
            scores_axes = {
                'numeration': cluster_data['score_numeration'].mean(),
                'calcul': cluster_data['score_calcul'].mean(),
                'mesures': cluster_data['score_mesures'].mean(),
                'geometrie': cluster_data['score_geometrie'].mean(),
                'donnees': cluster_data['score_donnees'].mean(),
                'problemes': cluster_data['score_problemes'].mean()
            }
            
            # Identifier lacunes (scores les plus faibles)
            scores_sorted = sorted(scores_axes.items(), key=lambda x: x[1])
            lacunes = [
                AxeCompetence[axe.upper()] 
                for axe, _ in scores_sorted[:2]  # 2 plus faibles
            ]
            
            # Identifier forces (scores les plus élevés)
            forces = [
                AxeCompetence[axe.upper()] 
                for axe, _ in scores_sorted[-2:]  # 2 plus forts
            ]
            
            # Score moyen global
            score_moyen = cluster_data[
                ['score_numeration', 'score_calcul', 'score_mesures', 
                 'score_geometrie', 'score_donnees', 'score_problemes']
            ].mean().mean()
            
            # Déterminer niveau TARL
            if score_moyen >= 85:
                niveau = NiveauTARL.EXCELLENT
            elif score_moyen >= 70:
                niveau = NiveauTARL.AVANCE
            elif score_moyen >= 50:
                niveau = NiveauTARL.INTERMEDIAIRE
            else:
                niveau = NiveauTARL.DEBUTANT
            
            # Centroïde
            centroide = self.kmeans.cluster_centers_[cluster_id]
            
            groupe = GroupeTARL(
                cluster_id=cluster_id,
                niveau_tarl=niveau,
                eleves_ids=cluster_data['eleve_id'].tolist(),
                centroide=centroide,
                score_moyen=float(score_moyen),
                ecart_type=float(cluster_data[
                    ['score_numeration', 'score_calcul', 'score_mesures', 
                     'score_geometrie', 'score_donnees', 'score_problemes']
                ].values.std()),
                lacunes_principales=lacunes,
                forces_principales=forces
            )
            
            groupes.append(groupe)
        
        return groupes
    
    def executer(self, profils: List[ProfilEleve]) -> Tuple[List[GroupeTARL], Dict[str, float], List[int]]:
        """
        Exécute le pipeline complet de clustering
        
        Args:
            profils: Liste des profils d'élèves
            
        Returns:
            Tuple (groupes_tarl, metriques, outliers_ids)
        """
        # 1. Préparation des données
        features, df = self.preparer_donnees(profils)
        
        # 2. K-Means clustering
        labels_kmeans = self.clustering_kmeans(features)
        
        # 3. Raffinement DBSCAN
        labels_finaux = self.raffiner_dbscan(features, labels_kmeans)
        
        # 4. Calcul des métriques
        metriques = self.calculer_metriques(features, labels_finaux)
        
        # 5. Profilage des clusters
        groupes = self.profiler_clusters(df, labels_finaux)
        
        # 6. Identifier les outliers
        outliers_mask = labels_finaux == -1
        outliers_ids = df[outliers_mask]['eleve_id'].tolist()
        
        return groupes, metriques, outliers_ids

# ============================================================================
# CLASSE: SYSTÈME DE RECOMMANDATION
# ============================================================================

class RecommendationEngine:
    """
    Système de recommandation hybride (Collaborative + Content-Based)
    pour proposer des contenus pédagogiques adaptés
    """
    
    def __init__(self):
        self.weights = {
            'pertinence_lacunes': 0.4,
            'difficulte_adaptee': 0.3,
            'succes_groupes_similaires': 0.2,
            'nouveaute': 0.1
        }
    
    def calculer_pertinence_lacunes(
        self, 
        lacunes_groupe: List[AxeCompetence],
        axe_contenu: AxeCompetence
    ) -> float:
        """
        Calcule la pertinence d'un contenu par rapport aux lacunes du groupe
        
        Args:
            lacunes_groupe: Liste des axes où le groupe a des lacunes
            axe_contenu: Axe de compétence du contenu
            
        Returns:
            Score de pertinence (0.0 à 1.0)
        """
        if axe_contenu in lacunes_groupe:
            # Si le contenu cible une lacune principale
            position = lacunes_groupe.index(axe_contenu)
            return 1.0 - (position * 0.2)  # 1ère lacune=1.0, 2ème=0.8, etc.
        return 0.3  # Score de base si pas une lacune directe
    
    def calculer_difficulte_adaptee(
        self,
        niveau_groupe: NiveauTARL,
        niveau_contenu: NiveauTARL,
        difficulte_contenu: str
    ) -> float:
        """
        Évalue si la difficulté du contenu est adaptée au niveau du groupe
        
        Args:
            niveau_groupe: Niveau TARL du groupe
            niveau_contenu: Niveau TARL cible du contenu
            difficulte_contenu: 'FACILE', 'MOYEN', 'DIFFICILE'
            
        Returns:
            Score d'adéquation (0.0 à 1.0)
        """
        # Correspondance exacte du niveau TARL
        if niveau_groupe.value == niveau_contenu.value:
            if difficulte_contenu == 'MOYEN':
                return 1.0
            elif difficulte_contenu == 'FACILE':
                return 0.8
            else:  # DIFFICILE
                return 0.7
        
        # Niveau contenu = niveau groupe + 1 (léger challenge)
        elif niveau_contenu.value == niveau_groupe.value + 1:
            if difficulte_contenu == 'FACILE':
                return 0.9
            elif difficulte_contenu == 'MOYEN':
                return 0.7
            else:
                return 0.5
        
        # Niveau contenu = niveau groupe - 1 (révision)
        elif niveau_contenu.value == niveau_groupe.value - 1:
            if difficulte_contenu == 'DIFFICILE':
                return 0.8
            else:
                return 0.6
        
        # Trop grand écart
        else:
            return 0.2
    
    def calculer_succes_similaires(
        self,
        historique_contenus: List[int],
        contenu_id: int,
        matrice_similarite: Optional[np.ndarray] = None
    ) -> float:
        """
        Calcule le score basé sur le succès de contenus similaires
        (Collaborative Filtering)
        
        Args:
            historique_contenus: IDs des contenus déjà utilisés par le groupe
            contenu_id: ID du contenu candidat
            matrice_similarite: Matrice de similarité entre contenus (optionnelle)
            
        Returns:
            Score de succès prédit (0.0 à 1.0)
        """
        if matrice_similarite is None or contenu_id not in historique_contenus:
            return 0.5  # Score neutre si pas d'historique
        
        # Calcul de la similarité moyenne avec les contenus déjà utilisés
        similarities = [
            matrice_similarite[contenu_id][hist_id] 
            for hist_id in historique_contenus 
            if hist_id in matrice_similarite[contenu_id]
        ]
        
        return np.mean(similarities) if similarities else 0.5
    
    def calculer_nouveaute(
        self,
        historique_contenus: List[int],
        contenu_id: int
    ) -> float:
        """
        Favorise légèrement les contenus non encore utilisés
        
        Args:
            historique_contenus: IDs des contenus déjà utilisés
            contenu_id: ID du contenu candidat
            
        Returns:
            Score de nouveauté (0.0 à 1.0)
        """
        return 1.0 if contenu_id not in historique_contenus else 0.3
    
    def recommander(
        self,
        groupe: GroupeTARL,
        contenus_disponibles: List[Dict],
        historique_contenus: List[int],
        top_k: int = 10
    ) -> List[Recommandation]:
        """
        Génère les recommandations de contenu pour un groupe
        
        Args:
            groupe: Groupe TARL
            contenus_disponibles: Liste des contenus disponibles (dicts)
            historique_contenus: Contenus déjà utilisés par le groupe
            top_k: Nombre de recommandations à retourner
            
        Returns:
            Liste des top_k recommandations
        """
        recommandations = []
        
        for contenu in contenus_disponibles:
            # Calcul des composantes du score
            pertinence = self.calculer_pertinence_lacunes(
                groupe.lacunes_principales,
                AxeCompetence[contenu['axe_competence']]
            )
            
            difficulte = self.calculer_difficulte_adaptee(
                groupe.niveau_tarl,
                NiveauTARL[contenu['niveau_tarl']],
                contenu['difficulte']
            )
            
            succes = self.calculer_succes_similaires(
                historique_contenus,
                contenu['id']
            )
            
            nouveaute = self.calculer_nouveaute(
                historique_contenus,
                contenu['id']
            )
            
            # Score hybride pondéré
            score_final = (
                self.weights['pertinence_lacunes'] * pertinence +
                self.weights['difficulte_adaptee'] * difficulte +
                self.weights['succes_groupes_similaires'] * succes +
                self.weights['nouveaute'] * nouveaute
            )
            
            # Génération de l'explication
            if pertinence > 0.8:
                explication = f"Ce contenu cible directement la lacune principale du groupe ({contenu['axe_competence']})."
            elif difficulte > 0.8:
                explication = f"Difficulté parfaitement adaptée au niveau {groupe.niveau_tarl.name}."
            else:
                explication = f"Contenu recommandé pour renforcer les compétences du groupe."
            
            composantes = {
                'pertinence_lacunes': round(pertinence, 4),
                'difficulte_adaptee': round(difficulte, 4),
                'succes_groupes_similaires': round(succes, 4),
                'nouveaute': round(nouveaute, 4)
            }
            
            recommandations.append(
                Recommandation(
                    contenu_id=contenu['id'],
                    score=round(score_final, 4),
                    composantes=composantes,
                    explication=explication,
                    ordre=0  # Sera mis à jour après tri
                )
            )
        
        # Trier par score décroissant et prendre le top K
        recommandations_sorted = sorted(
            recommandations, 
            key=lambda r: r.score, 
            reverse=True
        )[:top_k]
        
        # Mettre à jour les ordres
        for i, reco in enumerate(recommandations_sorted):
            reco.ordre = i + 1
        
        return recommandations_sorted

# ============================================================================
# CLASSE: PRÉDICTION DE PROGRESSION
# ============================================================================

class ProgressionPredictor:
    """
    Modèle de prédiction de la progression des élèves
    Utilise Random Forest pour prédire la probabilité de progression
    """
    
    def __init__(self):
        self.model_classifier = RandomForestClassifier(
            n_estimators=100,
            max_depth=10,
            random_state=42
        )
        self.model_regressor = RandomForestRegressor(
            n_estimators=100,
            max_depth=10,
            random_state=42
        )
        self.scaler = StandardScaler()
        self.is_fitted = False
    
    def preparer_features(self, historique: List[Dict]) -> np.ndarray:
        """
        Prépare les features pour la prédiction
        
        Args:
            historique: Liste des tests passés avec scores
            
        Returns:
            Vecteur de features
        """
        if len(historique) < 2:
            raise ValueError("Au moins 2 tests nécessaires pour prédiction")
        
        # Extraction des features
        scores = [h['score_global'] for h in historique]
        niveaux = [h['niveau_tarl'] for h in historique]
        
        # Features calculées
        score_actuel = scores[-1]
        score_precedent = scores[-2]
        progression_recente = score_actuel - score_precedent
        progression_moyenne = (scores[-1] - scores[0]) / len(scores)
        tendance = 1 if progression_recente > 0 else (-1 if progression_recente < 0 else 0)
        niveau_actuel = niveaux[-1]
        
        features = np.array([
            score_actuel,
            score_precedent,
            progression_recente,
            progression_moyenne,
            tendance,
            niveau_actuel,
            len(historique)  # Nombre de tests passés
        ])
        
        return features.reshape(1, -1)
    
    def predire(
        self,
        historique: List[Dict],
        engagement: Dict[str, float]
    ) -> Dict[str, any]:
        """
        Prédit la progression d'un élève
        
        Args:
            historique: Historique des tests
            engagement: Métriques d'engagement (taux_participation, temps, etc.)
            
        Returns:
            Dictionnaire des prédictions
        """
        # Préparer les features
        features = self.preparer_features(historique)
        
        # Ajouter les features d'engagement
        features_complete = np.concatenate([
            features,
            [[
                engagement.get('taux_participation', 0.5),
                engagement.get('temps_hebdomadaire', 60),
                engagement.get('taux_completion', 0.5)
            ]]
        ], axis=1)
        
        # Normalisation
        if not self.is_fitted:
            # Si modèle pas encore entraîné, estimation basique
            score_actuel = historique[-1]['score_global']
            progression_recente = historique[-1]['score_global'] - historique[-2]['score_global']
            
            # Prédiction simple basée sur la tendance
            if progression_recente > 5:
                proba_progression = min(0.8, score_actuel / 100 + 0.3)
                temps_estime = max(14, 30 - int(progression_recente * 2))
            elif progression_recente > 0:
                proba_progression = min(0.6, score_actuel / 100 + 0.2)
                temps_estime = max(21, 45 - int(progression_recente))
            else:
                proba_progression = max(0.2, score_actuel / 100 - 0.1)
                temps_estime = 60
            
            score_predit_1_mois = min(100, score_actuel + progression_recente * 1.5)
            
            # Risque de décrochage
            if engagement.get('taux_participation', 1.0) < 0.5 or progression_recente < -5:
                risque = "ELEVE"
            elif engagement.get('taux_participation', 1.0) < 0.7 or progression_recente < 0:
                risque = "MOYEN"
            else:
                risque = "FAIBLE"
            
            confiance = 0.65  # Confiance moyenne sans modèle entraîné
        
        else:
            # Utiliser le modèle entraîné
            proba_progression = self.model_classifier.predict_proba(features_complete)[0][1]
            score_predit_1_mois = self.model_regressor.predict(features_complete)[0]
            temps_estime = int(30 / max(proba_progression, 0.1))
            
            # Risque basé sur features
            if engagement.get('taux_participation', 1.0) < 0.5:
                risque = "ELEVE"
            elif proba_progression < 0.3:
                risque = "MOYEN"
            else:
                risque = "FAIBLE"
            
            confiance = 0.85
        
        # Recommandations
        recommandations = []
        if proba_progression > 0.7:
            recommandations.append("Continuer sur cette lancée avec exercices réguliers")
        else:
            recommandations.append("Intensifier la pratique quotidienne (15-20 min/jour)")
        
        if risque in ["MOYEN", "ELEVE"]:
            recommandations.append("Planifier une séance de soutien individualisé")
        
        # Features importance (simulé si modèle pas entraîné)
        features_importance = {
            'progression_recente': 0.35,
            'taux_participation': 0.25,
            'score_actuel': 0.20,
            'temps_hebdomadaire': 0.15,
            'taux_completion': 0.05
        }
        
        return {
            'probabilite_progression_niveau_suivant': round(proba_progression, 2),
            'temps_estime_progression_jours': temps_estime,
            'score_predit_1_mois': round(score_predit_1_mois, 1),
            'risque_decrochage': risque,
            'confiance': round(confiance, 2),
            'recommandations': recommandations,
            'features_importance': features_importance
        }

# ============================================================================
# CLASSE: GÉNÉRATEUR DE FEEDBACKS
# ============================================================================

class FeedbackGenerator:
    """
    Génère des feedbacks personnalisés et constructifs pour les élèves
    """
    
    def __init__(self, langue: str = 'fr'):
        """
        Args:
            langue: 'fr' pour français, 'ar' pour arabe
        """
        self.langue = langue
        
        # Templates de feedbacks en français
        self.templates_fr = {
            'encouragement_excellent': [
                "Excellent travail ! Tu es exceptionnel ! 🌟",
                "Bravo ! Tu maîtrises parfaitement ce domaine ! 👏",
                "Incroyable ! Continue comme ça, tu es sur la bonne voie ! 🚀"
            ],
            'encouragement_bon': [
                "Très bien ! Tu fais de beaux progrès ! 👍",
                "Bon travail ! Continue tes efforts ! 💪",
                "C'est bien ! Tu es en bonne voie ! ✅"
            ],
            'encouragement_moyen': [
                "C'est un bon début ! Avec un peu plus de pratique, tu vas y arriver ! 💡",
                "Pas mal ! Continue à t'entraîner pour progresser ! 📈",
                "Tu es sur la bonne voie ! Encore un petit effort ! 🎯"
            ],
            'encouragement_faible': [
                "Ne te décourage pas ! Chaque petit pas compte ! 🌱",
                "Continue d'essayer ! Tu vas progresser ! 💪",
                "Avec de la pratique, tu vas y arriver ! 🔥"
            ],
            'conseil_calcul': "Entraîne-toi 10 minutes par jour sur les opérations de base.",
            'conseil_numeration': "Révise la valeur positionnelle des nombres.",
            'conseil_geometrie': "Utilise tes instruments pour tracer avec précision.",
            'conseil_mesures': "Pratique les conversions d'unités régulièrement.",
            'conseil_donnees': "Apprends à lire et interpréter les tableaux et graphiques.",
            'conseil_problemes': "Identifie bien les données importantes avant de calculer."
        }
        
        # Templates en arabe
        self.templates_ar = {
            'encouragement_excellent': [
                "عمل ممتاز! أنت استثنائي! 🌟",
                "برافو! أنت تتقن هذا المجال تماما! 👏",
                "رائع! استمر هكذا، أنت على الطريق الصحيح! 🚀"
            ],
            'encouragement_bon': [
                "جيد جدا! أنت تحرز تقدما جميلا! 👍",
                "عمل جيد! واصل جهودك! 💪",
                "هذا جيد! أنت في الطريق الصحيح! ✅"
            ],
            'encouragement_moyen': [
                "هذه بداية جيدة! مع المزيد من الممارسة ستنجح! 💡",
                "ليس سيئا! استمر في التدريب للتقدم! 📈",
                "أنت على الطريق الصحيح! جهد صغير آخر! 🎯"
            ],
            'encouragement_faible': [
                "لا تثبط عزيمتك! كل خطوة صغيرة مهمة! 🌱",
                "استمر في المحاولة! ستتقدم! 💪",
                "مع الممارسة ستنجح! 🔥"
            ],
            'conseil_calcul': "تدرب 10 دقائق يوميا على العمليات الأساسية.",
            'conseil_numeration': "راجع القيمة المكانية للأرقام.",
            'conseil_geometrie': "استخدم أدواتك للرسم بدقة.",
            'conseil_mesures': "مارس تحويل الوحدات بانتظام.",
            'conseil_donnees': "تعلم قراءة وتفسير الجداول والرسوم البيانية.",
            'conseil_problemes': "حدد البيانات المهمة قبل الحساب."
        }
    
    def generer_feedback_global(
        self,
        score_total: float,
        progression: bool,
        niveau_tarl: str
    ) -> str:
        """
        Génère le feedback global sur le test
        
        Args:
            score_total: Score total obtenu (0-100)
            progression: True si l'élève a progressé de niveau
            niveau_tarl: Niveau TARL actuel
            
        Returns:
            Message de feedback global
        """
        templates = self.templates_ar if self.langue == 'ar' else self.templates_fr
        
        if score_total >= 85:
            msg = np.random.choice(templates['encouragement_excellent'])
        elif score_total >= 70:
            msg = np.random.choice(templates['encouragement_bon'])
        elif score_total >= 50:
            msg = np.random.choice(templates['encouragement_moyen'])
        else:
            msg = np.random.choice(templates['encouragement_faible'])
        
        if progression:
            if self.langue == 'ar':
                msg += f" لقد تقدمت إلى المستوى {niveau_tarl}!"
            else:
                msg += f" Tu as progressé au niveau {niveau_tarl} !"
        
        return msg
    
    def generer_feedback_par_axe(
        self,
        scores: Dict[str, float]
    ) -> Dict[str, str]:
        """
        Génère des feedbacks spécifiques par axe de compétence
        
        Args:
            scores: Dictionnaire {axe: score}
            
        Returns:
            Dictionnaire {axe: feedback}
        """
        feedbacks = {}
        templates = self.templates_ar if self.langue == 'ar' else self.templates_fr
        
        for axe, score in scores.items():
            axe_lower = axe.lower()
            
            if score >= 80:
                if self.langue == 'ar':
                    feedbacks[axe] = f"ممتاز! أنت تتقن {axe} جيدا."
                else:
                    feedbacks[axe] = f"Excellent ! Tu maîtrises bien {axe}."
            elif score >= 60:
                if self.langue == 'ar':
                    feedbacks[axe] = f"جيد في {axe}. يمكنك التحسن أكثر."
                else:
                    feedbacks[axe] = f"Bien en {axe}. Tu peux encore t'améliorer."
            else:
                conseil_key = f'conseil_{axe_lower}'
                conseil = templates.get(conseil_key, "")
                if self.langue == 'ar':
                    feedbacks[axe] = f"يحتاج {axe} إلى مزيد من التدريب. {conseil}"
                else:
                    feedbacks[axe] = f"{axe} a besoin de plus d'entraînement. {conseil}"
        
        return feedbacks
    
    def generer_conseils_personnalises(
        self,
        lacunes: List[str],
        forces: List[str]
    ) -> List[str]:
        """
        Génère des conseils personnalisés basés sur le profil
        
        Args:
            lacunes: Liste des axes faibles
            forces: Liste des axes forts
            
        Returns:
            Liste de conseils
        """
        conseils = []
        templates = self.templates_ar if self.langue == 'ar' else self.templates_fr
        
        for lacune in lacunes[:2]:  # Max 2 lacunes
            conseil_key = f'conseil_{lacune.lower()}'
            if conseil_key in templates:
                conseils.append(templates[conseil_key])
        
        if forces:
            if self.langue == 'ar':
                conseils.append(f"استخدم قوتك في {forces[0]} لتعزيز المجالات الأخرى.")
            else:
                conseils.append(f"Utilise ta force en {forces[0]} pour renforcer les autres domaines.")
        
        return conseils
    
    def generer_feedback_complet(
        self,
        resultat_test: Dict
    ) -> Dict[str, any]:
        """
        Génère un feedback complet et structuré
        
        Args:
            resultat_test: Dictionnaire complet du résultat
            
        Returns:
            Dictionnaire de feedback structuré
        """
        feedback_global = self.generer_feedback_global(
            resultat_test['score_total'],
            resultat_test.get('progression', False),
            resultat_test.get('niveau_tarl', 'INTERMEDIAIRE')
        )
        
        scores_axes = {
            'NUMERATION': resultat_test.get('score_numeration', 0),
            'CALCUL': resultat_test.get('score_calcul', 0),
            'MESURES': resultat_test.get('score_mesures', 0),
            'GEOMETRIE': resultat_test.get('score_geometrie', 0),
            'DONNEES': resultat_test.get('score_donnees', 0),
            'PROBLEMES': resultat_test.get('score_problemes', 0)
        }
        
        feedback_par_axe = self.generer_feedback_par_axe(scores_axes)
        
        # Identifier lacunes et forces
        scores_sorted = sorted(scores_axes.items(), key=lambda x: x[1])
        lacunes = [axe for axe, _ in scores_sorted[:2]]
        forces = [axe for axe, _ in scores_sorted[-2:]]
        
        conseils = self.generer_conseils_personnalises(lacunes, forces)
        
        if self.langue == 'ar':
            prochaine_etape = f"ركز على تمارين {lacunes[0]} لتحسين مهاراتك."
            ton = "مشجع"
        else:
            prochaine_etape = f"Concentre-toi sur les exercices de {lacunes[0]} pour améliorer tes compétences."
            ton = "ENCOURAGEANT"
        
        return {
            'feedback_global': feedback_global,
            'feedback_par_axe': feedback_par_axe,
            'conseils_personnalises': conseils,
            'prochaine_etape': prochaine_etape,
            'ton': ton
        }

# ============================================================================
# EXEMPLE D'UTILISATION
# ============================================================================

if __name__ == "__main__":
    print("=" * 80)
    print("DÉMONSTRATION DES ALGORITHMES IA - PLATEFORME TARL")
    print("=" * 80)
    
    # ========================================================================
    # 1. CLUSTERING - FORMATION DES GROUPES TARL
    # ========================================================================
    print("\n[1] CLUSTERING - Formation des groupes TARL")
    print("-" * 80)
    
    # Données d'exemple (28 élèves d'une classe CE3)
    profils_exemple = [
        ProfilEleve(1, 85, 90, 82, 88, 80, 87, 95, 0.10, 0.05, 3),
        ProfilEleve(2, 88, 92, 85, 90, 82, 89, 90, 0.08, 0.04, 3),
        ProfilEleve(3, 75, 78, 72, 80, 68, 76, 110, 0.20, 0.10, 2),
        ProfilEleve(4, 72, 70, 75, 78, 65, 74, 115, 0.22, 0.12, 2),
        ProfilEleve(5, 70, 68, 72, 75, 62, 71, 120, 0.25, 0.15, 2),
        ProfilEleve(6, 55, 52, 58, 60, 48, 56, 140, 0.35, 0.25, 1),
        ProfilEleve(7, 52, 50, 55, 58, 45, 54, 145, 0.38, 0.28, 1),
        ProfilEleve(8, 42, 38, 45, 48, 35, 44, 160, 0.45, 0.35, 0),
        # ... (ajouter plus d'élèves pour un test réaliste)
    ]
    
    # Initialiser et exécuter le clustering
    clustering = ClusteringEngine(k=4, eps=0.5, min_samples=2)
    groupes, metriques, outliers = clustering.executer(profils_exemple)
    
    print(f"Nombre de groupes formés: {len(groupes)}")
    print(f"Métriques de qualité:")
    print(f"  - Silhouette Score: {metriques['silhouette_score']:.3f}")
    print(f"  - Davies-Bouldin Index: {metriques['davies_bouldin_index']:.3f}")
    print(f"  - Outliers détectés: {len(outliers)}")
    
    print("\nDétail des groupes:")
    for groupe in groupes:
        print(f"\n  Groupe {groupe.cluster_id} - {groupe.niveau_tarl.name}")
        print(f"    Nombre d'élèves: {len(groupe.eleves_ids)}")
        print(f"    Score moyen: {groupe.score_moyen:.1f}")
        print(f"    Lacunes: {[axe.name for axe in groupe.lacunes_principales]}")
        print(f"    Forces: {[axe.name for axe in groupe.forces_principales]}")
    
    # ========================================================================
    # 2. RECOMMANDATION - Proposition de contenus
    # ========================================================================
    print("\n[2] SYSTÈME DE RECOMMANDATION")
    print("-" * 80)
    
    # Contenus disponibles (exemple)
    contenus_exemple = [
        {
            'id': 501,
            'titre': 'Multiplication à 2 chiffres',
            'axe_competence': 'CALCUL',
            'niveau_tarl': 'INTERMEDIAIRE',
            'difficulte': 'MOYEN'
        },
        {
            'id': 502,
            'titre': 'Fractions simples',
            'axe_competence': 'NUMERATION',
            'niveau_tarl': 'AVANCE',
            'difficulte': 'MOYEN'
        },
        {
            'id': 503,
            'titre': 'Périmètre des figures',
            'axe_competence': 'MESURES',
            'niveau_tarl': 'INTERMEDIAIRE',
            'difficulte': 'FACILE'
        }
    ]
    
    # Recommander pour le premier groupe
    if groupes:
        recommender = RecommendationEngine()
        recommandations = recommender.recommander(
            groupes[0],
            contenus_exemple,
            historique_contenus=[],
            top_k=3
        )
        
        print(f"Top 3 recommandations pour le groupe {groupes[0].niveau_tarl.name}:")
        for reco in recommandations:
            print(f"\n  #{reco.ordre} - Contenu ID {reco.contenu_id}")
            print(f"    Score: {reco.score:.3f}")
            print(f"    Explication: {reco.explication}")
            print(f"    Composantes: {reco.composantes}")
    
    # ========================================================================
    # 3. PRÉDICTION - Progression d'un élève
    # ========================================================================
    print("\n[3] PRÉDICTION DE PROGRESSION")
    print("-" * 80)
    
    historique_exemple = [
        {'date': '2024-09-01', 'score_global': 60, 'niveau_tarl': 1},
        {'date': '2024-09-15', 'score_global': 65, 'niveau_tarl': 1},
        {'date': '2024-10-01', 'score_global': 72, 'niveau_tarl': 2}
    ]
    
    engagement_exemple = {
        'taux_participation': 0.95,
        'temps_hebdomadaire': 120,
        'taux_completion': 0.88
    }
    
    predictor = ProgressionPredictor()
    prediction = predictor.predire(historique_exemple, engagement_exemple)
    
    print(f"Prédictions pour l'élève:")
    print(f"  - Probabilité de progression: {prediction['probabilite_progression_niveau_suivant'] * 100:.0f}%")
    print(f"  - Temps estimé: {prediction['temps_estime_progression_jours']} jours")
    print(f"  - Score prédit dans 1 mois: {prediction['score_predit_1_mois']:.1f}")
    print(f"  - Risque de décrochage: {prediction['risque_decrochage']}")
    print(f"  - Confiance: {prediction['confiance'] * 100:.0f}%")
    print(f"  - Recommandations:")
    for reco in prediction['recommandations']:
        print(f"    • {reco}")
    
    # ========================================================================
    # 4. FEEDBACK - Génération personnalisée
    # ========================================================================
    print("\n[4] GÉNÉRATION DE FEEDBACKS")
    print("-" * 80)
    
    resultat_test_exemple = {
        'score_total': 72.5,
        'progression': True,
        'niveau_tarl': 'AVANCE',
        'score_numeration': 75,
        'score_calcul': 68,
        'score_mesures': 72,
        'score_geometrie': 80,
        'score_donnees': 65,
        'score_problemes': 75
    }
    
    # Feedback en français
    feedback_gen_fr = FeedbackGenerator(langue='fr')
    feedback_fr = feedback_gen_fr.generer_feedback_complet(resultat_test_exemple)
    
    print("Feedback en Français:")
    print(f"  Global: {feedback_fr['feedback_global']}")
    print(f"  Par axe:")
    for axe, msg in feedback_fr['feedback_par_axe'].items():
        print(f"    - {axe}: {msg}")
    print(f"  Conseils:")
    for conseil in feedback_fr['conseils_personnalises']:
        print(f"    • {conseil}")
    print(f"  Prochaine étape: {feedback_fr['prochaine_etape']}")
    
    # Feedback en arabe
    print("\nFeedback en Arabe:")
    feedback_gen_ar = FeedbackGenerator(langue='ar')
    feedback_ar = feedback_gen_ar.generer_feedback_complet(resultat_test_exemple)
    print(f"  Global: {feedback_ar['feedback_global']}")
    
    print("\n" + "=" * 80)
    print("DÉMONSTRATION TERMINÉE")
    print("=" * 80)

