import pandas as pd
from openpyxl import load_workbook
from openpyxl.styles import Font, PatternFill, Alignment
from datetime import datetime

# Lire le fichier CSV
df = pd.read_csv('donnees_etudiants_complet.csv', encoding='utf-8')

print(f"Total etudiants : {len(df)}")
print(f"Colonnes : {list(df.columns)}")

# Creer le fichier Excel avec plusieurs feuilles
filename = f'DONNEES_COMPLETES_ETUDIANTS_{datetime.now().strftime("%Y%m%d")}.xlsx'

with pd.ExcelWriter(filename, engine='openpyxl') as writer:
    # Feuille 1: Tous les etudiants
    df.to_excel(writer, sheet_name='Tous les Etudiants', index=False)
    
    # Feuille 2: Statistiques par genre
    stats_genre = df['gender'].value_counts().reset_index()
    stats_genre.columns = ['Genre', 'Nombre']
    stats_genre.to_excel(writer, sheet_name='Stats Genre', index=False)
    
    # Feuille 3: Statistiques par niveau
    stats_niveau = df.groupby('class_level').agg({
        'email': 'count',
        'gender': lambda x: (x == 'MALE').sum()
    }).reset_index()
    stats_niveau.columns = ['Niveau', 'Total', 'Garcons']
    stats_niveau['Filles'] = stats_niveau['Total'] - stats_niveau['Garcons']
    stats_niveau.to_excel(writer, sheet_name='Stats Niveau', index=False)
    
    # Feuille 4: Statistiques par ecole
    stats_ecole = df['school'].value_counts().reset_index()
    stats_ecole.columns = ['Ecole', 'Nombre']
    stats_ecole.to_excel(writer, sheet_name='Stats Ecole', index=False)

# Ouvrir le fichier pour le formatter
wb = load_workbook(filename)

# Style pour les en-tetes
header_fill = PatternFill(start_color="4472C4", end_color="4472C4", fill_type="solid")
header_font = Font(color="FFFFFF", bold=True, size=11)

# Formatter chaque feuille
for sheet_name in wb.sheetnames:
    ws = wb[sheet_name]
    
    # Formatter l'en-tete
    for cell in ws[1]:
        cell.fill = header_fill
        cell.font = header_font
        cell.alignment = Alignment(horizontal='center', vertical='center')
    
    # Ajuster la largeur des colonnes
    for column in ws.columns:
        max_length = 0
        column_letter = column[0].column_letter
        for cell in column:
            try:
                if cell.value:
                    max_length = max(max_length, len(str(cell.value)))
            except:
                pass
        adjusted_width = min(max_length + 2, 50)
        ws.column_dimensions[column_letter].width = adjusted_width

# Sauvegarder
wb.save(filename)

print(f"\nFichier Excel cree avec succes : {filename}")
print(f"\nContenu :")
print(f"  - Feuille 1: Tous les etudiants ({len(df)} lignes)")
print(f"  - Feuille 2: Statistiques par genre")
print(f"  - Feuille 3: Statistiques par niveau")
print(f"  - Feuille 4: Statistiques par ecole")

