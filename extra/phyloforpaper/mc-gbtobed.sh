#!/usr/bin/env python
# encoding: utf-8

from Bio import SeqIO

def main():
    outf = open('/hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/bedfiles/mc.bed', 'w')
    
    header = """track name=mitomc description="m. carlhubbsi mito" itemRgb=On\n"""
    outf.write(header)
    
    for record in SeqIO.parse(open("/hb/groups/kelley_training/emma/beaked_whale/phyloforpaper/gbfiles/mc.gb", "r"), "genbank"):
        for feature in record.features:
            if feature.type in ['CDS']:
                start = feature.location.start
                stop = feature.location.end
                
                try:
                    name = feature.qualifiers.get('gene', [None])[0] 
                except:
                    name = feature.qualifiers.get('locus_tag', [None])[0]  
                
                if not name:
                    name = "UNKNOWN"
                
                strand = "-" if feature.location.strand < 0 else "+"
                
                bed_line = "mito\t{0}\t{1}\t{2}\t1000\t{3}\t{0}\t{1}\t65,105,225\n".format(start, stop, name, strand)
                
                outf.write(bed_line)
    
    outf.close()

if __name__ == '__main__':
    main()
