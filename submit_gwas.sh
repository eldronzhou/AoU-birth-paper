source ./aou_dsub.bash # This file was created via notebook 01_dsub_setup.ipynb.

ARTIFACT_REGISTRY_DOCKER_REPO=us-central1-docker.pkg.dev/all-of-us-rw-prod/aou-rw-gar-remote-repo-docker-prod

pop="EUR" # change to AFR AMR

for i in {1..22}; 
do 
aou_dsub \
  --image "${ARTIFACT_REGISTRY_DOCKER_REPO}/biocontainer/plink2:alpha2.3_jan2020" \
  --disk-size 100 \
  --boot-disk-size 100 \
  --machine-type e2-highcpu-32 \
  --logging "${WORKSPACE_BUCKET}/dsub/logs/geyu-zhou/gwas/${pop}/AJ_remove/chr_${i}" \
  --env CHROM="${i}" \
  --input INPUT="gs://rw-migration-aou-xxxxxx/data/genotype/${pop}/ACAF/chr_${i}*" \
  --input PHENO="${WORKSPACE_BUCKET}/project/GWAS/birth_year/${pop}/phenotype/pheno.txt" \
  --input COVAR="${WORKSPACE_BUCKET}/project/GWAS/birth_year/${pop}/phenotype/covar.txt" \
  --input REMOVE="${WORKSPACE_BUCKET}/data/genotype/Samples/relatedness_flagged.txt" \
  --output-recursive OUTPUT="${WORKSPACE_BUCKET}/project/GWAS/birth_year/${pop}/results/" \
  --script "${WORKSPACE_BUCKET}/script/gwas.sh"
done
