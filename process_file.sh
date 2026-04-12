#!/bin/bash

## What is the technical term for the code on Line 1

# Answer : The technical term for the code on Line 1 is "shebang" or "hashbang". It indicates the interpreter that should be used to execute the script, in this case, "/bin/bash".

## What does it accomplish

# AnswerThe shebang line tells the operating system which interpreter to use when executing the script. It allows the script to be run as an executable without needing to specify the interpreter explicitly each time. In this case, it ensures that the script is executed using the Bash shell.

# ----------------------------
# Simple File Processing Script
# ----------------------------

##Explain lines 18 - 20. What are they and where are they used later in the script?

# Lines 18-20 are variable assignments. They define the input file, output directory, and output file that will be used later in the script. The variables are used to specify the paths for reading the input data and writing the processed output.
# - `INPUT_FILE` is set to "input/test1.txt", which is the file that the script will read from.
# - `OUTPUT_DIR` is set to "output", which is the directory where the processed output will be saved.
# - `OUTPUT_FILE` is set to "output/processed.txt", which is the specific file where the processed lines will be written.   

INPUT_FILE="input/test1.txt"
OUTPUT_DIR="output"
OUTPUT_FILE="output/processed.txt"

mkdir -p "$OUTPUT_DIR"

[ -f "$OUTPUT_FILE" ] && rm "$OUTPUT_FILE"

if [ ! -f "$INPUT_FILE" ]; then
echo "Error: Input file not found!"
exit 1
fi

echo "Processing file: $INPUT_FILE"
while IFS= read -r line
do

processed_line="PROCESSED: $(echo "$line" | tr '[:lower:]' '[:upper:]')"


echo "$processed_line" >> "$OUTPUT_FILE"

done < "$INPUT_FILE"
echo "Done!"
echo "Processed lines have been saved to: $OUTPUT_FILE"