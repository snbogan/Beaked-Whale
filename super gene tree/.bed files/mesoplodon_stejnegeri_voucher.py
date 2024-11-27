#!/usr/bin/env python 
# encoding: utf-8

from Bio import SeqIO

def main():
    outf = open('/hb/groups/kelley_training/emma/beaked_whale/bwbed/bedfiles/mesoplodon_stejnegeri_voucher/mesoplodon_stejnegeri_voucher.bed', 'w')
    header = """track name=mitomesos description="m. stejnegeri mito" itemRgb=On\n"""
    outf.write(header)
    for record in SeqIO.parse(open("/hb/groups/kelley_training/emma/beaked_whale/bwbed/files/mesoplodon stejnegeri voucher/sequence.gb", "r"), "genbank") :
        for feature in record.features:
            if feature.type == 'gene':
                start = feature.location.start
                stop = feature.location.end
                try:
                    name = feature.qualifiers['gene'][0]
                except:
                    name = feature.qualifiers['locus_tag'][0]
                if feature.location.strand < 0:
                    strand = "-"
                else:
                    strand = "+"
                bed_line = "mito\t{0}\t{1}\t{2}\t1000\t{3}\t{0}\t{1}\t65,105,225\n".format(start, stop, name, strand)
                outf.write(bed_line)
    outf.close()

if __name__ == '__main__':
    main()
