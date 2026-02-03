# *********************************
# Code Template for Mini R project
# Fairtree Risk
# ********************************

# Setup: Uncomment the lines below and run to install needed packages.

install.packages("tidyverse", type = "binary")
install.packages("lubridate", type = "binary")
install.packages("TTR", type = "binary")
install.packages("PerformanceAnalytics", type = "binary")
install.packages("PortfolioAnalytics", type = "binary")
install.packages("ROI", type = "binary")
install.packages("ROI.plugin.glpk", type = "binary")
install.packages("ROI.plugin.quadprog", type = "binary")
install.packages("xts", type = "binary")

# Load Packages:

library(tidyverse)
library(lubridate)
library(TTR)
library(PerformanceAnalytics)
library(PortfolioAnalytics)
library(ROI)
library(ROI.plugin.glpk)
library(ROI.plugin.quadprog)
library(xts)

set.seed(1234) 

# Exercise: 

# Replace '...' with your code.
# Feel free to use more lines of code to solve the problem.
# Just save the final output in the suggested variables.

## Question 1
AAPL_raw = read_csv("Fairtree Project/AAPL.csv")  #Importing and storing the data into variable

## Question 2
q2 =AAPL_raw%>% filter(Date == ymd("2020-03-20")) %>%  #keeping only rows from 2020-03-20
  select(1,2, 5, 7)                                        #then keep columns 1,2, 5, and 7 as required

## Question 3
AAPL = AAPL_raw%>% 
  mutate(Ticker = "AAPL") %>%                   #here we are adding a ticker column
  rename_with(~sub("^AAPL[._]", "", .x)) %>%    # removing 'AAPL.' prefix , this can help when you want to easily combine multiple stocks into one dataset
  relocate(Ticker)                              #making a ticker column on its own makes the data more tidy and easier to read and interpret
q3 = AAPL %>% filter(Date == ymd("2020-03-20")) %>%
  select(Open , Close , Adjusted )              #THe select function here is used to choose which columns to be displayed 

## Question 4

AAPL_duplicates = unique(AAPL$Date[duplicated(AAPL$Date)]) #this stores the duplicates into a variable 
AAPL = AAPL[!duplicated(AAPL$Date), ]                      #This removes the date duplicates in the dataset

## Question 5
AAPL_returns = AAPL  %>%        
  mutate(Date = ymd(Date) ) %>%                  # sort by date
  arrange(Date) %>%
  mutate(Daily_returns= Adjusted / lag(Adjusted)-1)     #using formula for returns from basic finance theory
q5 = AAPL_returns%>%
  filter( Date== ymd("2020-01-22")) %>%
  select(Date , Adjusted , Daily_returns)

## Question 6


my_cols <- c("Date", "Open", "High", "Low", "Close", "Volume", "Adjusted")    #Please note i have amended the column vector specifically the 'date' column to 'Date' for consistency purposes.

MSFT = read_csv("Fairtree Project/MSFT.csv", col_names = my_cols,skip=1 ,  show_col_types = FALSE)%>% # we need to have skip=1 so that R can skip one row and does no treat it as data ,this is because we assigned our own column names.
  mutate(Date = ymd(Date)) %>%
  arrange(Date) %>%
  distinct(Date, .keep_all = TRUE)              #alternatively we could use the duplicated function used in Q4 to remove the duplicates , they work in the same manner.
AMZN = read_csv("Fairtree Project/AMZN.csv", col_names = my_cols,skip =1 , show_col_types = FALSE) %>%
  mutate(Date = ymd(Date)) %>%
  arrange(Date) %>%
  distinct(Date, .keep_all = TRUE)
GOOG = read_csv("Fairtree Project/GOOG.csv", col_names = my_cols,skip =1, show_col_types = FALSE) %>%
  mutate(Date = ymd(Date)) %>%
  arrange(Date) %>%
  distinct(Date, .keep_all = TRUE)
META = read_csv("Fairtree Project/META.csv", col_names = my_cols,skip =1, show_col_types = FALSE) %>%
  mutate(Date = ymd(Date)) %>%
  arrange(Date) %>%
  distinct(Date, .keep_all = TRUE)
NFLX = read_csv("Fairtree Project/NFLX.csv", col_names = my_cols,skip =1, show_col_types = FALSE) %>%
  mutate(Date = ymd(Date)) %>%
  arrange(Date) %>%
  distinct(Date, .keep_all = TRUE)
NVDA = read_csv("Fairtree Project/NVDA.csv", col_names = my_cols,skip =1, show_col_types = FALSE) %>%
  mutate(Date = ymd(Date)) %>%
  arrange(Date) %>%
  distinct(Date, .keep_all = TRUE)

## Question 7
stock_data_raw = bind_rows(
  MSFT  %>% mutate(Ticker = "MSFT"),
  AMZN  %>% mutate(Ticker = "AMZN"),
  GOOG  %>% mutate(Ticker  = "GOOG"),
  META  %>% mutate(Ticker = "META"),
  NFLX  %>% mutate(Ticker = "NFLX"),
  NVDA  %>% mutate(Ticker = "NVDA"),
  AAPL  %>% mutate(Ticker = " AAPL")
)

## Question 7
q7 = stock_data_raw

## Question 8
q8 = q7 %>%
  group_by(Ticker) %>%
  arrange(Date, .by_group = TRUE) %>%
  slice(1)

## Question 9
stock_data_ranges = stock_data_raw %>%
  group_by(Ticker) %>%
  summarise(
    minimum_date = min(Date , na.rm = TRUE),            #this returns the minimum date which happens to be the latest date
    maximum_date = max(Date , na.rm = TRUE),           #This returns the maximum date which happens to be the earliest date
    .groups = "drop"
  )

## Question 10

lo = max(stock_data_ranges$minimum_date, na.rm = TRUE)
hi = min(stock_data_ranges$maximum_date, na.rm = TRUE)
#Now we take the per ticker min/max dates from question 9, computes the overlap over all tickers (lo = latest of the mins, hi = earliest of the maxes), and then filters the original stock data to keep only rows whose Date falls between lo and hi
if (lo <= hi) {
  stock_data = stock_data_raw %>%
    filter(Date >= lo, Date <= hi)
} else {
  stock_data = stock_data_raw %>% slice(0)   #no overlap across all tickers
  warning("No overlapping date range across all tickers.")
}


## Question 11
#please note i have amended the 'q1_plot' variable to be q11_plot
library(ggplot2)
q11_plot = ggplot(stock_data, aes(Date, Adjusted)) +
  geom_line() +
  facet_wrap(~ Ticker) +
  scale_x_date(date_breaks = "1 year", date_labels = "%Y",
               expand = expansion(mult = c(.01, .03))) +
  scale_y_continuous(labels = label_number()) +
  labs(title = "Adjusted Price Over Time", y = "Adjusted")



q11_plot # display plot

#Comment:
#Each of the graph shows the adjusted price over time of each stock over the minimum and maximum date range.
#We observe a fair general trend over time of the stocks, however the pace of growth in each stock differs.
#NFLX shows more volatility. 
#NVDA shows the strongest recent growth(steepest), while NFLX and META display larger swings.


#****************
# BONUS QUESTIONS
#****************

# Question 12
#i have added some few elements to the plots code on question 11 to make it look nicer and clearer for each stock .
q12 = ggplot(stock_data, aes(Date, Adjusted)) +
  geom_line(linewidth = 0.4) +
  facet_wrap(~ Ticker, scales = "free_y", ncol = 3) +
  scale_x_date(date_breaks = "1 year", date_labels = "%Y",
               expand = expansion(mult = c(.01, .03))) +
  labs(title = "Adjusted Prices by Stock", x = NULL, y = NULL) +
  theme_minimal(base_size = 11) +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1),
    strip.text = element_text(face = "bold"),
    panel_spacing = unit(1, "lines"),
    strip.background = element_blank()
  )
q12


# Question 13
# a table that i would find useful would be the percentage increase table  for each stock , since the stocks appear to be increasing so a percentage increase table would make sense
q13 =  stock_data %>%
  group_by(Ticker) %>%
  summarise(
    start_price = first(Adjusted),
    end_price   = last(Adjusted),
    percentage_change  = (end_price / start_price - 1) * 100,   #using percentage increase formula
    .groups = "drop"
  )

q13


# Question 14

## optimization problem
## Constraints: Full Investment and Long only
## Objectives: Minimum Variance portfolio and Maximum portfolio Return

### use xts to convert data from a dataframe to a time series
### Remember to use the optimize_method = "ROI"



library(xts)
library(PortfolioAnalytics)
library(PerformanceAnalytics)
library(ROI)
library(ROI.plugin.quadprog)


stck_xts = stock_data %>%
  tidyr::pivot_wider(names_from = Ticker, values_from = Adjusted) %>%  #the pivot_wider function reshapes the data from long format which is the one row per stock data format into wide format , one column per stock
  as.data.frame()           #converts to data frame


rownames(stck_xts) = make.unique(as.character(stck_xts$Date))  # getting stck_xts$Date as row names
stck_xts$Date = NULL


stck_xts = as.xts(stck_xts)


returns_xts = Return.calculate(stck_xts)[-1]   # dropping first NA


tickers = colnames(returns_xts)

portf = portfolio.spec(assets = tickers)

#This where we introduce theconstraints: full investment  and long only
portf = add.constraint(portf, type = "full_investment")
portf = add.constraint(portf, type = "long_only")

portf_minvar = add.objective(portf, type = "risk", name = "var")

opt_minvar = optimize.portfolio(
  R = returns_xts,
  portfolio = portf_minvar,
  optimize_method = "ROI"
)


portf_maxret = add.objective(portf, type = "return", name = "mean")

opt_maxret = optimize.portfolio(
  R = returns_xts,
  portfolio = portf_maxret,
  optimize_method = "ROI"
)
#getting the weightsof the portfolio
weights_minvar = extractWeights(opt_minvar)
weights_maxret =extractWeights(opt_maxret)

portfolio_optimal_weights = list(
  minimum_variance = weights_minvar,
  maximum_return   = weights_maxret
)

#Question 14 was tricky to to do using R , the answer is incorrect as it appears as NA values , however i am very familiar with doing it on excel.

