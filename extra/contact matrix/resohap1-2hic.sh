#!/bin/bash
#SBATCH --job-name=resohap1-2hic.sh # Name the job to the queue 
#SBATCH --time=10-00:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --error=resohap1-2hic.err # error file
#SBATCH --output=resohap1-2hic.out # out file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=16 # 16 CPUS per job
#SBATCH --mem=48GB # memory limit of 48 GB

module load java/8u151

#define paths
mappedpairs1=/hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/mapped/hap1mapped.pairs
jar=/hb/home/etashi/envs/juicertools/juicer_tools_1.22.01.jar
hic1=/hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/contact_map/reso_hap1_contact-map.hic
genome1=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap1/hap1.genome
mappedpairs2=/hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/mapped/hap2mapped.pairs
hic2=/hb/groups/kelley_training/emma/beaked_whale/bwcontactmatrix/contact_map/reso_hap2_contact-map.hic
genome2=/hb/groups/kelley_training/emma/beaked_whale/bwscaffolding/yahs/hap2/hap2.genome

#create contact matrix
# hap1
java -Xmx48000m -Djava.awt.headless=true -jar $jar pre \
  --threads 16 \
  --res 10000,25000,50000,100000,250000,500000,1000000 \
  $mappedpairs1 $hic1 $genome1

# hap2
java -Xmx48000m -Djava.awt.headless=true -jar $jar pre \
  --threads 16 \
  --res 10000,25000,50000,100000,250000,500000,1000000 \
  $mappedpairs2 $hic2 $genome2

