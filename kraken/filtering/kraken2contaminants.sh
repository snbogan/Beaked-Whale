#!/bin/bash
#SBATCH --job-name=kraken2cpntaminants # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=kraken2c.err # error file
#SBATCH --output=kraken2c.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=20 # 20 CPUS per job
#SBATCH --mem=30GB # memory limit of 30 GB

moudle load kraken/2.1.3

  kraken2 \
    --db /hb/groups/kelley_training/emma/beaked_whale/krakken2/contaminants \
    --threads 20 \
    --memory-mapping \
    --output /hb/groups/kelley_training/emma/beaked_whale/krakken2/hcontaminants/1newkraken2-hubbs_primiary.txt \
    --report /hb/groups/kelley_training/emma/beaked_whale/krakken2/hcontaminants/1newkraken2-hubbs.report.txt \
    --classified-out /hb/groups/kelley_training/emma/beaked_whale/krakken2/hcontaminants/hubbs_classified_contaminants.fa \
    --unclassified-out /hb/groups/kelley_training/emma/beaked_whale/krakken2/hcontaminants/hubbs_unclassified_clean.fa
    --use-names \
    /hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/yahs_script/results2/results2_scaffolds_final.fa 

module load kraken/2.1.3



