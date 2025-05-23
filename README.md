# 🧬 Identification de *Plasmodium* dans des librairies d’ADN ancien

## Présentation du projet

Ce projet a pour objectif la détection et la caractérisation de *Plasmodium* dans des échantillons d’ADN ancien extraits de restes humains médiévaux, à l’aide d’une approche bioinformatique rigoureuse. Il s’inscrit dans le cadre d’un projet tutoré à l’UMR 7206 Éco-anthropologie (MNHN, CNRS, Université Paris Cité), sous la direction de Céline BON.

Les analyses s’appuient sur des données issues de sites archéologiques du Bassin parisien (Tremblay-en-France, Villiers-le-Bâcle), séquencées en single-end, en comparaison avec les génomes de référence de *Plasmodium falciparum* et *Plasmodium vivax*.

---

## 🧭 Table des matières

- [Contexte et objectifs](#contexte-et-objectifs)
- [Matériel et méthodes](#matériel-et-méthodes)
- [Fonctionnalités et scripts](#fonctionnalités-et-scripts)
- [Contraintes et limites](#contraintes-et-limites)
- [Installation](#installation)
- [Utilisation des scripts](#utilisation-des-scripts)
- [Licence](#licence)
- [Crédits et remerciements](#crédits-et-remerciements)

---

## 🎯 Contexte et objectifs

La paléogénomique permet de retracer l’histoire des maladies infectieuses au sein des populations anciennes. Cependant, identifier des traces de *Plasmodium* dans de l’ADN dégradé pose plusieurs défis : fragmentation, contamination, et très faible abondance des séquences pathogènes.

Notre étude s’articule autour de deux questions centrales :

1. Peut-on confirmer la présence de *Plasmodium* dans ces échantillons, et distinguer l’ADN authentique des contaminations ?
2. Peut-on identifier l’espèce détectée (*P. falciparum* ou *P. vivax*) et replacer les souches dans un cadre phylogénétique cohérent ?

---

## 🧪 Matériel et méthodes

### Échantillons

- **Origine** : 36 échantillons osseux et dentaires (VIe–VIIe siècle)
- **Sites** : Tremblay-en-France, Villiers-le-Bâcle (Bassin parisien)
- **Type de séquençage** : Illumina single-end

### Références génomiques

- *Plasmodium falciparum* (GCA_000002765)
- *Plasmodium vivax* (GCA_000002415.2)  
Sources : [NCBI](https://www.ncbi.nlm.nih.gov)

### Pipeline bioinformatique

1. **Contrôle qualité** : FastQC, AdapterRemoval  
2. **Alignement strict** : BWA (aln/samse) sur les deux génomes de référence  
3. **Nettoyage des références** : Script Python pour filtrer les chromosomes pertinents (*P. vivax*)  
4. **Alignement sensible** : Paramètres optimisés pour l’ADN ancien (`-I 1024 -n 0.03`), filtrage qualité, tri, suppression des doublons  
5. **Analyse de couverture** : Samtools + visualisation sous R (moyenne glissante par chromosome)  
6. **Validation de l’ancienneté** : Profils de dommages via MapDamage  
7. **(Prévu) Analyse phylogénétique** : GATK, BEAST 2, FigTree (non réalisée faute de données exploitables)

---

## 🧰 Fonctionnalités et scripts

### Scripts Bash

- `tview.sh` : Affichage textuel aligné de fichiers BAM à une position donnée  
- `nb_reads.sh` : Comptage du nombre de lectures dans les fichiers `.truncated`  
- `ali_con.sh` : Alignement compétitif sur un génome concaténé (*falciparum* + *vivax*)  
- `alignement_strict.sh` : Alignement indépendant avec filtrage qualité  
- `alignement2.sh` : Alignement optimisé sur *P. vivax* avec dédoublonnage  
- `couv.sh` : Calcul de profondeur et couverture  
- `couv_mito.sh` : Analyse spécifique de la couverture mitochondriale

### Scripts R

- `graph_prof.r` : Graphiques de profondeur (moyenne glissante)  
- `graph_coverage.r` : Visualisation de la couverture moyenne par chromosome

### Script Python

- `filtrage_vivax.py` : Extraction des chromosomes pertinents du FASTA *P. vivax*

> 📄 Pour une documentation complète de chaque script, consultez `SCRIPTS.md`.

---

## ⚠️ Contraintes et limites

- **Quantité de signal** : Faible abondance d’ADN parasitaire malgré le filtrage  
- **Contamination des références** : Présence de contigs non spécifiques dans les génomes publics  
- **Résultats non concluants** : Aucune preuve formelle de présence de *Plasmodium* dans les échantillons  
- **Exigences matérielles** : Certaines étapes demandent des ressources de calcul importantes

---

## ⚙️ Installation

### Prérequis

- Environnement Unix/Linux
- Outils nécessaires :
  - `FastQC`, `AdapterRemoval`, `BWA`, `Samtools`, `MapDamage`
  - `GATK`, `BEAST 2`, `FigTree`
  - `R` (+ RStudio recommandé)
  - `Python 3`

### Installation

```bash
git clone https://gitlab.com/ptut-plasmodium/ptut.git
cd ptut
chmod +x *.sh
````

---

## ▶️ Utilisation des scripts

Chaque script Bash ou Python est auto-documenté via un en-tête décrivant ses paramètres et son fonctionnement.

Exemple d’exécution :

```bash
./alignement_strict.sh
```

Pour un aperçu global, consultez le fichier `SCRIPTS.md`.

---

## 📄 Licence

Ce projet est mis à disposition sous **Creative Commons Attribution – Pas d’Utilisation Commerciale 4.0 International (CC BY-NC 4.0)**.
Vous pouvez l’utiliser et le modifier librement à condition de :

* créditer les auteurs ;
* ne pas en faire un usage commercial ;
* indiquer toute modification.

👉 [Texte complet de la licence](https://creativecommons.org/licenses/by-nc/4.0/deed.fr)

---

## 👥 Crédits et remerciements

**Réalisé par** :
Lilith PERROCHON, Guy-Perol ASSOUMANI, Antonin MÉNARD, Florent LE QUELLEC

**Encadré par** :
Céline BON — Maîtresse de conférences, Muséum National d’Histoire Naturelle

Nos remerciements les plus sincères à Céline BON pour son accompagnement, ses conseils et son expertise. Merci également à l’équipe pédagogique du master pour le soutien matériel et logistique, et à tous les membres du groupe pour leur investissement et leur professionnalisme.

---

📘 *Pour plus de détails scientifiques, consultez le rapport complet disponible dans ce dépôt.*
