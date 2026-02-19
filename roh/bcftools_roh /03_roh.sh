#!/bin/bash
#SBATCH --account=pi-jkoc
#SBATCH --partition=lab-colibri
#SBATCH --qos=pi-jkoc
#SBATCH --job-name=04_roh
#SBATCH --time=3-00:00:00
#SBATCH --mail-user=snbogan@ucsc.edu
#SBATCH --mail-type=ALL
#SBATCH --output=04_roh_out/04_roh_%A_%a.out
#SBATCH --error=04_roh_err/04_roh_%A_%a.err
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=32GB
#SBATCH --array=0-4

module load bcftools

# Output directory
OUTDIR=/hb/groups/kelley_training/emma/beaked_whale/roh

# Species list (array index maps to these)
SPECIES=(appu bidens dens hubbs mirus)

SPECIES_NAME=${SPECIES[$SLURM_ARRAY_TASK_ID]}
SNP_VCF=${OUTDIR}/filtered_vcfs/${SPECIES_NAME}.callable.vcf.gz

# AF values to iterate over
AF_VALUES=(0.1 .1 .2 .3 .4 .49)

for AF in "${AF_VALUES[@]}"; do
    # Special case for 0.0001
    if [[ "$AF" == "0.0001" ]]; then
        AF_TAG="00"
    else
        # Multiply by 100 and format as 2-digit integer
        AF_TAG=$(printf "%02d" $(echo "$AF * 100" | bc))
    fi

    bcftools roh \
        --AF-dflt ${AF} \
        --rec-rate 1.133e-8 \
        --skip-indels \
        --output-type sr \
        --viterbi-training 1e-10 \
        --output ${OUTDIR}/${SPECIES_NAME}_roh_af${AF_TAG}.txt \
        ${SNP_VCF}
done
