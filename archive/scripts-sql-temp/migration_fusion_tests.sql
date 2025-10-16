-- ============================================================================
-- MIGRATION : FUSION DES TESTS DE PLACEMENT ET TESTS DIAGNOSTIQUES
-- ============================================================================
-- Date : 12 octobre 2025
-- Objectif : Fusionner les deux systèmes en un seul système de tests détaillés
-- 
-- STRATÉGIE :
-- 1. Enrichir placement_tests avec les fonctionnalités diagnostiques
-- 2. Ajouter des domaines d'évaluation aux tests de placement
-- 3. Migrer le contenu du test diagnostique vers le système placement
-- 4. Conserver toutes les données existantes
-- ============================================================================

BEGIN;

-- ============================================================================
-- ÉTAPE 1 : SAUVEGARDE DES DONNÉES EXISTANTES
-- ============================================================================

-- Créer une table de sauvegarde des tests de placement actuels
CREATE TABLE IF NOT EXISTS backup_placement_tests_20251012 AS 
SELECT * FROM placement_tests;

CREATE TABLE IF NOT EXISTS backup_placement_test_objectives_20251012 AS 
SELECT * FROM placement_test_objectives;

CREATE TABLE IF NOT EXISTS backup_placement_test_questions_20251012 AS 
SELECT * FROM placement_test_questions;

-- ============================================================================
-- ÉTAPE 2 : ENRICHIR placement_tests AVEC FONCTIONNALITÉS DIAGNOSTIQUES
-- ============================================================================

-- Ajouter une colonne pour indiquer si c'est un test avec analyse par domaines
ALTER TABLE placement_tests 
ADD COLUMN IF NOT EXISTS has_domain_analysis BOOLEAN DEFAULT false;

-- Ajouter des colonnes pour les métadonnées diagnostiques
ALTER TABLE placement_tests 
ADD COLUMN IF NOT EXISTS total_points INTEGER DEFAULT 100;

-- Ajouter un commentaire sur le type de test
ALTER TABLE placement_tests 
ADD COLUMN IF NOT EXISTS test_type VARCHAR(50) DEFAULT 'placement';
-- Valeurs possibles : 'placement', 'diagnostic', 'both'

COMMENT ON COLUMN placement_tests.has_domain_analysis IS 
'Indique si le test inclut une analyse détaillée par domaines de compétence';

COMMENT ON COLUMN placement_tests.test_type IS 
'Type de test : placement (niveau général), diagnostic (analyse détaillée), both (les deux)';

-- ============================================================================
-- ÉTAPE 3 : CRÉER LA TABLE DES DOMAINES POUR PLACEMENT_TESTS
-- ============================================================================

-- Créer une table pour les domaines d'évaluation liés aux tests de placement
CREATE TABLE IF NOT EXISTS placement_test_domains (
    id BIGSERIAL PRIMARY KEY,
    test_id BIGINT NOT NULL,
    code VARCHAR(50) NOT NULL,
    name VARCHAR(100) NOT NULL,
    name_ar VARCHAR(100),
    description TEXT,
    weight_percentage NUMERIC(5,2) DEFAULT 20.00,
    domain_order INTEGER NOT NULL DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT fk_placement_test_domains_test 
        FOREIGN KEY (test_id) REFERENCES placement_tests(id) ON DELETE CASCADE,
    CONSTRAINT unique_test_domain_code UNIQUE (test_id, code)
);

CREATE INDEX idx_placement_test_domains_test_id ON placement_test_domains(test_id);

COMMENT ON TABLE placement_test_domains IS 
'Domaines de compétence évalués dans chaque test de placement (pour analyse diagnostique)';

-- Trigger pour mise à jour automatique
CREATE TRIGGER update_placement_test_domains_updated_at
    BEFORE UPDATE ON placement_test_domains
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- ============================================================================
-- ÉTAPE 4 : ENRICHIR placement_test_objectives AVEC LIEN AUX DOMAINES
-- ============================================================================

-- Ajouter une colonne pour lier les objectifs aux domaines
ALTER TABLE placement_test_objectives 
ADD COLUMN IF NOT EXISTS domain_id BIGINT;

ALTER TABLE placement_test_objectives
ADD CONSTRAINT fk_objectives_domain 
    FOREIGN KEY (domain_id) REFERENCES placement_test_domains(id) ON DELETE SET NULL;

CREATE INDEX IF NOT EXISTS idx_objectives_domain_id ON placement_test_objectives(domain_id);

-- ============================================================================
-- ÉTAPE 5 : ENRICHIR placement_test_questions AVEC DOMAINES
-- ============================================================================

-- Ajouter une colonne domain_id aux questions (peut être différent de l'objectif)
ALTER TABLE placement_test_questions 
ADD COLUMN IF NOT EXISTS domain_id BIGINT;

ALTER TABLE placement_test_questions
ADD CONSTRAINT fk_questions_domain 
    FOREIGN KEY (domain_id) REFERENCES placement_test_domains(id) ON DELETE SET NULL;

CREATE INDEX IF NOT EXISTS idx_questions_domain_id ON placement_test_questions(domain_id);

-- Ajouter une colonne pour les métadonnées diagnostiques
ALTER TABLE placement_test_questions 
ADD COLUMN IF NOT EXISTS diagnostic_metadata JSONB;

COMMENT ON COLUMN placement_test_questions.diagnostic_metadata IS 
'Métadonnées pour l''analyse diagnostique : compétences évaluées, sous-domaines, etc.';

-- ============================================================================
-- ÉTAPE 6 : ENRICHIR placement_test_results AVEC SCORES PAR DOMAINE
-- ============================================================================

-- Créer une table pour stocker les scores par domaine
CREATE TABLE IF NOT EXISTS placement_test_domain_scores (
    id BIGSERIAL PRIMARY KEY,
    result_id BIGINT NOT NULL,
    domain_id BIGINT NOT NULL,
    questions_attempted INTEGER DEFAULT 0,
    questions_correct INTEGER DEFAULT 0,
    score_percentage NUMERIC(5,2),
    domain_passed BOOLEAN DEFAULT false,
    strengths TEXT,
    weaknesses TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT fk_domain_scores_result 
        FOREIGN KEY (result_id) REFERENCES placement_test_results(id) ON DELETE CASCADE,
    CONSTRAINT fk_domain_scores_domain 
        FOREIGN KEY (domain_id) REFERENCES placement_test_domains(id) ON DELETE CASCADE,
    CONSTRAINT unique_result_domain UNIQUE (result_id, domain_id)
);

CREATE INDEX idx_domain_scores_result_id ON placement_test_domain_scores(result_id);
CREATE INDEX idx_domain_scores_domain_id ON placement_test_domain_scores(domain_id);

COMMENT ON TABLE placement_test_domain_scores IS 
'Scores détaillés par domaine de compétence pour chaque test passé';

-- Trigger pour mise à jour automatique
CREATE TRIGGER update_domain_scores_updated_at
    BEFORE UPDATE ON placement_test_domain_scores
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- ============================================================================
-- ÉTAPE 7 : MIGRER LE CONTENU DU TEST DIAGNOSTIQUE VERS PLACEMENT_TESTS
-- ============================================================================

-- Récupérer le test diagnostique existant et le migrer vers placement_tests
INSERT INTO placement_tests (
    subject, 
    level, 
    level_display_name, 
    description, 
    duration_minutes, 
    max_questions, 
    passing_threshold, 
    objectives_count, 
    is_active,
    has_domain_analysis,
    total_points,
    test_type
)
SELECT 
    'maths' as subject,
    target_level as level,
    target_level as level_display_name,
    description,
    duration_minutes,
    total_questions as max_questions,
    70.00 as passing_threshold,
    5 as objectives_count, -- 5 domaines
    is_active,
    true as has_domain_analysis,
    total_points,
    'diagnostic' as test_type
FROM diagnostic_tests
WHERE id = 1
ON CONFLICT DO NOTHING;

-- Récupérer l'ID du test migré
DO $$
DECLARE
    migrated_test_id BIGINT;
BEGIN
    SELECT id INTO migrated_test_id 
    FROM placement_tests 
    WHERE test_type = 'diagnostic' AND level = 'CE6' AND subject = 'maths'
    LIMIT 1;
    
    -- Migrer les domaines
    IF migrated_test_id IS NOT NULL THEN
        INSERT INTO placement_test_domains (
            test_id, code, name, name_ar, description, weight_percentage, domain_order
        )
        SELECT 
            migrated_test_id,
            code,
            name,
            name_ar,
            description,
            weight_percentage,
            ROW_NUMBER() OVER (ORDER BY code)
        FROM diagnostic_domains
        ON CONFLICT (test_id, code) DO NOTHING;
    END IF;
END $$;

-- ============================================================================
-- ÉTAPE 8 : METTRE À JOUR LES TESTS EXISTANTS POUR AJOUTER DES DOMAINES
-- ============================================================================

-- Fonction pour créer automatiquement des domaines standards pour chaque test
DO $$
DECLARE
    test_record RECORD;
    domain_id BIGINT;
BEGIN
    -- Pour chaque test de maths sans domaines, créer 5 domaines standards
    FOR test_record IN 
        SELECT id, subject, level 
        FROM placement_tests 
        WHERE subject = 'maths' 
        AND test_type = 'placement'
        AND NOT EXISTS (
            SELECT 1 FROM placement_test_domains WHERE test_id = placement_tests.id
        )
    LOOP
        -- Domaine 1: Calcul
        INSERT INTO placement_test_domains (test_id, code, name, name_ar, weight_percentage, domain_order)
        VALUES (test_record.id, 'calcul', 'Calcul et Opérations', 'الحساب والعمليات', 20.00, 1);
        
        -- Domaine 2: Numération
        INSERT INTO placement_test_domains (test_id, code, name, name_ar, weight_percentage, domain_order)
        VALUES (test_record.id, 'numeration', 'Numération', 'الأعداد', 20.00, 2);
        
        -- Domaine 3: Géométrie
        INSERT INTO placement_test_domains (test_id, code, name, name_ar, weight_percentage, domain_order)
        VALUES (test_record.id, 'geometrie', 'Géométrie', 'الهندسة', 20.00, 3);
        
        -- Domaine 4: Mesures
        INSERT INTO placement_test_domains (test_id, code, name, name_ar, weight_percentage, domain_order)
        VALUES (test_record.id, 'mesures', 'Grandeurs et Mesures', 'المقادير والقياسات', 20.00, 4);
        
        -- Domaine 5: Problèmes
        INSERT INTO placement_test_domains (test_id, code, name, name_ar, weight_percentage, domain_order)
        VALUES (test_record.id, 'problemes', 'Résolution de Problèmes', 'حل المسائل', 20.00, 5);
        
        -- Mettre à jour le test pour indiquer qu'il a une analyse par domaines
        UPDATE placement_tests 
        SET has_domain_analysis = true,
            test_type = 'both'
        WHERE id = test_record.id;
    END LOOP;
END $$;

-- ============================================================================
-- ÉTAPE 9 : ASSOCIER LES OBJECTIFS EXISTANTS AUX DOMAINES
-- ============================================================================

-- Associer les objectifs aux domaines en fonction de leur titre/description
-- (À personnaliser selon vos besoins spécifiques)

UPDATE placement_test_objectives pto
SET domain_id = ptd.id
FROM placement_test_domains ptd
WHERE pto.test_id = ptd.test_id
AND (
    pto.title ILIKE '%calcul%' OR 
    pto.title ILIKE '%addition%' OR 
    pto.title ILIKE '%soustraction%' OR 
    pto.title ILIKE '%multiplication%' OR
    pto.title ILIKE '%division%' OR
    pto.title ILIKE '%opération%'
)
AND ptd.code = 'calcul';

UPDATE placement_test_objectives pto
SET domain_id = ptd.id
FROM placement_test_domains ptd
WHERE pto.test_id = ptd.test_id
AND (
    pto.title ILIKE '%nombre%' OR 
    pto.title ILIKE '%numération%' OR 
    pto.title ILIKE '%fraction%' OR 
    pto.title ILIKE '%décima%'
)
AND ptd.code = 'numeration';

UPDATE placement_test_objectives pto
SET domain_id = ptd.id
FROM placement_test_domains ptd
WHERE pto.test_id = ptd.test_id
AND (
    pto.title ILIKE '%géométrie%' OR 
    pto.title ILIKE '%forme%' OR 
    pto.title ILIKE '%figure%' OR 
    pto.title ILIKE '%périmètre%' OR
    pto.title ILIKE '%aire%' OR
    pto.title ILIKE '%angle%'
)
AND ptd.code = 'geometrie';

UPDATE placement_test_objectives pto
SET domain_id = ptd.id
FROM placement_test_domains ptd
WHERE pto.test_id = ptd.test_id
AND (
    pto.title ILIKE '%mesure%' OR 
    pto.title ILIKE '%unité%' OR 
    pto.title ILIKE '%conversion%' OR 
    pto.title ILIKE '%longueur%' OR
    pto.title ILIKE '%masse%' OR
    pto.title ILIKE '%capacité%'
)
AND ptd.code = 'mesures';

UPDATE placement_test_objectives pto
SET domain_id = ptd.id
FROM placement_test_domains ptd
WHERE pto.test_id = ptd.test_id
AND (
    pto.title ILIKE '%problème%' OR 
    pto.title ILIKE '%résolution%' OR 
    pto.title ILIKE '%application%'
)
AND ptd.code = 'problemes';

-- ============================================================================
-- ÉTAPE 10 : ASSOCIER LES QUESTIONS AUX DOMAINES
-- ============================================================================

-- Associer les questions aux domaines via leurs objectifs
UPDATE placement_test_questions ptq
SET domain_id = pto.domain_id
FROM placement_test_objectives pto
WHERE ptq.objective_id = pto.id
AND pto.domain_id IS NOT NULL;

-- ============================================================================
-- ÉTAPE 11 : CRÉER DES VUES UTILES
-- ============================================================================

-- Vue pour avoir une vision complète des tests avec domaines
CREATE OR REPLACE VIEW v_tests_with_domains AS
SELECT 
    pt.id as test_id,
    pt.subject,
    pt.level,
    pt.level_display_name,
    pt.test_type,
    pt.has_domain_analysis,
    COUNT(DISTINCT ptd.id) as domains_count,
    COUNT(DISTINCT pto.id) as objectives_count,
    COUNT(DISTINCT ptq.id) as questions_count,
    pt.duration_minutes,
    pt.passing_threshold,
    pt.is_active
FROM placement_tests pt
LEFT JOIN placement_test_domains ptd ON pt.id = ptd.test_id
LEFT JOIN placement_test_objectives pto ON pt.id = pto.test_id
LEFT JOIN placement_test_questions ptq ON pt.id = ptq.test_id
GROUP BY pt.id, pt.subject, pt.level, pt.level_display_name, 
         pt.test_type, pt.has_domain_analysis, pt.duration_minutes, 
         pt.passing_threshold, pt.is_active;

-- Vue pour les résultats détaillés avec scores par domaine
CREATE OR REPLACE VIEW v_detailed_test_results AS
SELECT 
    ptr.id as result_id,
    ptr.student_id,
    pt.subject,
    pt.level,
    ptr.score_percentage as global_score,
    ptr.passed,
    ptds.domain_id,
    ptd.name as domain_name,
    ptd.name_ar as domain_name_ar,
    ptds.score_percentage as domain_score,
    ptds.domain_passed,
    ptds.strengths,
    ptds.weaknesses,
    ptr.test_date
FROM placement_test_results ptr
JOIN placement_tests pt ON ptr.test_id = pt.id
LEFT JOIN placement_test_domain_scores ptds ON ptr.id = ptds.result_id
LEFT JOIN placement_test_domains ptd ON ptds.domain_id = ptd.id;

COMMENT ON VIEW v_tests_with_domains IS 
'Vue complète des tests avec leurs domaines, objectifs et questions';

COMMENT ON VIEW v_detailed_test_results IS 
'Vue complète des résultats avec analyse détaillée par domaine';

-- ============================================================================
-- ÉTAPE 12 : METTRE À JOUR LES MÉTADONNÉES
-- ============================================================================

COMMENT ON TABLE placement_tests IS 
'Tests de placement avec fonctionnalités diagnostiques intégrées. Permet une analyse détaillée par domaines de compétence.';

COMMENT ON TABLE placement_test_domains IS 
'Domaines de compétence évalués dans chaque test. Permet une analyse diagnostique fine des résultats.';

COMMENT ON TABLE placement_test_domain_scores IS 
'Scores détaillés par domaine pour chaque test passé. Permet de suivre précisément les forces et faiblesses.';

-- ============================================================================
-- RÉSUMÉ DE LA MIGRATION
-- ============================================================================

DO $$
DECLARE
    total_tests INTEGER;
    tests_with_domains INTEGER;
    total_domains INTEGER;
    total_objectives INTEGER;
    total_questions INTEGER;
BEGIN
    SELECT COUNT(*) INTO total_tests FROM placement_tests;
    SELECT COUNT(*) INTO tests_with_domains FROM placement_tests WHERE has_domain_analysis = true;
    SELECT COUNT(*) INTO total_domains FROM placement_test_domains;
    SELECT COUNT(*) INTO total_objectives FROM placement_test_objectives;
    SELECT COUNT(*) INTO total_questions FROM placement_test_questions;
    
    RAISE NOTICE '============================================================================';
    RAISE NOTICE 'MIGRATION TERMINÉE AVEC SUCCÈS';
    RAISE NOTICE '============================================================================';
    RAISE NOTICE 'Tests totaux : %', total_tests;
    RAISE NOTICE 'Tests avec analyse par domaines : %', tests_with_domains;
    RAISE NOTICE 'Domaines créés : %', total_domains;
    RAISE NOTICE 'Objectifs : %', total_objectives;
    RAISE NOTICE 'Questions : %', total_questions;
    RAISE NOTICE '============================================================================';
    RAISE NOTICE 'Les tables de sauvegarde ont été créées :';
    RAISE NOTICE '  - backup_placement_tests_20251012';
    RAISE NOTICE '  - backup_placement_test_objectives_20251012';
    RAISE NOTICE '  - backup_placement_test_questions_20251012';
    RAISE NOTICE '============================================================================';
END $$;

COMMIT;

-- ============================================================================
-- POUR ANNULER LA MIGRATION (SI NÉCESSAIRE)
-- ============================================================================
-- ROLLBACK;
-- ou restaurer depuis les backups

