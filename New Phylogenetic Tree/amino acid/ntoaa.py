from Bio import SeqIO
from Bio.Seq import Seq

def translate_nucleotide_to_amino_acid(nucleotide_sequence):
    seq = Seq(nucleotide_sequence)
    protein_sequence = seq.translate()
    return str(protein_sequence)

def translate_fasta(input_fasta, output_fasta):

    with open(input_fasta, "r") as in_handle, open(output_fasta, "w") as out_handle:
        for record in SeqIO.parse(in_handle, "fasta"):
            protein_sequence = translate_nucleotide_to_amino_acid(str(record.seq))
            record.seq = Seq(protein_sequence)  
            record.id = f"{record.id}_translated" 
            SeqIO.write(record, out_handle, "fasta")

input_fasta = "mccombined.fasta"  
output_fasta = "mcaa.fasta" 

translate_fasta(input_fasta, output_fasta)


