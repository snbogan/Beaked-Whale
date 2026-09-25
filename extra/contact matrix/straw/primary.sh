#!/bin/bash
#SBATCH --job-name=primary # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=primary.err # error file
#SBATCH --output=primary.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=1 # 1CPUS per job
#SBATCH --mem=10GB # memory limit of 10 GB

python3 test_straw.py

module load miniconda3
conda activate straw_env

import hicstraw

records = hicstraw.straw("KR", "/hb/home/etashi/lab/beaked_whale/newscaffolding/primary/hic/newprimaryout_JBAT.hic", "1", "1", "BP", 1000000)

for r in records[:10]:
    print(r.binX, r.binY, r.counts)
