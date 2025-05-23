#!/bin/bash

# Dossier de sortie
output_dir="/home/florent/Documents/PTUT/resultats/BWA_output_v2"

# Chemins vers les génomes de référence
ref_vi="/home/florent/Documents/PTUT/référence/P_vivax/P_vivax.fasta"
ref_fal="/home/florent/Documents/PTUT/référence/P_fal/P_fal.fasta"

# Créer le dossier de sortie s'il n'existe pas
mkdir -p "$output_dir"

# Chemin vers le fichier de résultats
result_file="/home/florent/Documents/PTUT/resultats/BWA_output_v2/alignement.txt"

# Créer ou écraser le fichier de résultats
echo "Résultats de l'alignement :" > "$result_file"

# Parcourir tous les fichiers FASTQ dans le répertoire courant
for file in *.truncated; do
  # Extraire le nom de base du fichier (sans l'extension)
  base_name=$(basename "$file" .truncated)

  # Chemins complets pour les fichiers de sortie
  output_base_vi="$output_dir/${base_name}_vivax"
  output_base_fal="$output_dir/${base_name}_fal"

  # Alignement sur P_vivax
  bwa aln -n 0 -n 0 -f "${output_base_vi}.sai" "$ref_vi" "$file"
  bwa samse "$ref_vi" "${output_base_vi}.sai" "$file" > "${output_base_vi}.sam"
  samtools view -S -b -q 25 "${output_base_vi}.sam" -o "${output_base_vi}.bam"

  # Alignement sur P_fal
  bwa aln -n 0 -o 0 -f "${output_base_fal}.sai" "$ref_fal" "$file"
  bwa samse "$ref_fal" "${output_base_fal}.sai" "$file" > "${output_base_fal}.sam"
  samtools view -S -b -q 25 "${output_base_fal}.sam" -o "${output_base_fal}.bam"

  # Ajouter le nombre de hits pour P_vivax
  vivax_hits=$(samtools view -c -F 4 "${output_base_vi}.bam")
  echo "Nombre de hits pour P_vivax ($base_name) : $vivax_hits" >> "$result_file"

  # Ajouter le nombre de hits pour P_fal
  fal_hits=$(samtools view -c -F 4 "${output_base_fal}.bam")
  echo "Nombre de hits pour P_fal ($base_name) : $fal_hits" >> "$result_file"
done

