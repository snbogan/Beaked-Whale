#!/bin/bash
#SBATCH --job-name=03_he
#SBATCH --time=3-00:00:00
#SBATCH --mail-user=snbogan@ucsc.edu
#SBATCH --mail-type=ALL
#SBATCH --output=03_he_out/03_he_%A_%a.out
#SBATCH --error=03_he_err/03_he_%A_%a.err
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=10GB
#SBATCH --array=0-4

module load bcftools

# Base directory for VCFs
VCFDIR=/hb/groups/kelley_training/emma/beaked_whale/roh

VCFS=(
  hubbs.raw.vcf.gz
  appu.raw.vcf.gz
  bidens.raw.vcf.gz
  mirus.raw.vcf.gz
  dens.raw.vcf.gz
)

VCF=${VCFDIR}/${VCFS[$SLURM_ARRAY_TASK_ID]}
PREFIX=$(basename ${VCF} .raw.vcf.gz)

OUTDIR=${VCFDIR}/heterozygosity
VCFOUTDIR=${VCFDIR}/filtered_vcfs
mkdir -p ${OUTDIR} ${VCFOUTDIR}

OUT=${OUTDIR}/${PREFIX}_He.txt
FILTERED_VCF=${VCFOUTDIR}/${PREFIX}.callable.vcf.gz

echo "Sample: ${PREFIX}" > ${OUT}
echo "VCF: ${VCF}" >> ${OUT}
echo "Filtered VCF: ${FILTERED_VCF}" >> ${OUT}
echo "" >> ${OUT}

# Filtering criteria (adjust as needed)
FILTER_EXPR='GT!="./." && DP>=5 && DP<=100 && QUAL>=20'

# Write filtered VCF
bcftools view -i "${FILTER_EXPR}" -Oz -o ${FILTERED_VCF} ${VCF}

# Index filtered VCF
bcftools index -f ${FILTERED_VCF}

# Count callable sites
CALLABLE=$(bcftools view -H ${FILTERED_VCF} | wc -l)

# Count heterozygous sites
HETS=$(bcftools query -f '[%GT\n]' ${FILTERED_VCF} \
  | grep -c -E '^0/1$|^1/0$')

# Calculate heterozygosity
He=$(echo "${HETS} / ${CALLABLE}" | bc -l)

echo "Callable sites: ${CALLABLE}" >> ${OUT}
echo "Heterozygous sites: ${HETS}" >> ${OUT}
echo "He (hets / callable): ${He}" >> ${OUT}
