import pandas as pd
import numpy as np

# Load Dataset

df = pd.read_csv('data/amazon.csv')

# 2) Dataset Inspection
# Display first 5 rows

print("\n=========== First 5 Rows ==========\n")
print(df.head().to_string(index=False,max_colwidth=25))

# Dataset Shape

print("\n=========== Dataset Shape ==========")
print("Total Rows: ", df.shape[0])
print("Total Columns: ", df.shape[1])

# All Column names

print("\n=========== Column Names ==========")
for col in df.columns:
    print(col)
# (or) print(df.columns)

# 3) Data Quality Check

print("\n=========== Data Types ==========")
print(df.dtypes.to_string())

# Missing Values

print("\n=========== Missing Values ==========")
print(df.isnull().sum().to_string())

# Duplicate Rows

print("\n=========== Duplicate Rows ==========")
print(df.duplicated().sum())

# Duplicate Products

print("\n=========== Duplicate Product IDs ==========")
print(df["product_id"].duplicated().sum())

# 4) Handle Missing Values and Duplicates
# Remove missing rating_count rows

df = df.dropna(subset=['rating_count'])
print("After removing missing values:",df.shape)

# Remove duplicate product_ids

df = df.drop_duplicates(subset=['product_id'], keep='first')
print("After removing duplicates:",df.shape)

# Check duplicates again

print("Duplicate Product IDs:",df["product_id"].duplicated().sum())

# 5) Price and Discount Cleaning
# Remove rupee Symbol and commas

df["actual_price"] = (df["actual_price"].str.replace("₹","",regex=False).str.replace(",","",regex=False).astype(float))

df["discounted_price"] = (df["discounted_price"].str.replace("₹","",regex=False).str.replace(",","",regex=False).astype(float))

# Remove percentage symbol

df["discount_percentage"] = (df["discount_percentage"].str.replace("%","",regex=False).astype(float))

# Verify Cleaned columns

print("\nPrice and Discount Cleaning")

print(df[[
    "actual_price",
    "discounted_price",
    "discount_percentage"]].head().to_string(index=False))

print("\nCleaned Data Types")
print(df[[
    "actual_price",
    "discounted_price",
    "discount_percentage"]].dtypes)


# RATING CLEANING

# Convert rating into numeric format
df["rating"] = pd.to_numeric(
    df["rating"],
    errors="coerce"
)

# Check invalid ratings
print("\nInvalid Ratings:")
print(df["rating"].isnull().sum())

# Remove invalid ratings
df = df.dropna(subset=["rating"])

# Clean rating_count
df["rating_count"] = (
    df["rating_count"]
    .astype(str)
    .str.replace(",", "", regex=False)
)

df["rating_count"] = pd.to_numeric(
    df["rating_count"],
    errors="coerce"
)

# Remove missing rating_count
df = df.dropna(subset=["rating_count"])

# Final verification
print("\nRATING CLEANING RESULTS")
print(df[["rating", "rating_count"]].head())

print("\nDATA TYPES")
print(df[["rating", "rating_count"]].dtypes)

print("\nFINAL SHAPE")
print(df.shape)

# CATEGORY SPLITTING

df["main_category"] = (
    df["category"].str.split("|").str[0]
)

df["sub_category"] = (
    df["category"].str.split("|").str[1]
)

# Display category results
print("\nCATEGORY SPLITTING RESULTS")

print(df[[
    "category",
    "main_category",
    "sub_category"
]].head(10).to_string(index=False))

# Check unique main categories
print("\nUNIQUE MAIN CATEGORIES")

print(df["main_category"].nunique())
print(df["main_category"].unique())

# DISCOUNT AMOUNT

df["discount_amount"] = (
    df["actual_price"] - df["discounted_price"]
)

# DISCOUNT BAND

df["discount_band"] = pd.cut(
    df["discount_percentage"],
    bins=[-1, 20, 40, 60, 80, 100],
    labels=["0-20%", "20-40%", "40-60%", "60-80%", "80%+"]
)

# PRICE BAND

df["price_band"] = pd.cut(
    df["actual_price"],
    bins=[0, 500, 2000, 10000, float("inf")],
    labels=[
        "Under 500",
        "500-2000",
        "2000-10000",
        "10000+"
    ]
)

# DISPLAY RESULTS

print("\nNEW BUSINESS COLUMNS")

print(df[[
    "actual_price",
    "discounted_price",
    "discount_percentage",
    "discount_amount",
    "discount_band",
    "price_band"
]].head(10).to_string(index=False))

# CATEGORY-WISE DISCOUNT ANALYSIS

category_analysis = df.groupby(
    "main_category",
    observed=True
).agg(
    product_count=("product_id", "count"),
    median_discount=("discount_percentage", "median"),
    median_demand=("rating_count", "median"),
    average_rating=("rating", "mean")
).reset_index()

# Sort by median discount
category_analysis = category_analysis.sort_values(
    by="median_discount",
    ascending=False
)

print("\nCATEGORY-WISE DISCOUNT ANALYSIS")

print(category_analysis.to_string(index=False))


import matplotlib.pyplot as plt
import os

# Create charts folder
os.makedirs("charts", exist_ok=True)

# Prepare chart data
chart_data = category_analysis.sort_values(
    by="median_discount",
    ascending=True
)

# Create chart
fig, ax = plt.subplots(figsize=(12, 7))

ax.barh(
    chart_data["main_category"].astype(str),
    chart_data["median_discount"]
)

ax.set_title("Category-wise Median Discount Analysis")
ax.set_xlabel("Median Discount (%)")
ax.set_ylabel("Product Category")
ax.bar_label(ax.containers[0],fmt="%.1f%%",padding=3)

plt.tight_layout()

# Save chart
fig.savefig(
    os.path.abspath("charts/category_discount_analysis.png"),
    dpi=300
)

plt.show()
plt.close(fig)

print("Chart saved successfully!")

# DISCOUNT VS DEMAND ANALYSIS

demand_analysis = df.groupby(
    "discount_band",
    observed=False
).agg(
    product_count=("product_id", "count"),
    median_demand=("rating_count", "median")
).reset_index()

print("\nDISCOUNT VS DEMAND ANALYSIS")

print(demand_analysis.to_string(index=False))

# DISCOUNT VS DEMAND LINE CHART

import matplotlib.pyplot as plt
import os

os.makedirs("charts", exist_ok=True)

plt.figure(figsize=(10, 6))

plt.plot(
    demand_analysis["discount_band"].astype(str),
    demand_analysis["median_demand"],
    marker="o",
    linewidth=2
)

plt.title(
    "Discount vs Customer Demand Analysis",
    fontsize=15,
    fontweight="bold"
)

plt.xlabel("Discount Band")
plt.ylabel("Median Rating Count")

plt.grid(axis="y", linestyle="--", alpha=0.5)

plt.tight_layout()

plt.savefig(
    "charts/discount_vs_demand.png",
    dpi=300
)

plt.show()

# DISCOUNT VS QUALITY ANALYSIS

quality_analysis = df.groupby("discount_band").agg(
    average_rating=("rating", "mean")
).reindex([
    "0-20%", "20-40%", "40-60%", "60-80%", "80%+"
])

print("\nDISCOUNT VS QUALITY ANALYSIS")
print(quality_analysis)

# Correlation
correlation = df["discount_percentage"].corr(df["rating"])

print("\nDiscount and Rating Correlation:")
print(round(correlation, 3))

# Chart
plt.figure(figsize=(10, 6))

plt.plot(
    quality_analysis.index,
    quality_analysis["average_rating"],
    marker="o",
    linewidth=2
)

plt.title("Discount vs Customer Rating Analysis")
plt.xlabel("Discount Band")
plt.ylabel("Average Rating")
plt.grid(True, alpha=0.3)

plt.savefig(
    "charts/discount_vs_quality.png",
    dpi=300,
    bbox_inches="tight"
)

plt.show()

# Correlation Analysis

correlation = df["discount_percentage"].corr(df["rating"])
print("\nDiscount VS Rating Correlation:")
print(round(correlation, 3))

# Over-Discounted Products

category_median = df.groupby("main_category")["rating_count"].transform("median")

over_discounted = df[
    (df["discount_percentage"] > 60) &
    (df["rating_count"] < category_median) &
    (df["rating"] < 4.0)
]

print("\nOVER-DISCOUNTED PRODUCTS")
print(over_discounted[[
    "product_name",
    "main_category",
    "discount_percentage",
    "rating",
    "rating_count"
]].to_string(index=False))

print("\nTotal Over-Discounted Products:", len(over_discounted))

# Save Cleaned Dataset

import os
os.makedirs("charts", exist_ok=True)

df.to_csv("outputs/amazon_cleaned.csv",index=False)
print("Cleaned dataset exported successfully!")












