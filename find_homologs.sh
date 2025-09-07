#!/bin/bash

QUERY=$1
SUBJECT=$2
OUTPUT=$3

makeblastdb -in "$SUBJECT" -dbtype nucl -out subject_db > /dev/null 2>&1
tblastn -query "$QUERY" -db subject_db -outfmt "6 qseqid sseqid pident length qlen" -max_target_seqs 1000000 \
    | awk '{ if($3>30 && $4/$5>0.9) print $0 }' > "$OUTPUT"
wc -l < "$OUTPUT"