#!/bin/bash
set -o errexit
set -o nounset

# replace the line below with your own command

plink2 --pfile /mnt/data/input/gs/fc-secure-idXXXXX/data/genotype/EUR/ACAF/chr_${CHROM} --pheno ${PHENO} --covar ${COVAR} --covar-col-nums 3-8,10-13 --no-input-missing-phenotype --glm hide-covar --remove ${REMOVE} --out ${OUTPUT}/chr_${CHROM}
