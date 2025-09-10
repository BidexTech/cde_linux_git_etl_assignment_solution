# CoreDataEngineers Linux + Git ETL Assignment Solution
Author
Afeez Olasunkanmi

##  Overview
This repository contains my solution to the **CoreDataEngineers Data Engineer ETL Assignment**. 
The infrastructure is Linux-based, and all tasks are implemented using **Bash scripting** ,**Git & Github**, **PostgreSQL SQL queries** and **Drawio for creating the pipline**.

---

## ETL Pipeline

The following diagram shows the end-to-end ETL pipeline 
![ETL Pipeline](./images/etl_pipline.png)

### 1. Extract
- Downloaded CSV data from [Stats NZ Annual Enterprise Survey 2023](https://www.stats.govt.nz/assets/Uploads/Annual-enterprise-survey/Annual-enterprise-survey-2023-financial-year-provisional/Download-data/annual-enterprise-survey-2023-financial-year-provisional.csv).
- Saved into a folder called `raw`.

### 2. Transform
- Renamed the column `Variable_code` to `variable_code`.
- Selected only columns: `Year`, `Value`, `Units`, `variable_code`.
- Saved the output as `Transformed/2023_year_finance.csv`.

### 3. Load
- Loaded the transformed file into the `Gold` directory.
- Confirmed file exists in the `Gold` folder.

### 4. Automation
- Added a **cron job** to run the ETL script daily at **12:00 AM**.
- Example cron entry:
  ```bash
  0 0 * * * /home/afeez/Afeez_assignment/etl_finance.sh >> /home/afeez/Afeez_assignment/etl_finance.log 2>&1

## Move Files Script

- Created a sample files in my scripts for CSV and json and stored

This script moves all CSV and JSON files from a source folder into a target folder named `json_and_CSV`.

- Source folder: `source_files`
- Target folder: `json_and_CSV`
- The script works for one or more CSV/JSON files.

# Parch & Posey Market Analysis  

CoreDataEngineers is diversifying into the sales of goods and services.  
To understand the market, our organisation needs to analyse the competitor **Parch and Posey** using their sales dataset.  

This assignment involves:  
1. Writing a **Bash script** to automate the loading of CSV files into a PostgreSQL database.  
2. Writing **SQL scripts** to answer specific analysis questions posed by our manager, **Ayoola**.  

---

## Project Structure for posey
1. Afeez_assignment # Folder
images/ # contains pipline image
Scripts/
 Bash/ # Bash automation scripts (database setup, CSV loading)
 SQL/ # SQL scripts with analysis queries 
posey_csv/ # Raw CSV files (accounts.csv, orders.csv, region.csv, etc.)

2. Create PostgreSQL Database & User

Make sure PostgreSQL is installed and running. Then, create the user and database:

3. Load CSV Data into PostgreSQL

I use use a bash script (copy_posey.sh) to automate data loading.

cd Scripts/Bash
chmod +x copy_posey.sh
./copy_posey.sh

This script will:

Create the posey database (if not already created).

Loop through CSV files in posey_csv/.

Load each CSV file into the corresponding PostgreSQL table.

- Example Output:
Loading CSV files into database: posey
Password for user airflow:
COPY 351
Password for user airflow:
COPY 6912
Password for user airflow:
COPY 4
Password for user airflow:
COPY 50
Password for user airflow:
COPY 9073
All CSV files have been loaded successfully into database: posey

- SQL Analysis Questions & Solutions

All SQL queries are stored inside Scripts/SQL/.
Each query file includes detailed comments explaining the logic.

- Notes:
I face permission issues, then replace COPY (server-side) with \copy in psql (client-side).

## ETL Architecture

The following diagram shows the end-to-end ETL pipeline for the Parch & Posey data analysis project:

![ETL Pipeline](./images/etl_pipline_posey.png)

## Git Workflow Notes

- Created repository `cde_linux_git_etl_assignment_solution`.
- Added `.gitignore` to exclude CSV and JSON files.
- Pushed code to `etl_pipline` branch instead of `master`.
- Open a Pull Request from `etl_pipline` → `master`.

