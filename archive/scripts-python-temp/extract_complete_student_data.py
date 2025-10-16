import pandas as pd
import json
from datetime import datetime

# Lire le fichier Excel
excel_file = 'ListEleve_20250124 .xlsx'
print(f"Lecture du fichier {excel_file}...")

# Dictionnaire pour stocker tous les étudiants
all_students = []

# Lire toutes les feuilles
excel = pd.ExcelFile(excel_file)

for sheet_name in excel.sheet_names:
    print(f"\nTraitement de la feuille : {sheet_name}")
    df = pd.read_excel(excel, sheet_name=sheet_name)
    
    # Afficher les colonnes disponibles
    print(f"Colonnes : {df.columns.tolist()}")
    
    # Rechercher les colonnes d'en-tête
    header_row = None
    for idx, row in df.iterrows():
        row_str = ' '.join([str(val).lower() for val in row.values if pd.notna(val)])
        if any(keyword in row_str for keyword in ['code', 'nom', 'prenom', 'prénom', 'naissance', 'sexe']):
            header_row = idx
            print(f"Ligne d'en-tête trouvée à l'index {idx}")
            break
    
    if header_row is not None:
        # Réassigner les en-têtes
        df.columns = df.iloc[header_row].values
        df = df.iloc[header_row + 1:].reset_index(drop=True)
        
        # Afficher les nouvelles colonnes
        print(f"Nouvelles colonnes : {df.columns.tolist()}")
        
        # Traiter chaque ligne
        for _, row in df.iterrows():
            # Rechercher les informations
            code = None
            nom = None
            prenom = None
            date_naissance = None
            lieu_naissance = None
            sexe = None
            etablissement = None
            
            for col in df.columns:
                col_lower = str(col).lower() if pd.notna(col) else ''
                val = row[col]
                
                # Code
                if 'code' in col_lower and pd.notna(val):
                    code = str(val).strip()
                
                # Nom
                elif 'nom' in col_lower and 'prenom' not in col_lower and 'prénom' not in col_lower and pd.notna(val):
                    nom = str(val).strip()
                
                # Prénom
                elif 'prenom' in col_lower or 'prénom' in col_lower and pd.notna(val):
                    prenom = str(val).strip()
                
                # Date de naissance
                elif 'date' in col_lower and 'naissance' in col_lower and pd.notna(val):
                    try:
                        if isinstance(val, pd.Timestamp):
                            date_naissance = val.strftime('%Y-%m-%d')
                        else:
                            date_naissance = str(val)
                    except:
                        date_naissance = str(val)
                
                # Lieu de naissance
                elif 'lieu' in col_lower and 'naissance' in col_lower and pd.notna(val):
                    lieu_naissance = str(val).strip()
                
                # Sexe
                elif 'sexe' in col_lower and pd.notna(val):
                    sexe_val = str(val).strip().upper()
                    if sexe_val in ['M', 'MALE', 'MASCULIN', 'ذكر']:
                        sexe = 'MALE'
                    elif sexe_val in ['F', 'FEMALE', 'FEMININ', 'FÉMININ', 'أنثى']:
                        sexe = 'FEMALE'
                
                # Établissement
                elif ('etablissement' in col_lower or 'établissement' in col_lower or 'ecole' in col_lower or 'école' in col_lower) and pd.notna(val):
                    etablissement = str(val).strip()
            
            # Extraire le nom de la classe depuis le nom de la feuille
            # Format : "APG  CE6 Gpe 1" ou "APG  CE4 Gpe 2"
            class_name = sheet_name.strip()
            
            # Extraire le niveau (CE1 à CE6)
            level = None
            for lv in ['CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6']:
                if lv in class_name:
                    level = lv
                    break
            
            # Vérifier si on a au moins le code
            if code and code.startswith('D') and len(code) > 5:
                student_data = {
                    'code': code,
                    'nom': nom if nom else '',
                    'prenom': prenom if prenom else '',
                    'date_naissance': date_naissance,
                    'lieu_naissance': lieu_naissance,
                    'sexe': sexe,
                    'etablissement': etablissement if etablissement else 'École APG',
                    'class_name': class_name,
                    'level': level,
                    'email': f"{code}@tarl.ma"
                }
                all_students.append(student_data)

print(f"\n✅ Total étudiants extraits : {len(all_students)}")

# Sauvegarder en JSON
with open('complete_student_data.json', 'w', encoding='utf-8') as f:
    json.dump(all_students, f, ensure_ascii=False, indent=2)

# Sauvegarder en CSV
df_out = pd.DataFrame(all_students)
df_out.to_csv('complete_student_data.csv', index=False, encoding='utf-8-sig')

print(f"✅ Données sauvegardées dans complete_student_data.json et complete_student_data.csv")

# Afficher un échantillon
print("\n📊 Échantillon des données extraites :")
for i, student in enumerate(all_students[:3]):
    print(f"\nÉtudiant {i+1}:")
    for key, value in student.items():
        print(f"  {key}: {value}")

# Statistiques
print(f"\n📈 Statistiques :")
print(f"  - Étudiants avec date de naissance : {sum(1 for s in all_students if s['date_naissance'])}")
print(f"  - Étudiants avec lieu de naissance : {sum(1 for s in all_students if s['lieu_naissance'])}")
print(f"  - Étudiants avec sexe : {sum(1 for s in all_students if s['sexe'])}")
print(f"  - Étudiants avec établissement : {sum(1 for s in all_students if s['etablissement'])}")

