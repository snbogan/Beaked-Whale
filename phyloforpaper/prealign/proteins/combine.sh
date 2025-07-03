#!/bin/bash
#SBATCH --job-name=combine # Name the job 
#SBATCH --time=0-04:00:00 # Wall clock time limit in Days-Hours:min:seconds
#SBATCH --mail-user=etashi@ucsc.edu # send updates to my email
#SBATCH --mail-type=ALL # send all types of updates
#SBATCH --output=combine.out # output file
#SBATCH --error=combine.err # error file
#SBATCH --ntasks=1 # Run 1 job
#SBATCH --ntasks-per-node=1 # one task per computer
#SBATCH --cpus-per-task=2 # 2 CPUS per job
#SBATCH --mem=4GB # memory limit of 4 GB

module load seqtk

#ha
seqtk seq -A /hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/proteinfasta/hapro.fasta | grep -v '^>' | tr -d '\n' | awk '{print ">ha_protein_mitogenes\n" $0}' > /hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/prealignfasta/protein/ha-prealign.fasta

#bb
seqtk seq -A /hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/proteinfasta/bbpro.fasta | grep -v '^>' | tr -d '\n' | awk '{print ">bb_protein_mitogenes\n" $0}' > /hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/prealignfasta/protein/bb-prealign.fasta

#me 
seqtk seq -A /hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/proteinfasta/mepro.fasta | grep -v '^>' | tr -d '\n' | awk '{print ">me_protein_mitogenes\n" $0}' > /hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/prealignfasta/protein/me-prealign.fasta

#zc
seqtk seq -A /hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/proteinfasta/zcpro.fasta | grep -v '^>' | tr -d '\n' | awk '{print ">zc_protein_mitogenes\n" $0}' > /hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/prealignfasta/protein/zc-prealign.fasta

#md
seqtk seq -A /hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/proteinfasta/mdpro.fasta | grep -v '^>' | tr -d '\n' | awk '{print ">md_protein_mitogenes\n" $0}' > /hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/prealignfasta/protein/md-prealign.fast

#mgr 
seqtk seq -A /hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/proteinfasta/mgrpro.fasta | grep -v '^>' | tr -d '\n' | awk '{print ">mgr_protein_mitogenes\n" $0}' > /hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/prealignfasta/protein/mgr-prealign.fast

#mgi
seqtk seq -A /hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/proteinfasta/mgipro.fasta | grep -v '^>' | tr -d '\n' | awk '{print ">mgi_protein_mitogenes\n" $0}' > /hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/prealignfasta/protein/mgi-prealign.fast

#ip
seqtk seq -A /hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/proteinfasta/ippro.fasta | grep -v '^>' | tr -d '\n' | awk '{print ">ip_protein_mitogenes\n" $0}' > /hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/prealignfasta/protein/ip-prealign.fasta

#ms
seqtk seq -A /hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/proteinfasta/mspro.fasta | grep -v '^>' | tr -d '\n' | awk '{print ">ms_protein_mitogenes\n" $0}' > /hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/prealignfasta/protein/ms-prealign.fasta

#mm
seqtk seq -A /hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/proteinfasta/mmpro.fasta | grep -v '^>' | tr -d '\n' | awk '{print ">mm_protein_mitogenes\n" $0}' > /hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/prealignfasta/protein/mm-prealign.fasta

#mb
seqtk seq -A /hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/proteinfasta/mbpro.fasta | grep -v '^>' | tr -d '\n' | awk '{print ">mb_protein_mitogenes\n" $0}' > /hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/prealignfasta/protein/mb-prealign.fasta

#mc
seqtk seq -A /hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/proteinfasta/mcpro.fasta | grep -v '^>' | tr -d '\n' | awk '{print ">mc_protein_mitogenes\n" $0}' > /hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/prealignfasta/protein/mc-prealign.fasta



