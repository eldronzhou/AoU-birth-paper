#!/bin/sh -l

#SBATCH -A zhou1633
#SBATCH --nodes 1 
#SBATCH -c 1
#SBATCH -p cpu
#SBATCH -q standby
#SBATCH --mem 1G
#SBATCH --time 30:00
#SBATCH --job-name LDSC


i=${SLURM_ARRAY_TASK_ID}

TRAIT_DIR=PGC/

FILES=($(ls ${TRAIT_DIR}/*.sumstats.gz))

TRAIT=$(basename ${FILE} .sumstats.gz)

TOTAL=${#FILES[@]}

PER_JOB=10
START=$(( (SLURM_ARRAY_TASK_ID - 1) * PER_JOB ))
END=$(( START + PER_JOB - 1 ))

for (( i=START; i<=END && i<TOTAL; i++ ))
do
FILE=${FILES[$i]}
TRAIT=$(basename ${FILE} .sumstats.gz)
~/software/ldsc/ldsc.py --rg data/EUR_hm3.txt.gz,${FILE} --ref-ld-chr ../1000G/LDSC/LDscore/LDscore. --w-ld-chr ../1000G/LDSC/LDscore/LDscore. --out gen_corr/${TRAIT}
done

