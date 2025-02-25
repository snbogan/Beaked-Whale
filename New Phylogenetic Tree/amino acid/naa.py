#!/usr/bin/env python
# encoding: utf-8

from Bio import SeqIO
from Bio.Seq import Seq
from Bio.SeqRecord import SeqRecord

# Function to translate nucleotide sequence to protein with IUPAC handling
def translate_nucleotide_to_amino_acid(nucleotide_sequence):
    seq = Seq(nucleotide_sequence)
    protein_sequence = seq.translate(to_stop=True)  # Translate to protein and stop at stop codon
    return protein_sequence

# Function to process FASTA file and translate sequences
def translate_fasta(input_fasta, output_fasta):
    with open(input_fasta, "r") as in_handle, open(output_fasta, "w") as out_handle:
        for record in SeqIO.parse(in_handle, "fasta"):
            # Translate the nucleotide sequence to a protein sequence
            protein_sequence = translate_nucleotide_to_amino_acid(str(record.seq))
            
            # Create a new SeqRecord for the protein sequence
            protein_record = SeqRecord(protein_sequence, id=f"{record.id}_translated", description="Translated sequence")
            
            # Write the translated sequence to the output file
            SeqIO.write(protein_record, out_handle, "fasta")

# Example usage
input_fasta = "mc.fasta"  # Path to your input FASTA file
output_fasta = "mcaa.fasta"  # Path where the translated output should be saved

translate_fasta(input_fasta, output_fasta)
