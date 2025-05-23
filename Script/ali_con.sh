#!/bin/bash

# Dossier de sortie
output_dir="/home/florent/Documents/PTUT/resultats/BWA_con_output"
mkdir -p "$output_dir"
con_dir="/home/florent/Documents/PTUT/référence/P_con/"
mkdir -p "$con_dir"

# Génomes de référence
ref_vi="/home/florent/Documents/PTUT/référence/P_vivax/P_vivax.fasta"
ref_fal="/home/florent/Documents/PTUT/référence/P_fal/P_fal.fasta"
concat_ref="$con_dir/P_vivax_falciparum.fasta"

# Chemin vers le fichier de résultats
result_file="/home/florent/Documents/PTUT/resultats/alignement_competitif.txt"
echo "Résultats de l'alignement compétitif :" > "$result_file"

# Concaténer les deux génomes si ce n'est pas déjà fait
if [ ! -f "$concat_ref" ]; then
  cat "$ref_vi" "$ref_fal" > "$concat_ref"
  echo "Concaténation des génomes terminée : $concat_ref"
fi

# Indexation du génome concaténé (nécessaire pour bwa)
bwa index "$concat_ref"

# Boucle sur tous les fichiers FASTQ tronqués
for file in *.truncated; do
  base_name=$(basename "$file" .truncated)
  output_base="$output_dir/${base_name}_competitive"

  # Alignement sur le génome concaténé
  bwa aln -n 0 -o 0 -f "${output_base}.sai" "$concat_ref" "$file"
  bwa samse "$concat_ref" "${output_base}.sai" "$file" > "${output_base}.sam"
  samtools view -S -b "${output_base}.sam" -o "${output_base}.bam"

  # Extraction des alignements pour chaque génome
  samtools view -h -c -F 4 "${output_base}.bam" | grep -E "@|P_vivax|P_fal" > "${output_base}_filtered.sam"

  # Comptage des alignements pour chaque génome
  vivax_hits=$(grep -c "P_vivax" "${output_base}_filtered.sam")
  falciparum_hits=$(grep -c "P_fal" "${output_base}_filtered.sam")

  # Stockage des résultats
  echo "$base_name - P_vivax: $vivax_hits alignements, P_falciparum: $falciparum_hits alignements" >> "$result_file"
done

echo "Alignement compétitif terminé. Résultats enregistrés dans $result_file."
