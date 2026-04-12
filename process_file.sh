#!/bin/bash

## What is the technical term for the code on Line 1
## What does it accomplish

# ----------------------------
# Simple File Processing Script
# ----------------------------

##Explain lines 11 - 13. What are they and where are they used later in the script?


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