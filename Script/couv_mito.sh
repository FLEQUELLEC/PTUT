#!/bin/bash

set -e  # Arrêter le script en cas d'erreur

# Dossier de sortie
output_dir="/mnt/c/Users/loutr/Documents/UNIVERSITE/M1/Semestre2/PTUT/Données/Couverture_mito_output"

# Créer le dossier de sortie si il n'existe pas
mkdir -p "$output_dir"

# Identifiant du chromosome mitochondrial
chr_mito="NC_007243.1"

# Liste des fichiers à traiter (séparés par un espace)
files=("TBL_1367_S28_L001_R1_001_vivax_dedup.bam" "TBL_1494_S35_L001_R1_001_vivax_dedup.bam" "TBL_4071_S36_L001_R1_001_vivax_dedup.bam" "VLB_201_S8_L001_R1_001_vivax_dedup.bam" "VLB_393_S11_L001_R1_001_vivax_dedup.bam" "VLB_753_S16_L001_R1_001_vivax_dedup.bam")

# Boucle sur tous les fichiers BAM dans le dossier
for file in "${files[@]}"; do
    # Récupérer le nom du fichier sans l'extension
    base_name=$(basename "$file" .bam)
    
    # Générer le fichier de profondeur (depth) sur le chromosome mitochondrial
    samtools depth -r "$chr_mito" -a "$file" > "$output_dir/${base_name}_depth_mito.txt"
    
    # Générer le fichier de couverture (coverage) sur le chromosome mitochondrial
    samtools coverage -r "$chr_mito" "$file" > "$output_dir/${base_name}_coverage_mito.txt"

done

echo "Analyse terminée ! Les résultats mitochondriaux sont disponibles dans $output_dir"
