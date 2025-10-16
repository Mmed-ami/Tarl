#!/bin/bash

# Script pour exécuter les tests du service assessment-service
# Usage: ./run-tests.sh [option]

set -e

echo "🧪 Tests Assessment Service - Plateforme TARL"
echo "=============================================="
echo ""

# Fonction pour afficher l'aide
show_help() {
    echo "Usage: ./run-tests.sh [option]"
    echo ""
    echo "Options:"
    echo "  all              Exécuter tous les tests (par défaut)"
    echo "  unit             Exécuter uniquement les tests unitaires"
    echo "  integration      Exécuter uniquement les tests d'intégration"
    echo "  service          Exécuter les tests du service"
    echo "  controller       Exécuter les tests des contrôleurs"
    echo "  repository       Exécuter les tests des repositories"
    echo "  coverage         Générer le rapport de couverture"
    echo "  clean            Nettoyer et exécuter tous les tests"
    echo "  help             Afficher cette aide"
    echo ""
}

# Fonction pour exécuter les tests
run_tests() {
    local test_pattern=$1
    local description=$2
    
    echo "▶️  Exécution: $description"
    echo ""
    
    if [ -z "$test_pattern" ]; then
        mvn test
    else
        mvn test -Dtest="$test_pattern"
    fi
    
    echo ""
    echo "✅ Tests terminés: $description"
    echo ""
}

# Fonction pour générer le rapport de couverture
generate_coverage() {
    echo "📊 Génération du rapport de couverture..."
    echo ""
    
    mvn clean test jacoco:report
    
    echo ""
    echo "✅ Rapport de couverture généré dans: target/site/jacoco/index.html"
    echo ""
    
    # Ouvrir le rapport dans le navigateur (si possible)
    if command -v xdg-open &> /dev/null; then
        echo "🌐 Ouverture du rapport dans le navigateur..."
        xdg-open target/site/jacoco/index.html
    elif command -v open &> /dev/null; then
        echo "🌐 Ouverture du rapport dans le navigateur..."
        open target/site/jacoco/index.html
    fi
}

# Traiter les arguments
case "${1:-all}" in
    all)
        run_tests "" "Tous les tests"
        ;;
    unit)
        run_tests "*Test,!*IntegrationTest" "Tests unitaires"
        ;;
    integration)
        run_tests "*IntegrationTest" "Tests d'intégration"
        ;;
    service)
        run_tests "*ServiceTest" "Tests des services"
        ;;
    controller)
        run_tests "*ControllerTest" "Tests des contrôleurs"
        ;;
    repository)
        run_tests "*RepositoryTest" "Tests des repositories"
        ;;
    coverage)
        generate_coverage
        ;;
    clean)
        echo "🧹 Nettoyage..."
        mvn clean
        echo ""
        run_tests "" "Tous les tests (après nettoyage)"
        ;;
    help)
        show_help
        ;;
    *)
        echo "❌ Option invalide: $1"
        echo ""
        show_help
        exit 1
        ;;
esac

echo "🎉 Terminé!"

