# Lego Set Data Analysis Project

## Source
Data sourced from [Maven Analytics](https://mavenanalytics.io/data-playground/lego-sets)

## Initial Data Details
- Initial row count: 18,456

---

## Project Overview
This project involves exploring Lego set data primarily for practicing data analysis techniques and building filters in Power BI. The focus is on understanding the dataset and preparing it for visualization.

---

## Data Exploration and Cleaning in SQL

- The column "ï»¿set_id" was incorrectly named; it has been renamed to "set_id".
- To ensure data integrity, duplicates were checked. No duplicates were found initially.
- Checked for missing years, as well as ensuring any themes, category, and the like were unneccessary
- Created a new table copy without the urls, then exported it         
            
## Power BI Visualization
In Power BI, the analysis is kept simple with three main visual components:

- Bar Chart: Displays the average retail price in the US for each theme group.
- Filters: Allows filtering by category, theme group, and theme.
- Table: Shows themes alongside the average number of pieces, mini-figures, and retail price in the US.
