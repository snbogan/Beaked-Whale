#!/usr/bin/env python
# encoding: utf-8

from Bio import SeqIO

def replace_with_one_header(input_file, output_file, new_header):
    with open(input_file, 'r') as infile, open(output_file, 'w') as outfile:
        sequences = []
        
        for line in infile:
            if not line.startswith(">"):  # Collect sequences (skip headers)
                sequences.append(line.strip())
        
        # Write the new header
        outfile.write(f"{new_header}\n")
        
        # Write all sequences in one block
        outfile.write("".join(sequences))

# Example usage:
input_file = 'translate.fasta.txt'  # Input file with original headers
output_file = 'mc.fasta'  # Output file with a single header
new_header = '>mc'  # The new header to replace all others

replace_with_one_header(input_file, output_file, new_header)
