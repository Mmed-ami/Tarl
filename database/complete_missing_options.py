#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Script pour compléter les options manquantes des questions MULTIPLE_CHOICE
"""

import csv
import random
import sys

def complete_comparison_options(option_a, option_b, option_c, option_d):
    """Complète les options pour les questions de comparaison"""
    options = [option_a, option_b, option_c, option_d]
    symbols = ['<', '>', '=', '≠']
    
    # Compléter avec les symboles manquants
    for sym in symbols:
        if sym not in options:
            for i, opt in enumerate(options):
                if opt == '' or opt is None:
                    options[i] = sym
                    break
    
    # Si encore des vides, les remplir
    for i in range(len(options)):
        if options[i] == '' or options[i] is None:
            options[i] = symbols[i % len(symbols)]
    
    return options

def complete_generic_options(correct_answer, option_a, option_b, option_c, option_d, question_text):
    """Complète les options génériques"""
    options = [option_a or '', option_b or '', option_c or '', option_d or '']
    
    # S'assurer que option_a est la réponse correcte
    if not option_a or option_a == '':
        options[0] = correct_answer
    
    # Générer des distracteurs simples
    placeholders = [
        "Option B (incorrecte)",
        "Option C (incorrecte)",
        "Option D (incorrecte)"
    ]
    
    placeholder_idx = 0
    for i in range(1, 4):
        if options[i] == '' or options[i] is None:
            options[i] = placeholders[placeholder_idx]
            placeholder_idx += 1
    
    return options

def main():
    # Configuration pour Windows
    if sys.platform == 'win32':
        import codecs
        sys.stdout = codecs.getwriter('utf-8')(sys.stdout.buffer, 'strict')
    
    print(">>> Completion des options manquantes pour questions MULTIPLE_CHOICE")
    print("=" * 70)
    
    # Lire le fichier CSV
    questions = []
    with open('database/questions_incomplete_options.csv', 'r', encoding='utf-8') as f:
        reader = csv.DictReader(f)
        for row in reader:
            questions.append(row)
    
    print(f"OK  {len(questions)} questions avec options incompletes trouvees")
    print()
    
    # Générer le SQL
    sql_statements = []
    sql_statements.append("-- Script de completion des options manquantes")
    sql_statements.append("-- Genere automatiquement")
    sql_statements.append(f"-- Total de questions a completer: {len(questions)}")
    sql_statements.append("")
    sql_statements.append("BEGIN;")
    sql_statements.append("")
    
    for i, q in enumerate(questions, 1):
        question_id = int(q['id'])
        question_text = q['question_text']
        correct_answer = q['correct_answer']
        option_a = q['option_a'] if q['option_a'] else ''
        option_b = q['option_b'] if q['option_b'] else ''
        option_c = q['option_c'] if q['option_c'] else ''
        option_d = q['option_d'] if q['option_d'] else ''
        
        # Déterminer le type de question
        if any(sym in [option_a, option_b, option_c, correct_answer] for sym in ['<', '>', '=', '≠']):
            # Question de comparaison
            options = complete_comparison_options(option_a, option_b, option_c, option_d)
        else:
            # Question générique
            options = complete_generic_options(correct_answer, option_a, option_b, option_c, option_d, question_text)
        
        # Échapper les apostrophes pour SQL
        options = [opt.replace("'", "''") for opt in options]
        
        # Générer l'UPDATE SQL
        sql = f"""-- Question {i}/{len(questions)}: ID {question_id}
UPDATE questions 
SET 
    option_a = '{options[0]}',
    option_b = '{options[1]}',
    option_c = '{options[2]}',
    option_d = '{options[3]}',
    updated_at = CURRENT_TIMESTAMP
WHERE id = {question_id};
"""
        sql_statements.append(sql)
        
        # Afficher progression
        print(f"OK  [{i:2d}/{len(questions)}] Question {question_id:3d} - Options completees")
    
    sql_statements.append("")
    sql_statements.append("COMMIT;")
    sql_statements.append("")
    sql_statements.append("-- Verification")
    sql_statements.append("SELECT COUNT(*) as total_mcq, ")
    sql_statements.append("       COUNT(CASE WHEN option_a IS NOT NULL AND option_b IS NOT NULL AND option_c IS NOT NULL AND option_d IS NOT NULL THEN 1 END) as avec_4_options")
    sql_statements.append("FROM questions WHERE question_type = 'MULTIPLE_CHOICE';")
    
    # Écrire le fichier SQL
    output_file = 'database/complete_options.sql'
    with open(output_file, 'w', encoding='utf-8') as f:
        f.write('\n'.join(sql_statements))
    
    print()
    print("=" * 70)
    print(f"OK  Script SQL genere: {output_file}")
    print()
    print(">>> Pour appliquer les modifications:")
    print("   Get-Content database/complete_options.sql | docker exec -i tarl_postgres psql -U postgres -d tarl_assessments")
    print()

if __name__ == '__main__':
    main()


