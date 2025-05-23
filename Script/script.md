# Description des scripts du projet

Ce fichier présente chaque script inclus dans le projet, leur rôle et leur fonctionnement principal. Les scripts sont classés par langage.

---

## Scripts Bash

### `tview.sh`
- **But** : Générer une vue textuelle alignée d’une position donnée sur un génome de référence pour plusieurs fichiers BAM.
- **Fonctionnement** :
  - Utilise `samtools tview` pour afficher l’alignement à une position précise.
  - Traite plusieurs fichiers BAM et sauvegarde les sorties dans un dossier dédié.
  - Crée le dossier de sortie si besoin.
- **Usage** : Inspection visuelle rapide de l’alignement à une position génomique donnée pour plusieurs échantillons[1].

---

### `nb_reads.sh`
- **But** : Compter le nombre de lectures (reads) dans chaque fichier `.truncated` du répertoire courant.
- **Fonctionnement** :
  - Utilise `seqkit stats` pour obtenir le nombre de lectures.
  - Résume les résultats dans un fichier texte.
  - Crée le dossier de sortie si besoin.
- **Usage** : Quantification rapide du nombre de lectures par échantillon[2].

---

### `ali_con.sh`
- **But** : Effectuer un alignement compétitif sur un génome concaténé (P. vivax + P. falciparum) et compter les alignements spécifiques à chaque espèce.
- **Fonctionnement** :
  - Concatène les deux génomes de référence si besoin et les indexe.
  - Aligne chaque fichier `.truncated` sur le génome concaténé avec BWA.
  - Compte les alignements pour chaque espèce et résume les résultats.
- **Usage** : Analyse de la spécificité d’alignement dans un contexte compétitif[8].

---

### `alignement_strict.sh`
- **But** : Aligner chaque fichier `.truncated` sur les génomes de P. vivax et P. falciparum séparément, avec filtrage par qualité.
- **Fonctionnement** :
  - Aligne chaque fichier sur chaque génome avec BWA.
  - Filtre les alignements par score de qualité.
  - Compte les lectures alignées pour chaque espèce.
  - Résume les résultats dans un fichier texte.
- **Usage** : Comparaison stricte de l’alignement entre deux espèces[9].

---

### `alignement2.sh`
- **But** : Aligner les fichiers sur P. vivax avec filtrage par qualité et suppression des doublons.
- **Fonctionnement** :
  - Aligne chaque fichier sur P. vivax.
  - Filtre les alignements par score.
  - Trie et déduplique les fichiers BAM.
- **Usage** : Préparation de fichiers BAM propres pour analyses ultérieures[10].

---

### `couv.sh`
- **But** : Calculer la profondeur et la couverture de séquençage pour chaque fichier BAM dédupliqué.
- **Fonctionnement** :
  - Utilise `samtools depth` et `samtools coverage` sur chaque fichier BAM.
  - Génère des fichiers de résultats pour chaque échantillon.
- **Usage** : Analyse quantitative de la couverture de séquençage[7].

---

### `couv_mito.sh`
- **But** : Calculer la profondeur et la couverture spécifiques au chromosome mitochondrial pour chaque fichier BAM.
- **Fonctionnement** :
  - Utilise `samtools depth` et `samtools coverage` restreints au chromosome mitochondrial.
  - Génère des fichiers dédiés pour chaque échantillon.
- **Usage** : Analyse ciblée sur l’ADN mitochondrial[6].

---

## Scripts R

### `graph_prof.r`
- **But** : Générer des graphiques de la profondeur de séquençage (moyenne glissante) pour chaque fichier de profondeur.
- **Fonctionnement** :
  - Lit les fichiers de profondeur générés par `samtools depth`.
  - Calcule une moyenne glissante sur la couverture.
  - Génère et sauvegarde un graphique par échantillon.
- **Usage** : Visualisation fine de la profondeur de séquençage le long du génome[3].

---

### `graph_coverage.r`
- **But** : Générer des graphiques de la profondeur moyenne de séquençage par chromosome.
- **Fonctionnement** :
  - Lit les fichiers de couverture générés par `samtools coverage`.
  - Génère un graphique en barres pour la profondeur moyenne de chaque chromosome.
  - Sauvegarde les graphiques dans un dossier dédié.
- **Usage** : Visualisation de la distribution de la couverture par chromosome[4].

---

## Script Python

### `filtrage_vivax.py`
- **But** : Extraire uniquement les séquences chromosomiques de P. vivax à partir d’un fichier FASTA.
- **Fonctionnement** :
  - Parcourt le fichier FASTA d’entrée.
  - Sélectionne et écrit uniquement les séquences dont l’identifiant contient "NC".
- **Usage** : Filtrage des séquences pour analyses ciblées sur les chromosomes[5].

---

## Remarques

- Les chemins d’accès et noms de fichiers doivent être adaptés à ton environnement.
- Pour plus de détails sur les paramètres ou dépendances, consulte les commentaires en tête de chaque script.