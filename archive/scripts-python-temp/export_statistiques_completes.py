import pandas as pd
from openpyxl import Workbook
from openpyxl.styles import Font, PatternFill, Alignment
from openpyxl.utils.dataframe import dataframe_to_rows
import psycopg2
from datetime import datetime

# Connexion a la base de donnees
conn = psycopg2.connect(
    host='localhost',
    port=5433,
    database='tarl_users',
    user='postgres',
    password='SecureP@ssw0rd2023'
)

cursor = conn.cursor()

# Recuperer toutes les donnees des etudiants
query = """
SELECT 
    u.email,
    s.first_name,
    s.last_name,
    s.date_of_birth,
    u.gender,
    s.school,
    s.class_level,
    c.class_name
FROM users u
JOIN students s ON u.id = s.user_id
LEFT JOIN classes c ON s.class_id = c.id
WHERE u.role = 'STUDENT'
ORDER BY u.email;
"""

cursor.execute(query)
results = cursor.fetchall()

# Creer un DataFrame
df = pd.DataFrame(results, columns=[
    'Email', 'Prenom', 'Nom', 'Date Naissance', 
    'Genre', 'Ecole', 'Niveau', 'Classe'
])

# Creer le fichier Excel
wb = Workbook()
ws = wb.active
ws.title = "Tous les Etudiants"

# Style pour l'en-tete
header_fill = PatternFill(start_color="4472C4", end_color="4472C4", fill_type="solid")
header_font = Font(color="FFFFFF", bold=True, size=12)

# Ajouter les donnees
for r_idx, row in enumerate(dataframe_to_rows(df, index=False, header=True), 1):
    for c_idx, value in enumerate(row, 1):
        cell = ws.cell(row=r_idx, column=c_idx, value=value)
        
        # Style de l'en-tete
        if r_idx == 1:
            cell.fill = header_fill
            cell.font = header_font
            cell.alignment = Alignment(horizontal='center', vertical='center')
        else:
            cell.alignment = Alignment(horizontal='left' if c_idx in [2, 3, 6, 8] else 'center')

# Ajuster la largeur des colonnes
column_widths = {
    'A': 22,  # Email
    'B': 15,  # Prenom
    'C': 15,  # Nom
    'D': 15,  # Date Naissance
    'E': 10,  # Genre
    'F': 15,  # Ecole
    'G': 10,  # Niveau
    'H': 20   # Classe
}

for col, width in column_widths.items():
    ws.column_dimensions[col].width = width

# Feuille 2: Statistiques par genre
ws2 = wb.create_sheet("Statistiques Genre")
cursor.execute("""
    SELECT 
        gender,
        COUNT(*) as total
    FROM users
    WHERE role = 'STUDENT'
    GROUP BY gender
    ORDER BY gender;
""")
gender_stats = cursor.fetchall()

ws2.append(['Genre', 'Nombre'])
ws2['A1'].fill = header_fill
ws2['A1'].font = header_font
ws2['B1'].fill = header_fill
ws2['B1'].font = header_font

for row in gender_stats:
    ws2.append(row)

ws2.column_dimensions['A'].width = 15
ws2.column_dimensions['B'].width = 15

# Feuille 3: Statistiques par niveau
ws3 = wb.create_sheet("Statistiques Niveau")
cursor.execute("""
    SELECT 
        class_level,
        COUNT(*) as total,
        COUNT(CASE WHEN u.gender = 'MALE' THEN 1 END) as garcons,
        COUNT(CASE WHEN u.gender = 'FEMALE' THEN 1 END) as filles
    FROM students s
    JOIN users u ON s.user_id = u.id
    GROUP BY class_level
    ORDER BY class_level;
""")
level_stats = cursor.fetchall()

ws3.append(['Niveau', 'Total', 'Garcons', 'Filles'])
for col in ['A1', 'B1', 'C1', 'D1']:
    ws3[col].fill = header_fill
    ws3[col].font = header_font

for row in level_stats:
    ws3.append(row)

for col in ['A', 'B', 'C', 'D']:
    ws3.column_dimensions[col].width = 15

# Sauvegarder le fichier
filename = f'DONNEES_COMPLETES_ETUDIANTS_{datetime.now().strftime("%Y%m%d")}.xlsx'
wb.save(filename)

cursor.close()
conn.close()

print(f"Fichier Excel cree avec succes : {filename}")
print(f"Total etudiants exportes : {len(df)}")
print(f"Colonnes : {list(df.columns)}")

