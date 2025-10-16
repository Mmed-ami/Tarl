import pandas as pd
from openpyxl import load_workbook
from openpyxl.styles import Font, PatternFill, Alignment, Border, Side
from datetime import datetime

print("Generation du rapport d'affectations des equipes pedagogiques...")

# Lire les CSV
df_classes = pd.read_csv('affectations_classes_professeurs.csv', encoding='utf-8')
df_equipes = pd.read_csv('equipes_par_niveau.csv', encoding='utf-8')

print(f"Classes chargees : {len(df_classes)}")
print(f"Equipes chargees : {len(df_equipes)}")

# Créer le fichier Excel
filename = f'AFFECTATIONS_EQUIPES_PEDAGOGIQUES_{datetime.now().strftime("%Y%m%d")}.xlsx'

with pd.ExcelWriter(filename, engine='openpyxl') as writer:
    # Feuille 1: Vue d'ensemble des équipes
    df_equipes_simple = df_equipes[['level', 'nombre_classes', 'nombre_eleves_total', 
                                     'prof_maths', 'prof_francais', 'prof_arabe']].copy()
    df_equipes_simple.columns = ['Niveau', 'Nb Classes', 'Nb Eleves', 
                                  'Prof Maths', 'Prof Francais', 'Prof Arabe']
    df_equipes_simple.to_excel(writer, sheet_name='Equipes par Niveau', index=False)
    
    # Feuille 2: Affectations détaillées par classe
    df_classes_simple = df_classes[['class_name', 'level', 'nombre_eleves', 
                                     'prof_maths', 'prof_francais', 'prof_arabe']].copy()
    df_classes_simple.columns = ['Classe', 'Niveau', 'Nb Eleves', 
                                  'Prof Maths', 'Prof Francais', 'Prof Arabe']
    df_classes_simple.to_excel(writer, sheet_name='Affectations par Classe', index=False)
    
    # Feuille 3: Contacts des enseignants
    df_contacts = df_classes[['level', 'prof_maths', 'email_maths', 
                               'prof_francais', 'email_francais',
                               'prof_arabe', 'email_arabe']].drop_duplicates().copy()
    df_contacts.columns = ['Niveau', 'Prof Maths', 'Email Maths',
                           'Prof Francais', 'Email Francais',
                           'Prof Arabe', 'Email Arabe']
    df_contacts.to_excel(writer, sheet_name='Contacts Enseignants', index=False)

# Formatter le fichier Excel
wb = load_workbook(filename)

# Styles
header_fill = PatternFill(start_color="2E75B5", end_color="2E75B5", fill_type="solid")
header_font = Font(color="FFFFFF", bold=True, size=11)
level_colors = {
    'CE1': "E2EFDA",
    'CE2': "FCE4D6",
    'CE3': "FFF2CC",
    'CE4': "DDEBF7",
    'CE5': "F4B084",
    'CE6': "C6E0B4"
}

# Border
thin_border = Border(
    left=Side(style='thin'),
    right=Side(style='thin'),
    top=Side(style='thin'),
    bottom=Side(style='thin')
)

# Formatter chaque feuille
for sheet_name in wb.sheetnames:
    ws = wb[sheet_name]
    
    # Formatter l'en-tête
    for cell in ws[1]:
        cell.fill = header_fill
        cell.font = header_font
        cell.alignment = Alignment(horizontal='center', vertical='center', wrap_text=True)
        cell.border = thin_border
    
    # Ajuster la largeur des colonnes et appliquer les couleurs
    for col_idx, column in enumerate(ws.columns, 1):
        max_length = 0
        column_letter = column[0].column_letter
        
        for cell_idx, cell in enumerate(column, 1):
            # Appliquer bordure
            cell.border = thin_border
            cell.alignment = Alignment(horizontal='left' if col_idx > 1 else 'center', 
                                       vertical='center')
            
            # Colorer les lignes par niveau
            if cell_idx > 1 and sheet_name != 'Contacts Enseignants':
                level_col = 'B' if sheet_name == 'Affectations par Classe' else 'A'
                level = ws[f'{level_col}{cell_idx}'].value
                if level and level in level_colors:
                    cell.fill = PatternFill(start_color=level_colors[level], 
                                           end_color=level_colors[level], 
                                           fill_type="solid")
            
            # Calculer largeur
            try:
                if cell.value:
                    max_length = max(max_length, len(str(cell.value)))
            except:
                pass
        
        adjusted_width = min(max_length + 3, 40)
        ws.column_dimensions[column_letter].width = adjusted_width
    
    # Figer la première ligne
    ws.freeze_panes = 'A2'

# Sauvegarder
wb.save(filename)

print(f"\nRapport genere avec succes : {filename}")
print(f"\nContenu :")
print(f"  - Feuille 1: Vue d'ensemble des 6 equipes")
print(f"  - Feuille 2: Affectations detaillees des {len(df_classes)} classes")
print(f"  - Feuille 3: Contacts des enseignants")
print(f"\nChaque equipe est responsable de toutes les classes de son niveau !")

