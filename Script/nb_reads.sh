#!/bin/bash

# Dossier de sortie
output_dir="/media/florent/Disque 1To/PTUT/resultats/BWA_output_human"

# Créer le dossier de sortie s'il n'existe pas
mkdir -p "$output_dir"

# Fichier de résultats
result_file="/media/florent/Disque 1To/PTUT/nb_reads.txt"

# Réinitialiser le fichier de résultats
echo "Nombre de reads par fichier (.truncated) :" > "$result_file"

# Boucle sur tous les fichiers .truncated dans le répertoire courant
for file in *.truncated; do
  base_name=$(basename "$file" .truncated)

  # Utiliser seqkit pour obtenir le nombre de reads
  read_count=$(seqkit stats "$file" | awk 'NR==2 {print $4}')

  echo "$base_name : $read_count reads" >> "$result_file"
done

