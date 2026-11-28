# data-analytics-projects
Beginner data analytics projects: Excel data preprocessing and a Power BI AI jobs market dashboard. BCA (Data Analytics &amp; AI), LPU.
# Excel Data Preprocessing

A first-semester practice task on preparing data for analysis and machine learning, done in Microsoft Excel.

## Dataset
A small sample of 6 hospital billing records with these columns: Patient ID, City, Service Type, Bill Amount (₹) and Satisfaction.

## What I did
- **Min-max normalisation** of the Bill Amount column, scaling values to a 0 to 1 range
- **Label encoding** of the City column (Jalandhar = 0, Ludhiana = 1, Amritsar = 2, Patiala = 3)
- **One-hot encoding** of categorical columns
- **Summary statistics** using Excel formulas: minimum, maximum, average and record counts

## Results
- Minimum bill: ₹1,800, which scales to 0
- Maximum bill: ₹22,000, which scales to 1
- Average bill for Ludhiana: ₹13,100
- Records from Jalandhar: 2

## Skills practised
Excel formulas, data scaling, categorical encoding, data cleaning basics

## File
`excel-data-preprocessing.xlsx`

---
Made by Lovish, BCA (Data Analytics and AI), Lovely Professional University.
