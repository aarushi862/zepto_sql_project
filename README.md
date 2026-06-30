# zepto_sql_project
Zepto E-commerce SQL Data Analyst Portfolio Project  A complete, real-world data analyst portfolio project based on an e-commerce inventory dataset from Zepto — one of India's fastest-growing quick-commerce startups. This project simulates a real analyst workflow: from raw data import and cleaning to business-focused SQL analysis.
# Zepto E-commerce SQL Data Analyst Portfolio Project

A complete, real-world data analyst portfolio project based on an e-commerce inventory dataset from **Zepto** — one of India's fastest-growing quick-commerce startups. This project simulates a real analyst workflow: from raw data import and cleaning to business-focused SQL analysis.

This project is great for:

- 📊 Data Analyst aspirants building a portfolio project for interviews and LinkedIn
- 📚 Anyone learning SQL hands-on
- 💼 Interview prep for retail, e-commerce, or product analytics roles

---

## 📌 Project Overview

The goal is to simulate how data analysts in e-commerce/retail use SQL to:

- ✅ Set up a real-world, messy e-commerce inventory database
- ✅ Perform Exploratory Data Analysis (EDA) on categories, availability, and pricing
- ✅ Clean the data — handle nulls, remove invalid rows, fix encoding issues
- ✅ Write business-driven SQL queries around pricing, inventory, stock, and revenue

---

## 📁 Dataset Overview

Each row represents a unique SKU (Stock Keeping Unit). Duplicate product names exist because the same product can appear multiple times with different package sizes, weights, discounts, or categories — exactly like real catalog data.

| Column | Description |
|---|---|
| `sku_id` | Unique identifier for each product entry (Primary Key) |
| `name` | Product name as shown on the app |
| `category` | Product category (Fruits, Snacks, Beverages, etc.) |
| `mrp` | Maximum Retail Price (₹) |
| `discountPercent` | Discount applied on MRP |
| `discountedSellingPrice` | Final price after discount (₹) |
| `availableQuantity` | Units available in inventory |
| `weightInGms` | Product weight in grams |
| `outOfStock` | Boolean flag for stock availability |
| `quantity` | Units per package |

---

## 🔧 Project Workflow

### 1. Table Creation

```sql
CREATE TABLE zepto (
  sku_id SERIAL PRIMARY KEY,
  category VARCHAR(120),
  name VARCHAR(150) NOT NULL,
  mrp NUMERIC(8,2),
  discountPercent NUMERIC(5,2),
  availableQuantity INTEGER,
  discountedSellingPrice NUMERIC(8,2),
  weightInGms INTEGER,
  outOfStock BOOLEAN,
  quantity INTEGER
);
```

### 2. Data Import

Loaded the CSV using pgAdmin's import feature / `\copy` command:

```sql
\copy zepto(category, name, mrp, discountPercent, availableQuantity,
            discountedSellingPrice, weightInGms, outOfStock, quantity)
FROM 'data/zepto_v2.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',', QUOTE '"', ENCODING 'UTF8');
```

**Issue faced:** Ran into a `invalid byte sequence for encoding "UTF8"` error during import. The root cause was a non-UTF-8 character (a Windows-style curly apostrophe, byte `0x92`) inside a product name in the CSV — a leftover from how the file had originally been saved/exported.

**Fix:** Opened the CSV in a text editor, located the offending character, and re-saved the file explicitly with **UTF-8 encoding**. Also made sure the column order/delimiter in the `\copy` command matched the actual CSV structure before re-running the import.

**Bonus fix:** Since multiple import attempts had advanced the `sku_id` sequence, the IDs weren't starting from 1 after a successful import. Resolved with:

```sql
TRUNCATE TABLE zepto RESTART IDENTITY;
```

This clears the table and resets the auto-increment sequence back to 1 before re-importing.

### 3. 🔍 Data Exploration

- Counted total records in the dataset
- Viewed a sample of the data to understand structure
- Checked for null values across all columns
- Identified distinct product categories
- Compared in-stock vs out-of-stock product counts
- Detected products appearing multiple times as different SKUs

### 4. 🧹 Data Cleaning

- Removed rows where MRP or discounted selling price was zero
- Converted `mrp` and `discountedSellingPrice` from paise to rupees

### 5. 📊 Business Insights

- Found the top 10 best-value products by discount percentage
- Identified high-MRP products currently out of stock
- Estimated potential revenue per product category
- Filtered expensive products (MRP > ₹500) with minimal discount
- Ranked the top 5 categories with the highest average discounts
- Calculated price-per-gram to find value-for-money products
- Grouped products into Low / Medium / Bulk weight categories
- Measured total inventory weight per category

---

## 🛠️ How to Use This Project

```bash
git clone <your-repo-url>
cd zepto-sql-data-analysis-project
```

1. Open the SQL file — it contains table creation, data exploration, cleaning, and business analysis queries.
2. Load the dataset into pgAdmin or any PostgreSQL client.
3. Create a database and run the SQL file.
4. Import the dataset (ensure it's saved as UTF-8 if you hit encoding errors).

---

## 📜 License

MIT — feel free to fork, star, and use in your portfolio.

---

## 👨‍💻 About

A hands-on SQL portfolio project built around a real-world quick-commerce inventory dataset, covering everything from raw data import troubleshooting to business-focused analysis.
