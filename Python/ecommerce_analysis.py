import pandas as pd
import numpy as np
import matplotlib.pyplot as plt

print("E-COMMERCE ANALYTICS PROJECT")
print("----------------------------")

data = pd.read_csv(r"C:\Users\ELCOT\Desktop\Ecommerce_Analytics\Dataset\Online_Retail.csv")

print("\nFirst 5 Rows:")
print(data.head())

print("\nDataset Information:")
print(data.info())

print("\nTotal Records:", len(data))

print("\nMissing Values:")
print(data.isnull().sum())

# Data Cleaning

clean_data = data.copy()

clean_data["Description"] = clean_data["Description"].fillna("Unknown")

print("\nAfter Data Cleaning:")
print(clean_data.isnull().sum())

# Check Duplicate Records

print("\nDuplicate Records:")
print(clean_data.duplicated().sum())

# Remove Duplicate Records

clean_data = clean_data.drop_duplicates()

print("\nAfter Removing Duplicates:")
print("Total Records:", len(clean_data))
print("Remaining Duplicates:", clean_data.duplicated().sum())

clean_data.to_csv("Cleaned_Online_Retail.csv", index=False)

print("\nCleaned dataset saved successfully!")

# Exploratory Data Analysis

total_revenue = clean_data["Revenue"].sum()

print("\n--- EDA RESULTS ---")
print("Total Revenue:", round(total_revenue, 2))

total_orders = clean_data["InvoiceNo"].nunique()

print("Total Orders:", total_orders)

total_quantity = clean_data["Quantity"].sum()

print("Total Quantity Sold:", total_quantity)

total_customers = clean_data["CustomerID"].nunique()

print("Unique Customers:", total_customers)

top_customers = clean_data.groupby("CustomerID")["Revenue"].sum().sort_values(ascending=False).head(10)

print("\nTop 10 Customers by Revenue:")
print(top_customers)

top_products = clean_data.groupby("Description")["Revenue"].sum().sort_values(ascending=False).head(10)

print("\nTop 10 Products by Revenue:")
print(top_products)

top_countries = clean_data.groupby("Country")["Revenue"].sum().sort_values(ascending=False).head(10)

print("\nTop 10 Countries by Revenue:")
print(top_countries)

clean_data["InvoiceDate"] = pd.to_datetime(clean_data["InvoiceDate"])

monthly_revenue = clean_data.groupby(
    clean_data["InvoiceDate"].dt.to_period("M")
)["Revenue"].sum()

print("\nMonthly Revenue:")
print(monthly_revenue)

plt.figure(figsize=(12, 6))

monthly_revenue.plot(kind="line", marker="o")

plt.title("Monthly Revenue Trend")
plt.xlabel("Month")
plt.ylabel("Revenue")
plt.xticks(rotation=45)
plt.grid(True)

plt.tight_layout()
plt.savefig("Monthly_Revenue_Trend.png", format="png")
plt.show()

# Top 10 Products Chart

plt.figure(figsize=(12, 7))

top_products.sort_values().plot(kind="barh")

plt.title("Top 10 Products by Revenue")
plt.xlabel("Revenue")
plt.ylabel("Product Name")

plt.tight_layout()
plt.savefig("Top_10_Products.png")
plt.show()

# Top 10 Countries Chart

plt.figure(figsize=(12, 7))

top_countries.sort_values().plot(kind="barh")

plt.title("Top 10 Countries by Revenue")
plt.xlabel("Revenue")
plt.ylabel("Country")

plt.tight_layout()
plt.savefig("Top_10_Countries.png", format="png")
plt.show()

# Top 10 Customers Chart

plt.figure(figsize=(12, 7))

top_customers.sort_values().plot(kind="barh")

plt.title("Top 10 Customers by Revenue")
plt.xlabel("Revenue")
plt.ylabel("Customer ID")

plt.tight_layout()
plt.savefig("Top_10_Customers.png", format="png")
plt.show()

# Average Order Value

average_order_value = clean_data["Revenue"].sum() / clean_data["InvoiceNo"].nunique()

print("\nAverage Order Value:", round(average_order_value, 2))

# Cancellation Analysis

cancelled_orders = clean_data[
    clean_data["InvoiceNo"].str.startswith("C", na=False)
]

cancellation_rate = (
    len(cancelled_orders) / len(clean_data)
) * 100

print("\nCancelled Transactions:", len(cancelled_orders))
print("Cancellation Rate:", round(cancellation_rate, 2), "%")

# Final EDA Summary

print("\n========== E-COMMERCE ANALYSIS SUMMARY ==========")

print("Total Revenue:", round(clean_data["Revenue"].sum(), 2))
print("Total Orders:", clean_data["InvoiceNo"].nunique())
print("Total Quantity:", clean_data["Quantity"].sum())
print("Unique Customers:", clean_data["CustomerID"].nunique())
print("Average Order Value:", round(average_order_value, 2))
print("Cancelled Transactions:", len(cancelled_orders))
print("Cancellation Rate:", round(cancellation_rate, 2), "%")

# E-Commerce Analytics Dashboard

fig, axes = plt.subplots(2, 2, figsize=(16, 10))

monthly_revenue.plot(ax=axes[0, 0], marker="o")
axes[0, 0].set_title("Monthly Revenue Trend")
axes[0, 0].tick_params(axis="x", rotation=45)

top_products.sort_values().plot(kind="barh", ax=axes[0, 1])
axes[0, 1].set_title("Top 10 Products")

top_countries.sort_values().plot(kind="barh", ax=axes[1, 0])
axes[1, 0].set_title("Top 10 Countries")

top_customers.sort_values().plot(kind="barh", ax=axes[1, 1])
axes[1, 1].set_title("Top 10 Customers")

fig.suptitle("E-COMMERCE ANALYTICS DASHBOARD", fontsize=18)

plt.tight_layout()
plt.savefig("Ecommerce_Analytics_Dashboard.png", dpi=300)
plt.show()