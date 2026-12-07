#!/bin/bash
#SBATCH --account=pi-jkoc
#SBATCH --partition=lab-colibri
#SBATCH --qos=pi-jkoc
#SBATCH --job-name=dens_psmc
#SBATCH --time=10-00:00:00
#SBATCH --mail-user=etashi@ucsc.edu
#SBATCH --mail-type=ALL
#SBATCH --error=dens_psmc.err
#SBATCH --output=dens_psmc.out
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=5
#SBATCH --mem=60GB

set -euo pipefail

# Load modules
module load bcftools/1.21
module load psmc

# Define paths
densfna=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/1psmc/dens/GCF_025265405.1/GCF_025265405.1_mMesDen1_primary_haplotype_genomic.fna
densbam=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/1psmc/dens/bam/sorted/dens.sorted.bam
densfq=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/1psmc/dens/consensusfq/dens.fq

workdir=/hb/groups/kelley_training/emma/beaked_whale/bwpsmc/1psmc/dens/

# Step 1: Generate consensus FASTQ with bcftools
echo "Running bcftools mpileup + call..."

bcftools mpileup -Q 30 -q 30 -Ou -f "$densfna" \
  "$densbam" | \
bcftools call -c -Ov | \
/hb/software/apps/bcftools/conda3-1.21/bin/vcfutils.pl vcf2fq \
  -d 7 -D 50 -Q 30 > "$densfq"

echo "Consensus FASTQ generated."

# Step 2: PSMC preprocessing
cd "$workdir"

echo "Converting FASTQ to PSMCFA..."
fq2psmcfa -q20 "$densfq" > dens.psmcfa

# Scaffolds to remove (NC_082681.1, NC_082682.1, NW_026778236.1, NW_026778237.1)
EXCLUDE="x_scaffolds.txt"

echo "Splitting PSMCFA for bootstrapping..."
splitfa dens.psmcfa > dens_split.psmcfa

# Step 3: Run PSMC bootstraps
echo "Starting PSMC bootstraps..."

for i in {1..25}; do
  echo "Running bootstrap $i"

  psmc -N25 -t15 -r5 -b \
    -p "1+1+1+1+25*2+4+6" \
    -o dens_psmc.round-$i.psmc dens_split.psmcfa &

  # Limit to 4 parallel bootstraps
  if (( i % 4 == 0 )); then
    wait
  fi
done

wait
echo "All PSMC bootstraps completed."

