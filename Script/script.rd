# Description des scripts du projet

Ce document présente brièvement le rôle et le fonctionnement de chaque script inclus dans ce projet. Les scripts sont organisés par langage et usage.

---

## Scripts Bash

### 1. `algn_human.sh`
- **But** : Effectuer l’alignement de fichiers FASTQ sur trois génomes de référence (Plasmodium vivax, Plasmodium falciparum, humain) à l’aide de BWA et Samtools.
- **Fonctionnement** :
  - Parcourt tous les fichiers `.truncated` du dossier courant.
  - Réalise l’alignement sur chaque génome.
  - Génère des fichiers BAM pour chaque alignement.
  - Compte le nombre de lectures alignées pour chaque génome et consigne les résultats dans un fichier texte.
- **Usage** : Analyse comparative des taux d’alignement sur différents génomes[2].

### 2. `ali_con.sh`
- **But** : Réaliser un alignement compétitif sur un génome concaténé (P. vivax + P. falciparum).
- **Fonctionnement** :
  - Concatène les deux génomes de référence si besoin.
  - Indexe le génome concaténé.
  - Aligne chaque fichier `.truncated` sur ce génome.
  - Compte le nombre de lectures alignées sur chaque partie du génome concaténé.
  - Résume les résultats dans un fichier texte.
- **Usage** : Détermination de la spécificité d’alignement dans un contexte compétitif[3].

### 3. `alignement_strict.sh`
- **But** : Alignement strict des fichiers FASTQ sur les génomes de P. vivax et P. falciparum.
- **Fonctionnement** :
  - Aligne chaque fichier sur les deux génomes séparément.
  - Filtre les alignements par qualité.
  - Compte les lectures alignées pour chaque génome.
  - Résume les résultats dans un fichier texte.
- **Usage** : Analyse comparative stricte entre deux espèces[4].

### 4. `alignement_strict_cat.sh`
- **But** : Alignement sur un génome concaténé et filtrage des alignements par espèce.
- **Fonctionnement** :
  - Aligne chaque fichier sur un génome combiné.
  - Trie, filtre et indexe les fichiers BAM.
  - Compte les alignements spécifiques à chaque espèce.
  - Résume les résultats dans un fichier texte.
- **Usage** : Analyse fine de la répartition des alignements entre deux espèces dans un même fichier de référence[5].

### 5. `alignement2.sh`
- **But** : Alignement sur P. vivax avec filtrage par qualité et suppression des doublons.
- **Fonctionnement** :
  - Aligne chaque fichier sur P. vivax.
  - Filtre les alignements par score.
  - Trie et supprime les doublons dans les fichiers BAM.
- **Usage** : Préparation de données alignées nettoyées pour analyses ultérieures[6].

### 6. `couv.sh` et `couverture.sh`
- **But** : Calculer la profondeur et la couverture des alignements pour chaque fichier BAM traité.
- **Fonctionnement** :
  - Pour chaque fichier BAM dédupliqué, génère un fichier de profondeur (`depth.txt`) et de couverture (`coverage.txt`) à l’aide de Samtools.
- **Usage** : Analyse quantitative de la couverture de séquençage[7][9].

### 7. `couv_mito.sh`
- **But** : Calculer la profondeur et la couverture spécifiques au chromosome mitochondrial.
- **Fonctionnement** :
  - Pour une liste définie de fichiers BAM, extrait la profondeur et la couverture sur le chromosome mitochondrial uniquement.
- **Usage** : Analyse ciblée sur l’ADN mitochondrial[8].

---

## Script R

### 8. `graph_coverage.r`
- **But** : Générer des graphiques de la profondeur de séquençage par chromosome à partir des fichiers de couverture.
- **Fonctionnement** :
  - Parcourt les fichiers de couverture générés précédemment.
  - Pour chaque fichier, extrait les données des 14 chromosomes.
  - Crée un graphique en barres de la profondeur moyenne par chromosome.
  - Sauvegarde chaque graphique au format PNG.
- **Usage** : Visualisation de la distribution de la couverture de séquençage par chromosome[1].

---

## Script Python

### 9. `filtrage_vivax.py`
- **But** : Extraire les séquences chromosomiques spécifiques de P. vivax à partir d’un fichier FASTA.
- **Fonctionnement** :
  - Parcourt un fichier FASTA d’entrée.
  - Sélectionne uniquement les séquences dont l’identifiant contient "NC".
  - Écrit ces séquences dans un nouveau fichier FASTA.
- **Usage** : Filtrage des séquences pour analyses ciblées[10].

---

## Remarques

- Pour chaque script, adapte les chemins d’accès selon ton environnement.
- Consulte les commentaires en tête de chaque script pour plus de détails sur les paramètres et les dépendances éventuelles.
