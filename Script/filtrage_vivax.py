input_file = "P_vivax.fna"
output_file = "P_vivax_chr.fna"

with open(input_file, "r") as infile, open(output_file, "w") as outfile:
    garder = False
    for ligne in infile:
        if ligne.startswith(">"):
            if "NC" in ligne:
                garder = True
                outfile.write(ligne)
            else:
                garder = False
        elif garder:
            outfile.write(ligne)
