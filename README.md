# AoU-birth-paper
Scripts for analysis in birth year GWAS paper

The `data/` directory has the LDSC and GSEM compatible format of European birth year GWAS summary statistics (`EUR_hm3.txt.gz`, `EUR_clean_gsem.txt.gz`), and European birth year GWAS summary statistics from individuals born after 1960 (`EUR_1960_hm3.txt.gz`, `EUR_1960_clean_gsem.txt.gz`).

# Analysis

GWAS was performed using `gwas.sh` and `submit_gwas.sh` on All of Us Workbench 2.0. We are not able to share the individual phenotype and genotype files due to All of Us access policy. If you want to run the scripts on Workbench 2.0, make sure you follow the [guideline](https://support.researchallofus.org/hc/en-us/articles/4692986669332-Use-dsub-in-the-All-of-Us-Researcher-Workbench) to set up the dsub appropriately. 

PGS was constructed using SDPR (SDPR.sh). The PGS weights are stored in the `PGS_weight/` directory. GWAS by subtraction and GSEM analysis was performed using `gsub.R` and `gsem.R`. 
