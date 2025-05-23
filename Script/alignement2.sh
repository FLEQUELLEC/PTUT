#!/bin/bash

# Dossier de sortie
output_dir="/home/florent/Documents/PTUT/resultats/BWA2_output_v2"

# Chemins vers les génomes de référence
ref_vi="/home/florent/Documents/PTUT/référence/P_vivax/P_vivax.fasta"

# Créer le dossier de sortie s'il n'existe pas
mkdir -p "$output_dir"

# Parcourir tous les fichiers FASTQ dans le répertoire courant
for file in *.truncated; do
  # Extraire le nom de base du fichier (sans l'extension)
  base_name=$(basename "$file" .truncated)

  # Chemins complets pour les fichiers de sortie
  output_base_vi="$output_dir/${base_name}_vivax"

  # Alignement sur P_vivax
  bwa aln -n 0.03 -l 1024 -f "${output_base_vi}.sai" "$ref_vi" "$file"
  bwa samse "$ref_vi" "${output_base_vi}.sai" "$file" > "${output_base_vi}.sam"

  # Convertir SAM en BAM, filtrer par score d'alignement
  samtools view -S -b -q 25 "${output_base_vi}.sam" -o "${output_base_vi}_filtered.bam"

  # Trier le fichier BAM
  samtools sort "${output_base_vi}_filtered.bam" -o "${output_base_vi}_sorted.bam"

  # Marquer et supprimer les doublons avec l'option -r
  samtools markdup -r "${output_base_vi}_sorted.bam" "${output_base_vi}_dedup.bam"
done

