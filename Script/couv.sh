#!/bin/bash

set -e  # Arrêter le script en cas d'erreur

# Dossier de sortie
output_dir="/mnt/c/Users/loutr/Documents/UNIVERSITE/M1/Semestre2/PTUT/Données/Couverture_output"

# Créer le dossier de sortie s'il n'existe pas
mkdir -p "$output_dir"

# Boucle sur tous les fichiers BAM dans le dossier
for file in *_dedup.bam; do
    # Récupérer le nom du fichier sans l'extension
    base_name=$(basename "$file" .bam)
    
    # Générer le fichier de profondeur (depth)
    samtools depth -a "$file" > "$output_dir/${base_name}_depth.txt"
    
    # Générer le fichier de couverture (coverage)
    samtools coverage "$file" > "$output_dir/${base_name}_coverage.txt"

done

echo "Analyse terminée ! Les résultats sont disponibles dans $output_dir"
