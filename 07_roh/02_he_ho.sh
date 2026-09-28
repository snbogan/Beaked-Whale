#!/bin/bash
#SBATCH --account=pi-jkoc
#SBATCH --partition=lab-colibri
#SBATCH --qos=pi-jkoc
#SBATCH --job-name=02_he_ho
#SBATCH --time=3-00:00:00
#SBATCH --mail-user=snbogan@ucsc.edu
#SBATCH --mail-type=ALL
#SBATCH --output=02_he_ho_out/%A_%a.out
#SBATCH --error=02_he_ho_err/%A_%a.err
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=32GB
#SBATCH --array=0-4

module load bcftools

PREFIXES=(
    "hubbs"
    "appu"
    "dens"
    "mirus"
    "bidens"
)

IDX=${SLURM_ARRAY_TASK_ID}
PREFIX=${PREFIXES[$IDX]}
WORKDIR="/hb/groups/kelley_training/emma/beaked_whale/roh/bcftools_roh"
VCF="${WORKDIR}/${PREFIX}.raw.m.vcf.gz"
HE="${WORKDIR}/${PREFIX}_manual_he_sites.txt"
HO="${WORKDIR}/${PREFIX}_manual_ho_sites.txt"

echo "Processing $PREFIX: $(date)"

bcftools view -g het -v snps "$VCF" \
    | bcftools query -f '%CHROM\\t%POS\\n' > "$HE"

> "$HO"
bcftools index -s "$VCF" | cut -f1 | while read -r CHR; do
    echo "Processing scaffold: $CHR"
    bcftools view -r "$CHR" \
        -i 'COUNT(GT="het")=0 && COUNT(GT="mis")=0' \
        "$VCF" \
    | bcftools query -f '%CHROM\\t%POS\\n' >> "$HO"
done

echo "HE/HO sites completed for $PREFIX"
