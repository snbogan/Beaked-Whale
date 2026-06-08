#!/bin/bash
#SBATCH --account=pi-jkoc
#SBATCH --partition=lab-colibri
#SBATCH --qos=pi-jkoc
#SBATCH --job-name=02_he_ho_sbredo
#SBATCH --time=3-00:00:00
#SBATCH --mail-user=snbogan@ucsc.edu
#SBATCH --mail-type=ALL
#SBATCH --output=02_he_ho_sbredo.out
#SBATCH --error=02_he_ho_sbredo.err
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=32GB

# Load bcftools
module load bcftools

# Output list of he sites (quick)
bcftools view \
    -g het \
    -v snps \
        /hb/groups/kelley_training/emma/beaked_whale/roh/bcftools_roh/sb_redo_carlhubbsi.raw.m.vcf.gz \
| bcftools query -f '%CHROM\t%POS\n' \
> /hb/groups/kelley_training/emma/beaked_whale/roh/bcftools_roh/sb_redo_carlhubbsi_manual_he_sites.txt

## Output list of ho sites (long)
# Initialize output file
> /hb/groups/kelley_training/emma/beaked_whale/roh/bcftools_roh/sb_redo_carlhubbsi_manual_ho_sites.txt

# Get list of scaffolds/contigs
bcftools index -s /hb/groups/kelley_training/emma/beaked_whale/roh/bcftools_roh/sb_redo_carlhubbsi.raw.m.vcf.gz | cut -f1 | while read CHR; do
    echo "Processing scaffold: ${CHR}"

    bcftools view \
        -r ${CHR} \
        -i 'COUNT(GT="het")=0 && COUNT(GT="mis")=0' \
        /hb/groups/kelley_training/emma/beaked_whale/roh/bcftools_roh/sb_redo_carlhubbsi.raw.m.vcf.gz \
    | bcftools query -f '%CHROM\t%POS\n' \
    >> /hb/groups/kelley_training/emma/beaked_whale/roh/bcftools_roh/sb_redo_carlhubbsi_manual_ho_sites.txt

done
