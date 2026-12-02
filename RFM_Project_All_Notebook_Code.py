# RFM Customer Segmentation Project — Notebook Code Archive
# Source: Cleaned_file_online(2).ipynb (the notebook copy used in this project)
#
# IMPORTANT:
# - This file collects the code cells in their original notebook order.
# - The Jupyter notebook remains the main, executed project artifact.
# - Some cells are exploratory/repeated and depend on variables created in
#   earlier notebook cells. Run the notebook for the intended workflow.
# - File paths such as the Excel/CSV names must match your local project folder.
# - This archive preserves the notebook code; it is not a refactored pipeline.


# ========================================================================
# Original notebook cell 1
# ========================================================================
print("Jupyter is working!")

# ========================================================================
# Original notebook cell 2
# ========================================================================
import pandas as pd

df = pd.read_csv(
    "Final_Cleaned_Retail_Dataset.csv",
    nrows=5
)

display(df)

# ========================================================================
# Original notebook cell 3
# ========================================================================
import pandas as pd

df = pd.read_csv(
    "Final_Cleaned_Retail_Dataset.csv",
    usecols=[
        "Invoice",
        "Quantity",
        "InvoiceDate",
        "Price",
        "Customer ID",
        "Revenue"
    ],
    parse_dates=["InvoiceDate"],
    low_memory=False
)

print("Dataset Loaded Successfully!")
print("Rows and Columns:", df.shape)
print(df.info())

# ========================================================================
# Original notebook cell 4
# ========================================================================
# Data Quality Analysis

print("Dataset Shape:", df.shape)

print("\nMissing Values:")
print(df.isnull().sum())

print("\nDuplicate Records:")
print(df.duplicated().sum())

print("\nNegative Quantity:")
print((df["Quantity"] < 0).sum())

print("\nNegative Revenue:")
print((df["Revenue"] < 0).sum())

print("\nCancelled Invoices:")
print(df["Invoice"].str.startswith("C").sum())

# ========================================================================
# Original notebook cell 5
# ========================================================================
# Investigating Duplicate Records

print("Total Duplicate Rows:", df.duplicated().sum())

print("\nSample Duplicate Records:")

display(
    df[df.duplicated(keep=False)]
    .sort_values("Invoice")
    .head(20)
)

print("\nUnique Invoices:", df["Invoice"].nunique())

print("Unique Customers:", df["Customer ID"].nunique())

# ========================================================================
# Original notebook cell 6
# ========================================================================
# FINAL DATA CLEANING + RFM ANALYSIS

import pandas as pd
import numpy as np

# 1. Clean data types
df["Invoice"] = df["Invoice"].astype(str)
df["InvoiceDate"] = pd.to_datetime(df["InvoiceDate"], errors="coerce")

df["Customer ID"] = pd.to_numeric(df["Customer ID"], errors="coerce")
df["Quantity"] = pd.to_numeric(df["Quantity"], errors="coerce")
df["Price"] = pd.to_numeric(df["Price"], errors="coerce")
df["Revenue"] = pd.to_numeric(df["Revenue"], errors="coerce")

# 2. Remove duplicates and invalid records
df = df.drop_duplicates()

df = df.dropna(subset=[
    "Invoice", "InvoiceDate", "Customer ID",
    "Quantity", "Price", "Revenue"
])

df = df[
    (~df["Invoice"].str.startswith("C")) &
    (df["Quantity"] > 0) &
    (df["Price"] > 0) &
    (df["Revenue"] > 0)
].copy()

df["Customer ID"] = df["Customer ID"].astype("int64")

# 3. Calculate RFM
snapshot_date = df["InvoiceDate"].max() + pd.Timedelta(days=1)

rfm = df.groupby("Customer ID").agg(
    Recency=("InvoiceDate", lambda x: (snapshot_date-x.max()).days),
    Frequency=("Invoice", "nunique"),
    Monetary=("Revenue", "sum")
).reset_index()

# 4. Calculate RFM Scores
rfm["R_Score"] = pd.qcut(
    rfm["Recency"].rank(method="first"),
    5, labels=[5,4,3,2,1]
).astype(int)

rfm["F_Score"] = pd.qcut(
    rfm["Frequency"].rank(method="first"),
    5, labels=[1,2,3,4,5]
).astype(int)

rfm["M_Score"] = pd.qcut(
    rfm["Monetary"].rank(method="first"),
    5, labels=[1,2,3,4,5]
).astype(int)

rfm["RFM_Score"] = (
    rfm["R_Score"].astype(str) +
    rfm["F_Score"].astype(str) +
    rfm["M_Score"].astype(str)
)

# 5. Customer Segmentation
def segment(row):
    r, f, m = row["R_Score"], row["F_Score"], row["M_Score"]

    if r >= 4 and f >= 4 and m >= 4:
        return "Champions"
    elif r >= 3 and f >= 4:
        return "Loyal Customers"
    elif r >= 4 and f <= 2:
        return "New Customers"
    elif r <= 2 and f >= 3:
        return "At Risk"
    elif r <= 2 and f <= 2:
        return "Hibernating"
    else:
        return "Potential Loyalists"

rfm["Segment"] = rfm.apply(segment, axis=1)

# 6. Save files
df.to_csv("Cleaned_Retail_Data.csv", index=False)
rfm.to_csv("RFM_Customer_Segments.csv", index=False)

print("RFM PROJECT COMPLETED!")
print("Cleaned Transactions:", len(df))
print("Total Customers:", len(rfm))
print("\nCustomer Segments:")
print(rfm["Segment"].value_counts())

display(rfm.head(10))

# ========================================================================
# Original notebook cell 7
# ========================================================================
import pandas as pd

file_path = "Final_Cleaned_Retail_Dataset.xlsx"

df = pd.read_excel(file_path, engine="openpyxl")

print("Dataset loaded successfully!")
print("Shape:", df.shape)

display(df.head())
print(df.info())

# ========================================================================
# Original notebook cell 8
# ========================================================================

print("Dataset Shape:", df.shape)

print("\nAvailable Columns:")
print(df.columns.tolist())

print("\nData Types:")
print(df.dtypes)

print("\nMissing Values:")
print(df.isnull().sum())

# ========================================================================
# Original notebook cell 9
# ========================================================================

import pandas as pd
import matplotlib.pyplot as plt

# Convert date column
df["InvoiceDate"] = pd.to_datetime(df["InvoiceDate"])

# Create monthly analysis
df["Year_Month"] = df["InvoiceDate"].dt.to_period("M")

monthly_sales = df.groupby("Year_Month").agg(
    Total_Revenue=("Revenue", "sum"),
    Total_Orders=("Invoice", "nunique"),
    Active_Customers=("Customer ID", "nunique")
).reset_index()

monthly_sales["Year_Month"] = (
    monthly_sales["Year_Month"].astype(str)
)

# Display results
display(monthly_sales)

# Monthly Revenue Trend
plt.figure(figsize=(14, 6))

plt.plot(
    monthly_sales["Year_Month"],
    monthly_sales["Total_Revenue"],
    marker="o"
)

plt.title("Monthly Revenue Trend")
plt.xlabel("Month")
plt.ylabel("Revenue")
plt.xticks(rotation=90)
plt.grid(True)
plt.tight_layout()
plt.show()

# ========================================================================
# Original notebook cell 10
# ========================================================================

# CUSTOMER BEHAVIOUR ANALYSIS

import pandas as pd
import matplotlib.pyplot as plt

# Customer-level aggregation
customer_analysis = df.groupby("Customer ID").agg(
    Total_Orders=("Invoice", "nunique"),
    Total_Revenue=("Revenue", "sum"),
    Last_Purchase=("InvoiceDate", "max")
).reset_index()

# Average Order Value
customer_analysis["Average_Order_Value"] = (
    customer_analysis["Total_Revenue"] /
    customer_analysis["Total_Orders"]
)

# Repeat vs One-time customers
customer_analysis["Customer_Type"] = (
    customer_analysis["Total_Orders"]
    .apply(lambda x: "Repeat Customer" if x > 1 else "One-time Customer")
)

# Summary
print("CUSTOMER BEHAVIOUR SUMMARY")

print("Total Customers:", len(customer_analysis))

print("Repeat Customers:",
      (customer_analysis["Customer_Type"] == "Repeat Customer").sum())

print("One-time Customers:",
      (customer_analysis["Customer_Type"] == "One-time Customer").sum())

print("Average Customer Revenue:",
      round(customer_analysis["Total_Revenue"].mean(), 2))

print("Average Order Value:",
      round(customer_analysis["Average_Order_Value"].mean(), 2))

# Customer Type Distribution
customer_counts = customer_analysis["Customer_Type"].value_counts()

customer_counts.plot(
    kind="bar",
    figsize=(8,5),
    title="Repeat vs One-time Customers"
)

plt.xlabel("Customer Type")
plt.ylabel("Number of Customers")
plt.xticks(rotation=0)
plt.tight_layout()
plt.show()

# ========================================================================
# Original notebook cell 11
# ========================================================================

# PARETO ANALYSIS - 80/20 RULE

# Sort customers by revenue
pareto = customer_analysis.sort_values(
    by="Total_Revenue",
    ascending=False
).copy()

# Calculate revenue contribution
total_revenue = pareto["Total_Revenue"].sum()

pareto["Revenue_Contribution_%"] = (
    pareto["Total_Revenue"] / total_revenue * 100
)

# Cumulative revenue contribution
pareto["Cumulative_Revenue_%"] = (
    pareto["Revenue_Contribution_%"].cumsum()
)

# Cumulative customer percentage
pareto["Cumulative_Customer_%"] = (
    (range(1, len(pareto) + 1))
)

pareto["Cumulative_Customer_%"] = (
    pareto["Cumulative_Customer_%"] / len(pareto) * 100
)

# Customers contributing to 80% revenue
customers_80 = pareto[
    pareto["Cumulative_Revenue_%"] <= 80
]

print("PARETO ANALYSIS RESULTS")

print("Total Customers:", len(pareto))

print("Customers contributing up to 80% revenue:",
      len(customers_80))

print("Customer Percentage:",
      round(len(customers_80) / len(pareto) * 100, 2), "%")

# Pareto Chart
plt.figure(figsize=(12,6))

plt.plot(
    pareto["Cumulative_Customer_%"],
    pareto["Cumulative_Revenue_%"],
    label="Cumulative Revenue"
)

plt.axhline(
    y=80,
    linestyle="--",
    label="80% Revenue"
)

plt.axvline(
    x=20,
    linestyle="--",
    label="20% Customers"
)

plt.title("Customer Revenue Pareto Analysis")
plt.xlabel("Cumulative % of Customers")
plt.ylabel("Cumulative % of Revenue")
plt.legend()
plt.grid(True)
plt.tight_layout()
plt.show()

display(pareto.head(10))

# ========================================================================
# Original notebook cell 13
# ========================================================================

import pandas as pd
import matplotlib.pyplot as plt

# Customer Segment Performance Analysis

segment_analysis = rfm.groupby("Segment").agg(
    Total_Customers=("Customer ID", "nunique"),
    Total_Revenue=("Monetary", "sum"),
    Average_Revenue=("Monetary", "mean"),
    Average_Frequency=("Frequency", "mean"),
    Average_Recency=("Recency", "mean")
).reset_index()

# Revenue Contribution
segment_analysis["Revenue_Contribution_%"] = (
    segment_analysis["Total_Revenue"] /
    segment_analysis["Total_Revenue"].sum() * 100
)

segment_analysis = segment_analysis.sort_values(
    by="Total_Revenue",
    ascending=False
)

print("CUSTOMER SEGMENT PERFORMANCE")
display(segment_analysis.round(2))


# Chart 1: Revenue by Segment
plt.figure(figsize=(12, 6))

plt.bar(
    segment_analysis["Segment"],
    segment_analysis["Total_Revenue"]
)

plt.title("Revenue by Customer Segment")
plt.xlabel("Customer Segment")
plt.ylabel("Total Revenue")
plt.xticks(rotation=45)
plt.tight_layout()
plt.show()


# Chart 2: Customer Distribution
plt.figure(figsize=(12, 6))

plt.bar(
    segment_analysis["Segment"],
    segment_analysis["Total_Customers"]
)

plt.title("Customer Distribution by Segment")
plt.xlabel("Customer Segment")
plt.ylabel("Number of Customers")
plt.xticks(rotation=45)
plt.tight_layout()
plt.show()

# ========================================================================
# Original notebook cell 14
# ========================================================================

print("RFM Columns:")
print(rfm.columns.tolist())

print("\nDataFrame Shape:")
print(rfm.shape)

print("\nFirst 5 Rows:")
display(rfm.head())

# ========================================================================
# Original notebook cell 15
# ========================================================================

# EXPORT FINAL RFM PROJECT DATA

# 1. Customer-level RFM data
rfm.to_csv(
    "RFM_Customer_Segments.csv",
    index=False
)

# 2. Segment-level performance summary
segment_analysis.to_csv(
    "RFM_Segment_Performance.csv",
    index=False
)

print("FILES EXPORTED SUCCESSFULLY!")

print("\nCustomer-level data:")
print(rfm.shape)

print("\nSegment-level data:")
print(segment_analysis.shape)

print("\nExported files:")
print("1. RFM_Customer_Segments.csv")
print("2. RFM_Segment_Performance.csv")

# ========================================================================
# Original notebook cell 16
# ========================================================================

import pandas as pd
import numpy as np
from pathlib import Path

# Excel file location
excel_file = Path("Cleaned file online 1.xlsx")

# Check worksheets
xls = pd.ExcelFile(excel_file)
print("Worksheets:", xls.sheet_names)

# Load original transaction sheets
df_2009 = pd.read_excel(
    excel_file,
    sheet_name="Year 2009-2010"
)

df_2010 = pd.read_excel(
    excel_file,
    sheet_name="Year 2010-2011"
)

# Combine both datasets
df = pd.concat(
    [df_2009, df_2010],
    ignore_index=True
)

print("\nDataset loaded successfully!")
print("Total Rows:", df.shape[0])
print("Total Columns:", df.shape[1])

# ========================================================================
# Original notebook cell 17
# ========================================================================
import pandas as pd
import numpy as np

# Load only original transaction sheets
df_2009 = pd.read_excel(
    excel_file,
    sheet_name="Year 2009-2010"
)

df_2010 = pd.read_excel(
    excel_file,
    sheet_name="Year 2010-2011"
)

# Combine both datasets
df = pd.concat(
    [df_2009, df_2010],
    ignore_index=True
)

print("Dataset loaded successfully!")
print("Total Rows:", df.shape[0])
print("Total Columns:", df.shape[1])

# ========================================================================
# Original notebook cell 19
# ========================================================================
df = pd.read_excel(excel_file, sheet_name='Year 2009-2010')
display(df.head())
print('Shape:', df.shape)
display(df.info())

# ========================================================================
# Original notebook cell 21
# ========================================================================
df = pd.read_excel(excel_file, sheet_name='Year 2010-2011')
display(df.head())
print('Shape:', df.shape)
display(df.info())

# --- Original notebook cell 22: prose note (not executable Python; omitted) ---

# ========================================================================
# Original notebook cell 23
# ========================================================================
df = pd.read_excel(excel_file, sheet_name='Data Quality Report 2009-2010')
display(df.head())
print('Shape:', df.shape)
display(df.info())

# ========================================================================
# Original notebook cell 25
# ========================================================================
df = pd.read_excel(excel_file, sheet_name='Data Quality Report 2010-2011')
display(df.head())
print('Shape:', df.shape)
display(df.info())

# ========================================================================
# Original notebook cell 27
# ========================================================================
data = {sheet: pd.read_excel(excel_file, sheet_name=sheet) for sheet in xls.sheet_names}
[(sheet, frame.shape) for sheet, frame in data.items()]

# ========================================================================
# Original notebook cell 28
# ========================================================================

# Check dataset dimensions
print("Dataset Shape:", df.shape)

# First 5 rows
display(df.head())

# Column names
print("\nColumn Names:")
print(df.columns.tolist())

# Missing values
print("\nMissing Values:")
print(df.isnull().sum())

# Duplicate records
print("\nDuplicate Records:", df.duplicated().sum())

# ========================================================================
# Original notebook cell 29
# ========================================================================

import pandas as pd
from pathlib import Path

excel_file = Path("Cleaned file online 1.xlsx")

df_2009 = pd.read_excel(
    excel_file,
    sheet_name="Year 2009-2010"
)

df_2010 = pd.read_excel(
    excel_file,
    sheet_name="Year 2010-2011"
)

df = pd.concat([df_2009, df_2010], ignore_index=True)

print("Dataset loaded successfully!")
print("Total Rows:", df.shape[0])
print("Total Columns:", df.shape[1])

# ========================================================================
# Original notebook cell 30
# ========================================================================
print("Hello Shivansh")

# ========================================================================
# Original notebook cell 31
# ========================================================================
import pandas as pd
from pathlib import Path

excel_file = Path("Cleaned file online 1.xlsx")

print("File exists:", excel_file.exists())

# ========================================================================
# Original notebook cell 32
# ========================================================================
xls = pd.ExcelFile(excel_file)

print("Total Worksheets:", len(xls.sheet_names))
print("Worksheet Names:")
print(xls.sheet_names)

# ========================================================================
# Original notebook cell 33
# ========================================================================
df_2009 = pd.read_excel(
    excel_file,
    sheet_name="Year 2009-2010"
)

print("2009-2010 loaded")
print("Rows:", len(df_2009))
print("Columns:", len(df_2009.columns))

# ========================================================================
# Original notebook cell 34
# ========================================================================
df_2010 = pd.read_excel(
    excel_file,
    sheet_name="Year 2010-2011"
)

print("2010-2011 loaded")
print("Rows:", len(df_2010))
print("Columns:", len(df_2010.columns))

# ========================================================================
# Original notebook cell 35
# ========================================================================
df = pd.concat(
    [df_2009, df_2010],
    ignore_index=True
)

print("Combined Dataset:", df.shape)
display(df.head())

# ========================================================================
# Original notebook cell 36
# ========================================================================
print("Dataset Information:")
df.info()

print("\nMissing Values:")
print(df.isnull().sum())

print("\nDuplicate Records:")
print(df.duplicated().sum())

print("\nStatistical Summary:")
display(df.describe(include="all"))

# ========================================================================
# Original notebook cell 37
# ========================================================================
# Check missing values
print("Missing Values:")
print(df.isnull().sum())

# Check duplicate records
print("Duplicate Records:", df.duplicated().sum())

# Check negative quantities
print("Negative Quantity:", (df['Quantity'] < 0).sum())

# Check negative prices
print("Negative Price:", (df['Price'] < 0).sum())

# ========================================================================
# Original notebook cell 38
# ========================================================================
# Inspect negative quantity records
print("Negative Quantity Records:")
display(df[df['Quantity'] < 0].head(10))

# Inspect negative price records
print("Negative Price Records:")
display(df[df['Price'] < 0])

# Check missing customer records
print("Missing Customer ID Examples:")
display(df[df['Customer ID'].isnull()].head(10))

# ========================================================================
# Original notebook cell 39
# ========================================================================
# Create a separate working dataset
df_clean = df.copy()

# 1. Remove duplicate records
df_clean = df_clean.drop_duplicates()

# 2. Handle missing descriptions
df_clean['Description'] = df_clean['Description'].fillna('Unknown')

# 3. Separate product returns
returns_df = df_clean[df_clean['Quantity'] < 0].copy()

# 4. Separate bad debt adjustments
adjustments_df = df_clean[
    df_clean['Description'].str.contains(
        'Adjust bad debt', case=False, na=False
    )
].copy()

# 5. Remove non-product bad debt adjustments
df_clean = df_clean[
    ~df_clean['Description'].str.contains(
        'Adjust bad debt', case=False, na=False
    )
].copy()

# 6. Check cleaning results
print("Original Dataset:", df.shape)
print("Cleaned Dataset:", df_clean.shape)
print("Returns Records:", returns_df.shape)
print("Adjustment Records:", adjustments_df.shape)
print("Remaining Duplicates:", df_clean.duplicated().sum())
print("Missing Values:")
print(df_clean.isnull().sum())

# ========================================================================
# Original notebook cell 40
# ========================================================================
# Convert InvoiceDate into datetime
df_clean['InvoiceDate'] = pd.to_datetime(
    df_clean['InvoiceDate'],
    errors='coerce'
)

# Convert Quantity and Price into numeric
df_clean['Quantity'] = pd.to_numeric(
    df_clean['Quantity'], errors='coerce'
)

df_clean['Price'] = pd.to_numeric(
    df_clean['Price'], errors='coerce'
)

# Calculate Revenue
df_clean['Revenue'] = (
    df_clean['Quantity'] * df_clean['Price']
)

# Extract date components
df_clean['Year'] = df_clean['InvoiceDate'].dt.year
df_clean['Month'] = df_clean['InvoiceDate'].dt.month
df_clean['Month_Name'] = df_clean['InvoiceDate'].dt.month_name()

# Display results
display(df_clean.head())

print("Total Revenue:", df_clean['Revenue'].sum())
print("Date Range:")
print(df_clean['InvoiceDate'].min())
print(df_clean['InvoiceDate'].max())

# ========================================================================
# Original notebook cell 41
# ========================================================================
# Final dataset verification

print("Final Dataset Shape:", df_clean.shape)

print("\nMissing Values:")
print(df_clean.isnull().sum())

print("\nDuplicate Records:")
print(df_clean.duplicated().sum())

print("\nNegative Prices:")
print((df_clean['Price'] < 0).sum())

print("\nNegative Quantities:")
print((df_clean['Quantity'] < 0).sum())

print("\nRevenue Summary:")
print(df_clean['Revenue'].describe())

# ========================================================================
# Original notebook cell 42
# ========================================================================
# Export cleaned dataset

df_clean.to_csv(
    "Final_Cleaned_Retail_Dataset.csv",
    index=False
)

df_clean.to_excel(
    "Final_Cleaned_Retail_Dataset.xlsx",
    index=False
)

print("Both files exported successfully!")
