from Bio import SeqIO

def nucleotide_to_amino_acid(nucleotide_sequence):
    from Bio.Seq import Seq
    seq = Seq(nucleotide_sequence)
    protein_sequence = seq.translate()
    return str(protein_sequence)

input_fasta = "mccombined.fasta"  
output_fasta = "mcaa.fasta" 

def translate_fasta(input_fasta, output_fasta):  
    with open(input_fasta, "r") as in_handle, open(output_fasta, "w") as out_handle:
        for record in SeqIO.parse(in_handle, "fasta"):
            protein_sequence = nucleotide_to_amino_acid(str(record.seq))
            
            record.seq = protein_sequence  
            SeqIO.write(record, out_handle, "fasta")

translate_fasta(input_fasta, output_fasta)

