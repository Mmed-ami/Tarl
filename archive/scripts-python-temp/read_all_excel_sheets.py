#!/usr/bin/env python3
# -*- coding: utf-8 -*-
import pandas as pd
import openpyxl

excel_file = r"C:\Users\Toshiba\Desktop\ListEleve_20250124 .xlsx"

print("="*80)
print("LECTURE DU FICHIER EXCEL")
print("="*80)

# Lire avec openpyxl pour voir les feuilles
wb = openpyxl.load_workbook(excel_file)
print(f"\nNombre de feuilles: {len(wb.sheetnames)}")
print("\nFeuilles disponibles:")
for i, sheet_name in enumerate(wb.sheetnames, 1):
    print(f"  {i}. {sheet_name}")

# Lire avec pandas pour voir le contenu
print("\n" + "="*80)
print("ANALYSE DE CHAQUE FEUILLE")
print("="*80)

all_students = []

for sheet_name in wb.sheetnames:
    print(f"\n--- Feuille: {sheet_name} ---")
    
    try:
        df = pd.read_excel(excel_file, sheet_name=sheet_name, header=None)
        print(f"Dimensions: {df.shape[0]} lignes x {df.shape[1]} colonnes")
        
        # Chercher la ligne d'en-tête (contient "الرمز" ou "Code")
        header_row = None
        for idx, row in df.iterrows():
            row_str = ' '.join([str(x) for x in row if pd.notna(x)])
            if 'الرمز' in row_str or 'Code' in row_str or 'code' in row_str:
                header_row = idx
                print(f"En-tête trouvée à la ligne: {idx}")
                break
        
        if header_row is not None:
            # Relire avec l'en-tête correcte
            df = pd.read_excel(excel_file, sheet_name=sheet_name, header=header_row)
            print(f"Colonnes: {list(df.columns[:7])}")
            
            # Afficher un aperçu
            print("\nPremières lignes:")
            print(df.head(3).to_string())
            
    except Exception as e:
        print(f"Erreur: {e}")

print("\n" + "="*80)

