# Fairtree-Project
Fairtree Risk – Mini R Project (Data Wrangling, Time Series &amp; Portfolio Optimisation)

## Overview
This project cleans, combines, analyzes, and visualizes daily price data for **seven major US stocks** using **R**.  
It covers the full workflow from raw CSV ingestion to **return engineering**, **exploratory visualization**, and **portfolio optimization** under realistic constraints.

The project demonstrates practical data skills commonly used in **risk**, **asset management**, and **quantitative analysis** roles.

## Dataset
- Daily price data for:
  - AAPL, MSFT, AMZN, GOOG, META, NFLX, NVDA
- Each dataset includes open, close, and adjusted prices
- Raw files contain inconsistencies that are intentionally resolved in this project

## What This Project Does

### 1) Data Standardization
- Reads each stock CSV into R
- Removes ticker prefixes from column names
- Adds a `ticker` column to identify each stock
- Ensures consistent schema across all datasets

### 2) Data Quality Checks
- Identifies duplicate dates per stock
- Stores duplicate dates for auditing
- Removes duplicates to ensure clean time series

### 3) Return Engineering
- Calculates **daily returns** using adjusted prices
- Uses lagged values to ensure correct alignment
- Validates calculated returns on specific dates

### 4) Multi-Asset Dataset Construction
- Combines all stocks into a single dataframe (`stock_data_raw`)
- Displays first observation per stock
- Computes min/max available dates per ticker
- Filters to a **common overlapping date range**
- Final analysis dataset stored as `stock_data`

### 5) Visualization
- Plots adjusted prices over time for all stocks
- Uses faceting to create individual subplots per ticker
- Provides clear visual comparison of price dynamics

### 6) Portfolio Optimization (Bonus)
- Constructs a portfolio using cleaned return data
- **Constraints:**
  - Fully invested
  - Long-only
- **Objectives:**
  - Minimum variance portfolio
  - Maximum return portfolio
- Optimization implemented using **ROI**
- Optimal portfolio weights stored in `portfolio_optimal_weights`

## Results

- Successfully cleaned and aligned price data for **7 US equities**
- Removed all duplicate observations and standardized column naming
- Generated daily return series suitable for risk analysis
- Produced clear, faceted visualizations of adjusted price histories
- Identified a common date range where all assets have complete data
- Computed:
  - **Long-only minimum variance portfolio weights**
  - **Long-only maximum return portfolio weights**
- Delivered an end-to-end reproducible analysis pipeline in R

## Tech Stack
- **Language:** R
- **Core packages:**
  - `readr`, `dplyr`, `lubridate`, `ggplot2`
- **Finance & optimization:**
  - `PerformanceAnalytics`, `PortfolioAnalytics`
  - `TTR`, `xts`
  - `ROI`, `ROI.plugin.glpk`, `ROI.plugin.quadprog`

## How to Run
1. Install **R** and **RStudio**
2. Open `Template_Code.R`
3. Install required packages listed at the top of the script
4. Run the script from top to bottom

## Notes for Recruiters
This project demonstrates:
- Clean, readable R code using tidyverse conventions
- Practical data engineering for multi-asset datasets
- Time-series return construction
- Visualization for exploratory financial analysis
- Portfolio optimization under realistic constraints
