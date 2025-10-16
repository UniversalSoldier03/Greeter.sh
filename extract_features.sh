#!/usr/bin/bash

# extract_features.sh - Extract gene and exon features from a GFF file

# Check if input file is provided
if [ $# -ne 1 ]; then
    echo "Usage: $0 <input_gff_file>"
    exit 1
fi

input_file=$1

# Extract 'gene' features
awk '$3 == "gene"' "$input_file" > genes.gff

# Extract 'exon' features
awk '$3 == "exon"' "$input_file" > exons.gff

echo "Extraction complete:"
echo "  → genes.gff created"
echo "  → exons.gff created"
