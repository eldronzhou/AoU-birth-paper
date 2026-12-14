#!/bin/sh -l

#SBATCH -A zhou1633
#SBATCH --nodes 1 
#SBATCH -c 9
#SBATCH -q standby
#SBATCH -p cpu
#SBATCH --mem 20G
#SBATCH --time 4:00:00
#SBATCH --job-name SDPR


i=${SLURM_ARRAY_TASK_ID}

/depot/zhou1633/apps/SDPR/SDPR -mcmc -ref_dir /depot/zhou1633/data/SDPR_ref/1000G_EUR_noMHC/ -ss NEB_cleaned.sumstats -N 713860 -chr ${i} -n_threads 9 -out SDPR_chr${i}.txt


