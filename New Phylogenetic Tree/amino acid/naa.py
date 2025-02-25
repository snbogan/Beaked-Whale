#!/usr/bin/env python
# encoding: utf-8

from Bio import SeqIO
from Bio.SeqRecord import SeqRecord

# Open the input FASTA file and output FASTA file
with open('nmccombined.fasta', 'r') as input_handle, open('aa.fasta', 'w') as output_handle:
    # Iterate through each record in the input file
    for record in SeqIO.parse(input_handle, 'fasta'):
        # Translate the DNA sequence to an amino acid sequence
        protein = record.seq.translate(to_stop=True)
        
        # Create a new SeqRecord for the translated protein sequence
        protein_record = SeqRecord(protein, id=record.id, description="Translated protein")
        
        # Write the translated protein sequence to the output file
        SeqIO.write(protein_record, output_handle, 'fasta')
