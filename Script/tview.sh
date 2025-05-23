#!/bin/bash

set -e  # Arrêter le script en cas d'erreur

# Dossier de sortie
output_dir="/mnt/c/Users/loutr/Documents/UNIVERSITE/M1/Semestre2/PTUT/Données/tview_output"

# Créer le dossier de sortie si il n'existe pas
mkdir -p "$output_dir"

# Chemin complet vers le fichier de référence (attention à l'usage de chemin Windows si tu es sur WSL ou Git Bash)
reference="/mnt/c/Users/loutr/Documents/UNIVERSITE/M1/Semestre2/PTUT/Données/séquences_plasmodium/P_vivax_chr.fna"

# Position cible
position="NC_007243.1:1000"

# Liste des fichiers à traiter (séparés par un espace)
files=("TBL_1367_S28_L001_R1_001_vivax_dedup.bam" "TBL_1494_S35_L001_R1_001_vivax_dedup.bam" "TBL_4071_S36_L001_R1_001_vivax_dedup.bam" "VLB_201_S8_L001_R1_001_vivax_dedup.bam" "VLB_393_S11_L001_R1_001_vivax_dedup.bam" "VLB_753_S16_L001_R1_001_vivax_dedup.bam")

# Boucle sur tous les fichiers BAM dans le dossier
for file in "${files[@]}"; do
    # Récupérer le nom du fichier sans l'extension
    base_name=$(basename "$file" .bam)

    # affichage console
    echo "Traitement de $file..."
    # Commande samtools tview
    samtools tview -d T -p "$position" "$file" "$reference" > "$output_dir/${base_name}_tview.txt"
done
