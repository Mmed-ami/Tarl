#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Script pour convertir toutes les questions SHORT_ANSWER en MULTIPLE_CHOICE
en générant automatiquement des options de réponse intelligentes
"""

import csv
import random
import re
import sys

def generate_number_options(correct_answer, difficulty):
    """Génère des options pour les questions numériques"""
    try:
        correct_num = float(correct_answer.replace(',', '.').replace(' ', ''))
        
        options = [correct_answer]
        
        # Générer des distracteurs basés sur la difficulté
        if difficulty == 'FACILE':
            # Erreurs simples : ±1, ±10, etc.
            distractors = [
                str(int(correct_num + 1)),
                str(int(correct_num - 1)),
                str(int(correct_num + 10))
            ]
        elif difficulty == 'MOYENNE':
            # Erreurs plus subtiles
            distractors = [
                str(int(correct_num * 1.1)),  # +10%
                str(int(correct_num * 0.9)),  # -10%
                str(int(correct_num + correct_num * 0.1))
            ]
        else:  # DIFFICILE
            # Erreurs conceptuelles
            distractors = [
                str(int(correct_num * 2)),
                str(int(correct_num / 2)) if correct_num > 2 else str(int(correct_num * 1.5)),
                str(int(correct_num * 1.25))
            ]
        
        # Ajouter les distracteurs uniques
        for d in distractors:
            if d not in options and len(options) < 4:
                options.append(d)
        
        # Si pas assez d'options, en générer aléatoirement
        while len(options) < 4:
            if correct_num < 100:
                new_option = str(int(correct_num + random.randint(-20, 20)))
            else:
                new_option = str(int(correct_num + random.randint(-100, 100)))
            
            if new_option not in options and new_option != '0':
                options.append(new_option)
        
        # Mélanger les options (sauf la première qui est la bonne)
        correct = options[0]
        wrong = options[1:]
        random.shuffle(wrong)
        
        return [correct] + wrong[:3]
        
    except:
        return [correct_answer, "Autre réponse 1", "Autre réponse 2", "Autre réponse 3"]

def generate_decimal_options(correct_answer):
    """Génère des options pour les nombres décimaux"""
    try:
        correct_num = float(correct_answer.replace(',', '.'))
        
        options = [correct_answer]
        
        # Erreurs courantes avec les décimaux
        distractors = [
            str(correct_num + 0.1),
            str(correct_num - 0.1),
            str(correct_num * 10) if correct_num < 1 else str(correct_num / 10)
        ]
        
        for d in distractors:
            # Formatter avec la même notation que la réponse correcte
            if ',' in correct_answer:
                d = d.replace('.', ',')
            if d not in options and len(options) < 4:
                options.append(d)
        
        while len(options) < 4:
            new_val = correct_num + random.uniform(-0.5, 0.5)
            new_option = str(round(new_val, 2))
            if ',' in correct_answer:
                new_option = new_option.replace('.', ',')
            if new_option not in options:
                options.append(new_option)
        
        return options[:4]
        
    except:
        return [correct_answer, "0,5", "1,0", "2,5"]

def generate_comparison_options(correct_answer):
    """Génère des options pour les comparaisons (<, >, =)"""
    symbols = ['<', '>', '=']
    if correct_answer in symbols:
        options = symbols.copy()
        # Ajouter une 4ème option
        options.append('≠')
        return options
    return [correct_answer, '<', '>', '=']

def generate_word_options(correct_answer, question_text):
    """Génère des options pour les réponses textuelles"""
    
    # Cas spéciaux connus
    if any(keyword in question_text.lower() for keyword in ['dizaine', 'centaine', 'unité', 'millier']):
        if 'dizaine' in correct_answer.lower():
            return [correct_answer, 'unités', 'centaines', 'milliers']
        elif 'centaine' in correct_answer.lower():
            return [correct_answer, 'unités', 'dizaines', 'milliers']
        elif 'unité' in correct_answer.lower():
            return [correct_answer, 'dizaines', 'centaines', 'milliers']
        elif 'millier' in correct_answer.lower():
            return [correct_answer, 'unités', 'dizaines', 'centaines']
    
    # Options par défaut
    return [
        correct_answer,
        "Option B (incorrecte)",
        "Option C (incorrecte)",
        "Option D (incorrecte)"
    ]

def generate_fraction_options(correct_answer):
    """Génère des options pour les fractions"""
    options = [correct_answer]
    
    # Fractions courantes comme distracteurs
    common_fractions = ['1/2', '1/3', '1/4', '2/3', '3/4', '1/5', '2/5', '3/5', '4/5']
    
    for frac in common_fractions:
        if frac != correct_answer and frac not in options and len(options) < 4:
            options.append(frac)
    
    return options[:4]

def generate_time_options(correct_answer):
    """Génère des options pour les heures/temps"""
    options = [correct_answer]
    
    # Essayer de parser l'heure
    time_pattern = r'(\d+)[h:](\d+)'
    match = re.search(time_pattern, correct_answer)
    
    if match:
        hours = int(match.group(1))
        minutes = int(match.group(2))
        
        # Erreurs courantes
        distractors = [
            f"{hours-1}h{minutes:02d}",
            f"{hours+1}h{minutes:02d}",
            f"{hours}h{minutes+5:02d}" if minutes < 55 else f"{hours}h{minutes-5:02d}"
        ]
        
        for d in distractors:
            if d not in options and len(options) < 4:
                options.append(d)
    
    while len(options) < 4:
        options.append(f"Option {chr(65+len(options))}")
    
    return options[:4]

def generate_options(question_id, level, subject, objective, question_text, question_ar, correct_answer, difficulty):
    """Génère les options appropriées selon le type de question"""
    
    # Détecter le type de question
    question_lower = question_text.lower()
    
    # Comparaisons
    if any(symbol in correct_answer for symbol in ['<', '>', '=']):
        return generate_comparison_options(correct_answer)
    
    # Nombres décimaux
    elif ',' in correct_answer or '.' in correct_answer:
        return generate_decimal_options(correct_answer)
    
    # Fractions
    elif '/' in correct_answer and len(correct_answer) <= 5:
        return generate_fraction_options(correct_answer)
    
    # Heures
    elif 'h' in correct_answer or ':' in correct_answer:
        return generate_time_options(correct_answer)
    
    # Nombres entiers (calculs, etc.)
    elif correct_answer.replace(' ', '').replace('-', '').isdigit():
        return generate_number_options(correct_answer, difficulty)
    
    # Réponses textuelles
    else:
        return generate_word_options(correct_answer, question_text)

def main():
    # Configuration pour Windows
    if sys.platform == 'win32':
        import codecs
        sys.stdout = codecs.getwriter('utf-8')(sys.stdout.buffer, 'strict')
    
    print(">>> Conversion des questions SHORT_ANSWER en MULTIPLE_CHOICE")
    print("=" * 70)
    
    # Lire le fichier CSV
    questions = []
    with open('database/questions_short_answer.csv', 'r', encoding='utf-8') as f:
        reader = csv.DictReader(f)
        for row in reader:
            questions.append(row)
    
    print(f"OK  {len(questions)} questions SHORT_ANSWER trouvees")
    print()
    
    # Générer le SQL
    sql_statements = []
    sql_statements.append("-- Script de conversion des questions SHORT_ANSWER en MULTIPLE_CHOICE")
    sql_statements.append("-- Généré automatiquement")
    sql_statements.append(f"-- Total de questions à convertir: {len(questions)}")
    sql_statements.append("")
    sql_statements.append("BEGIN;")
    sql_statements.append("")
    
    for i, q in enumerate(questions, 1):
        question_id = int(q['id'])
        level = q['level']
        subject = q['subject']
        objective = q['title']
        question_text = q['question_text']
        question_ar = q['question_text_ar']
        correct_answer = q['correct_answer']
        difficulty = q['difficulty_level']
        
        # Générer les options
        options = generate_options(
            question_id, level, subject, objective, 
            question_text, question_ar, correct_answer, difficulty
        )
        
        # Assurer 4 options
        while len(options) < 4:
            options.append(f"Option {chr(65+len(options))}")
        
        # La première option est toujours la bonne réponse
        option_a, option_b, option_c, option_d = options[0], options[1], options[2], options[3]
        
        # Échapper les apostrophes pour SQL
        option_a = option_a.replace("'", "''")
        option_b = option_b.replace("'", "''")
        option_c = option_c.replace("'", "''")
        option_d = option_d.replace("'", "''")
        
        # Générer l'UPDATE SQL
        sql = f"""-- Question {i}/{len(questions)}: ID {question_id} - {subject} {level} - {difficulty}
UPDATE questions 
SET 
    question_type = 'MULTIPLE_CHOICE',
    option_a = '{option_a}',
    option_b = '{option_b}',
    option_c = '{option_c}',
    option_d = '{option_d}',
    updated_at = CURRENT_TIMESTAMP
WHERE id = {question_id};
"""
        sql_statements.append(sql)
        
        # Afficher progression
        print(f"OK  [{i:2d}/{len(questions)}] Question {question_id:3d} - {difficulty:10s} - Options generees")
    
    sql_statements.append("")
    sql_statements.append("COMMIT;")
    sql_statements.append("")
    sql_statements.append("-- Vérification")
    sql_statements.append("SELECT question_type, COUNT(*) as nombre FROM questions GROUP BY question_type;")
    
    # Écrire le fichier SQL
    output_file = 'database/convert_questions_to_mcq.sql'
    with open(output_file, 'w', encoding='utf-8') as f:
        f.write('\n'.join(sql_statements))
    
    print()
    print("=" * 70)
    print(f"OK  Script SQL genere: {output_file}")
    print()
    print(">>> Pour appliquer les modifications:")
    print("   docker exec -i tarl_postgres psql -U postgres -d tarl_assessments < database/convert_questions_to_mcq.sql")
    print()

if __name__ == '__main__':
    main()

