#!/usr/bin/env python
# encoding: utf-8

from Bio import SeqIO

def replace_fasta_headers(input_file, output_file, new_headers):
    with open(input_file, 'r') as infile, open(output_file, 'w') as outfile:
        header_index = 0  # To track which new header to use
        for line in infile:
            if line.startswith(">"):
                # Replace the header with the new one
                if header_index < len(new_headers):
                    outfile.write(f">{new_headers[header_index]}\n")
                    header_index += 1
                else:
                    outfile.write(line)  # If there are more headers than new headers, keep the original
            else:
                # Write sequence lines as they are
                outfile.write(line)

# Example usage:
input_file = 'bbprotein.fasta.txt'
output_file = 'bb.fasta'
new_headers = ['bb']

replace_fasta_headers(input_file, output_file, new_headers)
