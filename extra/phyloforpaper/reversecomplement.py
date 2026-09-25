from Bio import SeqIO
from Bio.Seq import Seq

# Input and output files
input_fasta = "/hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/fasta/mc.fasta"
output_fasta = "/hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/fasta/themc.fasta"
target_header = ">mito:13590-14118(-)"  # Replace with the exact header you want to reverse complement

# Process sequences
records = []
for record in SeqIO.parse(input_fasta, "fasta"):
    if record.id == target_header:
        record.seq = record.seq.reverse_complement()
    records.append(record)

# Write modified multi-FASTA
SeqIO.write(records, output_fasta, "fasta")
