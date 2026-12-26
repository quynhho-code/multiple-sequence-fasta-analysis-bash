#!/usr/bin/env bash
#Run from the directory that contains SARS_CoV_2.fasta

set -euo pipefail

input="multiple_sequence.fasta"
backup="sequence_backup.fasta"
seqfile="sequence_backup.txt"
report="report_summary.txt"
motif="ACGTAC"

if [[ -e "$report" ]]; then
   echo "$report already exists." >&2
   exit 1
fi

if [[ ! -f "$input" ]]; then
   echo "$input not found." >&2
   exit 1
fi

#The backup file has 1 line per sequence and no Windows line endings 
awk '{sub(/\r$/, "")}
     /^>/ {if (n) printf "\n"; print; n=0; next}
     {printf "%s", $0; n=1} END {if (n) printf "\n"}' "$input" > "$backup"

#Create a report summary file
touch report_summary.txt
printf "Report on random genome sequences\n" > "$report"

#Parse the seqfile
grep -v "^>" "$backup" > "$seqfile"

#Count the total sequences
sequencecount=$(grep -c ">" "$backup")
printf "\nNumber of sequences: %s\n" "${sequencecount}" >> "$report"

#Get the sequence length
printf "\nEach sequence length:\n" >> "$report"
awk '{printf "Sequence %d: %d\n", NR, length($0)}' "$seqfile" >> "$report"

#Calculate total base pairs (number & % of AT & CG)
printf "\nBase composition: \n" >> "$report"
awk '{
    s = toupper($0)
    countA = gsub("[Aa]", "", s)
    countT = gsub("[Tt]", "", s)
    countC = gsub("[Cc]", "", s)
    countG = gsub("[Gg]", "", s)
    total = countA + countT + countC + countG
    printf "Sequence %d:\n", NR
    printf "A = %d\n", countA
    printf "T = %d\n", countT
    printf "C = %d\n", countC
    printf "G = %d\n", countG
    printf "%%AT = %.2f%%\n", 100 * (countA + countT) / total
    printf "%%CG = %.2f%%\n", 100 * (countC + countG) / total}'\
    "$seqfile" >> "$report"

#Extract sequencing by getting the number of motifs for each sequence
printf "\nMotif %s hits count:\n" "$motif" >> "$report"
awk -v motif="$motif" '{
    s = toupper($0)
    hits = 0
    while ((i = index(s, motif)) > 0) {
        hits++
        s = substr(s, i + 1)
    }
    printf "Sequence %d: %d\n", NR, hits
    }' "$seqfile" >> "$report"

