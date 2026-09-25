#!/bin/bash
#SBATCH --job-name=primaryparse.sh # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=primaryparse.err # error file
#SBATCH --output=primaryparse.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=4 # 4 CPUS per job
#SBATCH --mem=1GB # memory limit of  1GB

module load miniconda3
conda activate /hb/home/etashi/envs/pairtools 

#define paths 
genome=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/yahs_script/bw.asm.hic.p_ctg.fa
alignedsam=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/samfile2/bw2.sam


#hap1
pairtools parse --min-mapq 30 --walks-policy 5unique --max-inter-align-gap 30 --nproc-in 2 --nproc-out 2 --chroms-path $genome $alignedsam > parsed.pairsam
