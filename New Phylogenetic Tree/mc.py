#!/usr/bin/env python
# encoding: utf-8

from Bio import SeqIO

def main():
    # Open the output file in write mode
    outf = open('/hb/groups/kelley_training/emma/beaked_whale/bwphylo/bed/mc.bed', 'w')
    
    # Add a header line for the BED file
    header = """track name=mitomc description="m. carlhubbsi mito" itemRgb=On\n"""
    outf.write(header)
    
    # Parse the GenBank file
    for record in SeqIO.parse(open("/hb/groups/kelley_training/emma/beaked_whale/bwphylo/bed/correctedfinal_mitogenome", "r"), "genbank"):
        # Iterate through each feature in the GenBank record
        for feature in record.features:
            # Process only features of type 'gene' or 'tRNA' or 'rRNA' or 'CDS'
            if feature.type in ['gene', 'tRNA', 'rRNA', 'CDS']:
                start = feature.location.start
                stop = feature.location.end
                
                # Try to get the 'gene' qualifier, if not available, use 'locus_tag'
                try:
                    name = feature.qualifiers.get('gene', [None])[0]  # Use 'gene' if available
                except:
                    name = feature.qualifiers.get('locus_tag', [None])[0]  # Fall back to 'locus_tag'
                
                # If 'name' is not found, default to 'UNKNOWN'
                if not name:
                    name = "UNKNOWN"
                
                # Determine the strand based on the location's strand attribute
                strand = "-" if feature.location.strand < 0 else "+"
                
                # Format the BED line with proper values
                bed_line = "mito\t{0}\t{1}\t{2}\t1000\t{3}\t{0}\t{1}\t65,105,225\n".format(start, stop, name, strand)
                
                # Write the BED line to the output file
                outf.write(bed_line)
    
    # Close the output file
    outf.close()

if __name__ == '__main__':
    main()
