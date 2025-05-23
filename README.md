# Identification de Plasmodiums dans des librairies d'ADN ancien

## Présentation du projet

Ce projet vise à détecter et caractériser la présence de Plasmodium dans des échantillons d’ADN ancien extraits de restes humains médiévaux, à travers une approche bioinformatique rigoureuse. Il s’inscrit dans le cadre d’un projet tutoré à l’UMR 7206 Éco-anthropologie (MNHN, CNRS, Université Paris Cité), sous la supervision de Céline BON.

Les analyses s’appuient sur des séquences issues de sites archéologiques du Bassin parisien (Tremblay-en-France, Villiers-le-Bâcle), séquencées en single-end, et sur des génomes de référence de Plasmodium falciparum et Plasmodium vivax.

---

## Table des matières

- [Contexte et objectifs](#contexte-et-objectifs)
- [Matériel et méthodes](#matériel-et-méthodes)
- [Fonctionnalités et scripts](#fonctionnalités-et-scripts)
- [Contraintes et limites](#contraintes-et-limites)
- [Installation](#installation)
- [Utilisation des scripts](#utilisation-des-scripts)
- [Licence](#licence)
- [Crédits et remerciements](#crédits-et-remerciements)

---

## Contexte et objectifs

La paléogénétique permet de retracer l’histoire des maladies infectieuses dans les populations anciennes. L’identification de Plasmodium dans l’ADN ancien est rendue difficile par la fragmentation, la contamination et la faible abondance des séquences cibles. Deux questions guident notre étude :
1. Peut-on confirmer la présence de Plasmodium dans ces échantillons et différencier l’ADN endogène de l’ADN environnemental ou contaminant ?
2. Peut-on identifier l’espèce présente (P. falciparum ou P. vivax) et replacer les souches détectées dans un cadre évolutif ?

---

## Matériel et méthodes

### Matériel

- **Échantillons** : 36 échantillons d’ADN ancien (os/dents), VIe-VIIe siècle, sites de Tremblay-en-France et Villiers-le-Bâcle.
- **Génomes de référence** : Plasmodium falciparum (GCA_000002765), Plasmodium vivax (GCA_000002415.2), téléchargés sur NCBI.
- **Séquençage** : librairies Illumina single-end.

### Pipeline d’analyse

1. **Contrôle qualité** : FastQC, AdapterRemoval pour filtrer et nettoyer les séquences.
2. **Alignement strict** : BWA (aln, samse) sur P. falciparum et P. vivax, choix du génome de référence selon le nombre de hits.
3. **Nettoyage des génomes** : Script Python pour ne conserver que les chromosomes pertinents de P. vivax.
4. **Alignement sensible** : BWA-aln avec paramètres adaptés à l’ADN ancien (-I 1024, -n 0.03), filtrage qualité, tri, suppression des doublons.
5. **Analyse de la couverture** : Samtools (depth, coverage), visualisation sous R (moyenne glissante, par chromosome).
6. **Validation de l’ancienneté** : MapDamage pour détecter les profils de dégradation caractéristiques.
7. **(Prévu) Analyse phylogénétique** : GATK, BEAST 2, FigTree (non réalisée par manque de données exploitables).

---

## Fonctionnalités et scripts

Le projet fournit des scripts pour automatiser chaque étape :

### Bash

- **tview.sh** : Vue alignée textuelle à une position donnée pour plusieurs fichiers BAM.
- **nb_reads.sh** : Comptage du nombre de lectures dans chaque fichier `.truncated`.
- **ali_con.sh** : Alignement compétitif sur un génome concaténé (vivax + falciparum).
- **alignement_strict.sh** : Alignement indépendant sur chaque génome avec filtrage qualité.
- **alignement2.sh** : Alignement sur P. vivax avec suppression des doublons.
- **couv.sh** : Calcul de la profondeur et de la couverture de séquençage.
- **couv_mito.sh** : Calcul spécifique pour l’ADN mitochondrial.

### R

- **graph_prof.r** : Graphiques de profondeur de séquençage (moyenne glissante).
- **graph_coverage.r** : Graphiques de la profondeur moyenne par chromosome.

### Python

- **filtrage_vivax.py** : Extraction des séquences chromosomiques de P. vivax d’un fichier FASTA.

> Une description détaillée de chaque script est disponible dans le fichier `SCRIPTS.md`.

---

## Contraintes et limites

- **Qualité et quantité des séquences** : Les analyses sont limitées par la faible quantité d’ADN de Plasmodium détecté après filtrage.
- **Contamination** : Les génomes de référence publics peuvent contenir des contigs non spécifiques, nécessitant un nettoyage préalable.
- **Absence de résultats concluants** : Les analyses de couverture et de dommages n’ont pas permis de confirmer la présence de Plasmodium dans les échantillons étudiés.
- **Calcul intensif** : Certaines étapes requièrent des ressources informatiques importantes.

---

## Installation

### Prérequis

- Unix/Linux recommandé
- Outils à installer :
  - FastQC
  - AdapterRemoval
  - BWA
  - Samtools
  - MapDamage
  - GATK
  - BEAST 2
  - FigTree
  - R et RStudio
  - Python 3

### Installation des scripts

Clonez ce dépôt puis rendez les scripts exécutables :

git clone https://gitlab.com/ptut-plasmodium/ptut.git

cd ptut

chmod +x *.sh


---

## Utilisation des scripts

Chaque script dispose d’un en-tête expliquant ses paramètres et son usage.  
Consultez `SCRIPTS.md` pour une vue d’ensemble.

Exemple d’exécution :

./alignement_strict.sh


---

## Licence

Ce projet (textes et scripts) est placé sous licence **Creative Commons Attribution – Pas d’Utilisation Commerciale 4.0 International (CC BY-NC 4.0)**.

Vous êtes libres de partager et d’adapter ce projet, à condition de créditer les auteurs, de ne pas en faire un usage commercial et d’indiquer si des modifications ont été apportées.  
Voir [le texte complet de la licence](https://creativecommons.org/licenses/by-nc/4.0/deed.fr).

---

## Crédits et remerciements

**Rédigé par** :  
Lilith PERROCHON, Guy-Perol ASSOUMANI, Antonin MÉNARD, Florent LE QUELLEC

**Supervisé par** :  
Céline BON, maîtresse de conférences au Muséum National d’Histoire Naturelle

Nous remercions chaleureusement Céline BON pour son accompagnement, ses conseils et son expertise tout au long du projet. Merci également à l’équipe pédagogique du master pour le soutien matériel et informatique, et à l’ensemble du groupe pour l’investissement et la rigueur collective.

---

*Pour plus de détails sur le protocole, les résultats et la discussion scientifique, consultez le rapport complet disponible dans ce dépôt.*