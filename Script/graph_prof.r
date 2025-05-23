# Définir le dossier contenant les fichiers de profondeur de séquençage (coverage par position)
folder_path <- "C:/Users/loutr/Documents/UNIVERSITE/M1/Semestre2/PTUT/Données/Couverture_output"

# Lister tous les fichiers se terminant par "_dedup_depth.txt" dans ce dossier
## -> full.names = TRUE permet d'obtenir les chemins complets (utiles pour lire les fichiers)
file_list <- list.files(path = folder_path, pattern = "*_dedup_depth.txt", full.names = TRUE)

# Définir le dossier de sortie où les graphiques seront enregistrés
output_folder <- "C:/Users/loutr/Documents/UNIVERSITE/M1/Semestre2/PTUT/Données/Graphiques/Profondeur_moy_pos/"

# Boucle sur chaque fichier de la liste
for (file_path in file_list) {
  
  # Lire les données de profondeur depuis le fichier courant
  ## Le fichier n'a pas d'en-têtes donc on les définit manuellement
  depth_data <- read.table(file_path, header = FALSE, 
                           col.names = c("chromosome", "position", "coverage"))
  
  # Extraire le nom de base du fichier (sans le chemin ni l’extension)
  ## Cela servira à nommer le graphique sauvegardé
  file_name <- tools::file_path_sans_ext(basename(file_path))
  
  # Calculer une moyenne glissante sur une fenêtre de 1000 positions
  ## - align = "left" : la moyenne est alignée avec le début de la fenêtre
  ## - fill = NA : les positions sans suffisamment de points pour calculer la moyenne seront remplies avec NA
  depth_data$rolling_mean = rollmean(depth_data$coverage, k = 1000, align = "left", fill = NA)
  
  # Supprimer les lignes contenant des NA (résultant de la fin de la série où la fenêtre dépasse)
  depth_data_smooth = na.omit(depth_data)
  
  # Créer un graphique avec ggplot2 :
  ## - Axe X : position génomique
  ## - Axe Y : couverture moyenne (moyenne glissante)
  ## - Courbe rouge représentant la tendance lissée
  ## - Titre personnalisé avec le nom de l’échantillon
  p <- ggplot(depth_data_smooth, aes(x = position, y = rolling_mean)) +
    geom_line(color = "red") +
    labs(title = paste("Profondeur de couverture (moyenne glissante 1000 pb) -",
                       sub("_vivax_dedup_depth$", "", file_name)),
         x = "Position", y = "Couverture moyenne") +
    theme_classic()
  
  # Sauvegarder le graphique au format PNG dans le dossier spécifié
  ## - Le fichier est nommé avec le nom du fichier d'origine
  ## - Dimensions en pouces : 8 x 6
  ggsave(filename = paste0(output_folder, file_name, ".png"),
         plot = p, width = 8, height = 6)
}
