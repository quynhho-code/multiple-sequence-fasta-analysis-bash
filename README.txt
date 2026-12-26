# multiple-sequence-fasta-analysis-bash

# Description:
Use Bash command lines to download a multiple sequences fasta file. Build a Bash script to create a backup file, remove the headers, and copy the sequences into a backup file. Count the number of sequences and its length, calculate AT and CG content, and get the number of motif hits for each sequence. Create a report and summary file that contains the analysis.

# Core Workflow:
Genome multiple sequences fasta file
-> Remove headers
-> Get the number of sequences
-> Count the sequence length
-> Calculate AT and CG content
-> Count the number of ACGTAC hits in each sequence
-> Display results in a report file

# Workflow:
1. Input file: The Bash program receives a multiple sequences fasta file.
2. Get the number of sequences by counting the number of headers.
3. Parse the sequence: If the sequences span across multiple lines, turn them into one line, and put the one-line sequences into "sequence_backup.fasta" file. Remove the headers and copy the clean one-line sequences without headers into a "sequence_backup.txt" file.
4. Sequence length: Get each sequence's length by counting the number of characters in every line in the file.
5. Calculate base composition: count the numbers of A, T, C, and G in each sequence and calculate the percentage of AT and CG (other characters such as N are excluded).
6. Motif hits: count the occurrences of motif (motif="ACGTAC") in every sequence.
7. Report: Display the analysis in "report_summary.txt" file.

# How to run:
1. Place the multiple sequences fasta file and name it "multiple_sequence.fasta" in the same folder of the bash script.
2. Run the bash script on terminal: $bash analyzingsequence_script.sh
The script will not overwrite an existing report_summary.txt. Rename or delete it before running the script again.

# Example:
1. Input:
>seq1
ATCG
CGAT
>seq2
AGCTTAGC
2. Backup fasta file:
>seq1
ATCGCGAT
>seq2
ACGTACAA
3. Backup plain text file:
ATCGCGAT
ACGTACAA
4. Output to a report file;
Number of sequences: 2

Each sequence length:
Sequence 1: 8
Sequence 2: 8

Base composition:
Sequence 1:
A = 2
T = 2
C = 2
G = 2
%AT = 50.00%
%CG = 50.00%
Sequence 2:
A = 4
T = 1
C = 2
G = 1
%AT = 62.50%
%CG = 37.50%

Motif ACGTAC
Sequence 1: 0
Sequence 2: 1

# What I learned:
Through this project, I've learned:
- Bash command lines
- Cleaning and parsing multiple sequences using command lines
- Basic genome calculations and analysis

# Future improvements:
- Work with multiple fasta file with multiple sequences
- Extract more patterns

# Technologies:
- Bash, awk, grep (Linux/macOS)
- Git/GitHub
