library(ggplot2)

# Spécifier le dossier où se trouvent les fichiers coverage (.txt)
folder_path <- "C:/Users/loutr/Documents/UNIVERSITE/M1/Semestre2/PTUT/Données/Couverture_output"

# Lister tous les fichiers dans ce dossier qui se terminent par "_dedup_coverage.txt"
## `full.names = TRUE` permet d’obtenir le chemin complet de chaque fichier (et pas juste leur nom)
file_list <- list.files(path = folder_path, pattern = "*_dedup_coverage.txt", full.names = TRUE)

# Définir le dossier où les graphiques seront enregistrés (en .png)
output_folder <- "C:/Users/loutr/Documents/UNIVERSITE/M1/Semestre2/PTUT/Données/Graphiques/Couverture_moy_chr/"

# Boucle à travers chaque fichier trouvé dans le dossier
for (file_path in file_list) {

  # Lecture du fichier coverage (sans en-tête, donc `header = FALSE`)
  ## Donne des noms de colonnes explicites pour travailler plus facilement
  coverage_data <- read.table(file_path, header = FALSE,
                              col.names = c("rname", "startpos", "endpos", "numreads",
                                            "covbases", "coverage", "meandepth", 
                                            "meanbaseq", "meanmapq"))
  
  # Garder uniquement les 14 premières lignes correspondant aux 14 chromosomes
  coverage_data_chr <- coverage_data[1:14, ]
  
  # Récupèrer le nom du fichier (sans le chemin ni l’extension)
  file_name <- tools::file_path_sans_ext(basename(file_path))
  
  # Créer le graphique avec ggplot :
  ## - x : nom du chromosome
  ## - y : profondeur moyenne de lecture
  ## - fill : couleur par chromosome
  p <- ggplot(coverage_data_chr, aes(x = rname, y = meandepth, fill = rname)) +
    geom_bar(stat = "identity", show.legend = FALSE) +  # Barres verticales sans légende
    labs(
      title = paste("Profondeur de séquençage par chromosome -", sub("_vivax_dedup_coverage$", "", file_name)),  # Titre avec nom d’échantillon nettoyé
      x = "Chromosome",
      y = "Profondeur moyenne"
    ) +
    theme_classic() +  # Fond blanc avec axes visibles
    theme(axis.text.x = element_text(angle = 40, hjust = 1))  # Incline les étiquettes en abscisse
  
  # Sauvegarde du graphique en .png dans le dossier défini
  ## - `paste0` construit le chemin complet du fichier image
  ## - `width` et `height` définissent la taille en pouces
  ggsave(filename = paste0(output_folder, file_name, ".png"), plot = p, width = 8, height = 6)
}
