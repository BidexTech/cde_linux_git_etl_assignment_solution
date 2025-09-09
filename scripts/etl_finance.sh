#!/bin/bash
#ETL finance.sh by Afeez olasunkanmi

# this is to exit immediately if commands fails. identify errors on undefined variable.
# Retuns pipeline failure if any parts fails
# the link of the exracted raw data was added to ~/.bashrc to make permanent available for this project.
 export DATA_URL="https://www.stats.govt.nz/assets/Uploads/Annual-enterprise-survey/Annual-enterprise-survey-2023-financial-year-provisional/Download-data/annual-enterprise-survey-2023-financial-year-provisional.csv"

set -euo pipefail

# Check that DATA_URL is set
if [[ -z "${DATA_URL:-}" ]]; then
  echo "❌ ERROR: DATA_URL environment variable is not set."
  exit 1
fi

# creating directories
echo "Creating directories (if missing)..."
mkdir -p raw Transformed Gold
echo "Directories created and  ready: raw, Transformed, Gold"

# Extracting the data
# Download the file from the URL stored in $DATA_URL,
# save it as raw/finance_data.csv, and do it quietly without printing logs.
echo "Extracting data CSV from $DATA_URL ..."
wget -q -O raw/finance_data.csv "$DATA_URL"

# To confirm the finance data downloaded successfully
# Check if the file exists and is not empty
if [[ -s raw/finance_data.csv ]]; then
  echo "Download complete: raw/finance_data.csv"
else
  echo "ERROR: Download failed or empty file."
  exit 2
fi

# Tranforming file
echo "Transforming data..."
# To Get header  to rename "Variable_code" and keep only needed columns
head -n 1 raw/finance_data.csv \
  | sed 's/Variable_code/variable_code/' \
  | cut -d',' -f1,5,6,9 \
  > Transformed/2023_year_finance.csv

# To Get data and keep only needed columns
tail -n +2 raw/finance_data.csv \
  | cut -d',' -f1,5,6,9 \
  >> Transformed/2023_year_finance.csv

# Confirm transformation and shows it was loaded to transformed folder.
if [[ -s Transformed/2023_year_finance.csv ]]; then
  echo "Transformation complete, file saved to the folder: Transformed/2023_year_finance.csv"
  echo "Sample (first 5 rows):"
  head -n 5 Transformed/2023_year_finance.csv
else
  echo "ERROR: Transformation failed."
  exit 3
fi
# Loading to Gold folder
echo "Copying transformed file to Gold folder..."
cp -f Transformed/2023_year_finance.csv Gold/2023_year_finance.csv

if [[ -s Gold/2023_year_finance.csv ]]; then
  echo "Load complete, file saved to the folder: Gold/2023_year_finance.csv"
else
  echo "ERROR: Load failed, file not save."
  exit 4
fi

echo "ETL completed successfully."

crontab /home/afeez/Afeez_assignment/cronjob.txt
echo "Cronjob has been set up for 12AM."

