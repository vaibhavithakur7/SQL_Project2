# Why Do People Walk Away? Employee Attrition Analysis

**PDF Report:** [HR_Attrition_Report.pdf](HR_Attrition_Report.pdf)

A MySQL 8 analysis of the IBM HR Analytics sample dataset (fictional data: 1,470 employees, 35 columns).

## Files
- `hr_attrition.csv`: the data
- `setup.sql`: creates the table and loads the data
- `analysis.sql`: seven queries

## How to run
1. Save `hr_attrition.csv` in `C:/hr/`, or change the path in `setup.sql`.
2. Enable local file loading (in MySQL Workbench, add `OPT_LOCAL_INFILE=1` under the connection's Advanced settings). The server's `local_infile` setting must also be on.
3. Run `setup.sql`, then `analysis.sql`.

Data source: [Kaggle](https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset)

## Results

### Overall attrition

|employees|leavers|attrition_pct|
|---|---|---|
|1470|237|16.1|

### Attrition by department

|dept|employees|leavers|attrition_pct|
|---|---|---|---|
|Sales|446|92|20.6|
|Human Resources|63|12|19.0|
|Research & Development|961|133|13.8|

### Attrition by job role

|role|employees|leavers|attrition_pct|
|---|---|---|---|
|Sales Representative|83|33|39.8|
|Laboratory Technician|259|62|23.9|
|Human Resources|52|12|23.1|
|Sales Executive|326|57|17.5|
|Research Scientist|292|47|16.1|
|Manufacturing Director|145|10|6.9|
|Healthcare Representative|131|9|6.9|
|Manager|102|5|4.9|
|Research Director|80|2|2.5|

### Does overtime matter?

|overtime|employees|leavers|attrition_pct|
|---|---|---|---|
|Yes|416|127|30.5|
|No|1054|110|10.4|

### Attrition by monthly income band

|income_band|employees|leavers|attrition_pct|
|---|---|---|---|
|1. Under 3k|395|113|28.6|
|2. 3k to 6k|519|66|12.7|
|3. 6k to 10k|275|33|12.0|
|4. 10k and above|281|25|8.9|

### Attrition by years at the company

|tenure|employees|leavers|attrition_pct|
|---|---|---|---|
|1. 0-2 years|342|102|29.8|
|2. 3-5 years|434|60|13.8|
|3. 6-10 years|448|55|12.3|
|4. Over 10 years|246|20|8.1|

### Highest-paid employee in each department (window function)

|Department|EmployeeNumber|JobRole|MonthlyIncome|
|---|---|---|---|
|Human Resources|1338|Manager|19717|
|Research & Development|259|Manager|19999|
|Sales|1282|Manager|19847|

## Author
Vaibhavi Thakur
