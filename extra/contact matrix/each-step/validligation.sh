#!/bin/bash
#SBATCH --job-name=hap1_validligation # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=hap1v.err # error file
#SBATCH --output=hap1v.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=16 # 16 CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB

module load miniconda3
conda activate /hb/home/etashi/envs/pairtools 

#define paths 
hap1genome=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap1/bw.asm.hic.hap1.p_ctg.fa
hap1alignedsam=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap1/samfile/bwhap1.sam
hap2genome=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap2/bw.asm.hic.hap2.p_ctg.fa
hap2alignedsam=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap2/samfile/bwhap2.sam

#hap1
pairtools parse --min-mapq 30 --walks-policy 5unique --max-inter-align-gap 30 --nproc-in 4 --nproc-out 4 --chroms-path $hap1genome $hap1alignedsam >  hap1parsed.pairsam
#hap2
pairtools parse --min-mapq 30 --walks-policy 5unique --max-inter-align-gap 30 --nproc-in 4 --nproc-out 4 --chroms-path $hap2genome $hap2alignedsam >  hap2parsed.pairsam
