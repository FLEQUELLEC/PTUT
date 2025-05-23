#!/bin/bash

# Dossier de sortie
output_dir="/home/florent/Documents/PTUT/resultats/BWA_output_cat"

# Chemins vers les génomes de référence concaténés
ref_cat="/home/florent/Documents/PTUT/référence/Gen_cat/combined_genome.fasta"

# Créer le dossier de sortie s'il n'existe pas
mkdir -p "$output_dir"

# Chemin vers le fichier de résultats
result_file="/home/florent/Documents/PTUT/resultats/alignementv2.txt"

# Créer ou écraser le fichier de résultats
echo "Résultats de l'alignement :" > "$result_file"

# Parcourir tous les fichiers FASTQ dans le répertoire courant
for file in *.truncated; do
  # Extraire le nom de base du fichier (sans l'extension)
  base_name=$(basename "$file" .truncated)

  # Chemins complets pour les fichiers de sortie
  output_base="$output_dir/${base_name}_combined"

  # Alignement sur le génome concaténé
  bwa aln -n 0 -o 0 -f "${output_base}.sai" "$ref_cat" "$file"
  bwa samse "$ref_cat" "${output_base}.sai" "$file" > "${output_base}.sam"
  samtools view -S -b "${output_base}.sam" -o "${output_base}.bam"

  # Filtrer les lectures non alignées
  samtools view -F 4 -b "${output_base}.bam" -o "${output_base}_filtered.bam"

  # Trier le fichier BAM filtré
  samtools sort "${output_base}_filtered.bam" -o "${output_base}_filtered_sorted.bam"

  # Indexer le fichier BAM trié
  samtools index "${output_base}_filtered_sorted.bam"

  # Filtrer et compter les hits pour Plasmodium vivax
  vivax_hits=$(samtools view -c "${output_base}_filtered_sorted.bam" NC_009906.1)
  echo "Nombre de hits pour Plasmodium vivax ($base_name) : $vivax_hits" >> "$result_file"

  # Filtrer et compter les hits pour Plasmodium falciparum
  fal_hits=$(samtools view -c "${output_base}_filtered_sorted.bam" NC_004325.2)
  echo "Nombre de hits pour Plasmodium falciparum ($base_name) : $fal_hits" >> "$result_file"
done

