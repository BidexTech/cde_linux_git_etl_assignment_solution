#!/bin/bash
#move_file.sh
# moving all csv and json files into json_and_CSV folder

# so let create csv file sample and  json sample

# Create source folder 

SOURCE_DIR="source_files"
mkdir -p "$SOURCE_DIR"

#sample  CSV files 1
echo "id,name,age" > "$SOURCE_DIR/sample1.csv"
echo "1,Afeez,29" >> "$SOURCE_DIR/sample1.csv"
echo "2,Ola,31"  >> "$SOURCE_DIR/sample1.csv"

# sample CSV files

echo "id,name,salary" > "$SOURCE_DIR/sample2.csv"
echo "1,Ada,5000" >> "$SOURCE_DIR/sample2.csv"
echo "2,Bola,6000" >> "$SOURCE_DIR/sample2.csv"

# create sample for json files

echo '{"id": 1, "name": "Afeez", "country": "Nigeria"}' > "$SOURCE_DIR/sample1.json"
echo '{"id": 2, "name": "Ola", "country": "UK"}' > "$SOURCE_DIR/sample2.json"

echo "Sample CSV and JSON files created in $SOURCE_DIR."


# Creating a target folder if it does not exist

TARGET_DIR="json_and_CSV"
mkdir -p "$TARGET_DIR"

# Move files from source to target

mv "$SOURCE_DIR"/*.csv "$SOURCE_DIR"/*.json "$TARGET_DIR"/

echo "All CSV and JSON files moved from $SOURCE_DIR to $TARGET_DIR."
echo "All JSON and CSV files moved to json_and_CSV folder"
