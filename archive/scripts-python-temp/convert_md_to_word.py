#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
Script pour convertir des fichiers Markdown (.md) en Word (.docx)
"""

import os
import sys

try:
    import pypandoc
except ImportError:
    print("Installation de pypandoc...")
    os.system("pip install pypandoc")
    import pypandoc

def ensure_pandoc():
    """Vérifie et installe pandoc si nécessaire"""
    try:
        pypandoc.get_pandoc_version()
        print(f"✓ Pandoc version {pypandoc.get_pandoc_version()} est installé")
    except OSError:
        print("Installation de pandoc...")
        pypandoc.download_pandoc()
        print("✓ Pandoc installé avec succès")

def convert_md_to_docx(input_file, output_file=None):
    """
    Convertit un fichier Markdown en Word
    
    Args:
        input_file: Chemin du fichier .md
        output_file: Chemin du fichier .docx (optionnel)
    """
    if not os.path.exists(input_file):
        print(f"❌ Erreur: Le fichier {input_file} n'existe pas")
        return False
    
    if output_file is None:
        output_file = input_file.rsplit('.', 1)[0] + '.docx'
    
    try:
        print(f"Conversion de {input_file} vers {output_file}...")
        pypandoc.convert_file(
            input_file,
            'docx',
            outputfile=output_file,
            extra_args=['--reference-doc=reference.docx'] if os.path.exists('reference.docx') else []
        )
        print(f"✓ Conversion réussie : {output_file}")
        return True
    except Exception as e:
        print(f"❌ Erreur lors de la conversion : {e}")
        return False

def convert_all_md_in_directory(directory='.'):
    """Convertit tous les fichiers .md d'un répertoire"""
    md_files = [f for f in os.listdir(directory) if f.endswith('.md')]
    
    if not md_files:
        print(f"Aucun fichier .md trouvé dans {directory}")
        return
    
    print(f"\n{len(md_files)} fichier(s) .md trouvé(s)")
    print("=" * 50)
    
    for md_file in md_files:
        input_path = os.path.join(directory, md_file)
        convert_md_to_docx(input_path)
        print()

def main():
    """Fonction principale"""
    print("=" * 50)
    print("  Convertisseur Markdown → Word (.md → .docx)")
    print("=" * 50)
    print()
    
    # Vérifier/installer pandoc
    ensure_pandoc()
    print()
    
    # Si un fichier est spécifié en argument
    if len(sys.argv) > 1:
        input_file = sys.argv[1]
        output_file = sys.argv[2] if len(sys.argv) > 2 else None
        convert_md_to_docx(input_file, output_file)
    else:
        # Menu interactif
        print("Options:")
        print("1. Convertir un fichier spécifique")
        print("2. Convertir tous les fichiers .md du répertoire actuel")
        print()
        
        choice = input("Votre choix (1 ou 2): ").strip()
        
        if choice == '1':
            input_file = input("Entrez le chemin du fichier .md: ").strip()
            convert_md_to_docx(input_file)
        elif choice == '2':
            convert_all_md_in_directory('.')
        else:
            print("Choix invalide")

if __name__ == "__main__":
    main()

