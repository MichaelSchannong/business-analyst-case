# Business Analyst Case
****

## 📌 Overview
This project is a Business Analyst case focusing on the analysis of Danish e‑commerce sales data.  
The objective is to extract business insights from transactional data stored in a MySQL database and translate them into clear, actionable metrics for decision‑making.

The analysis is conducted using Python and Jupyter Notebooks, with a strong emphasis on:
- Data extraction via SQL
- Business‑relevant KPIs
- Clear analytical structure
- Reproducibility and professional project setup

---

## 🎯 Business Objectives
The primary goals of this case are to:

- Understand overall sales performance
- Identify revenue and order trends
- Analyze customer behavior
- Support business decisions with data‑driven insights

Typical business questions addressed:
- How is revenue developing over time?
- What is the average order value (AOV)?
- How many customers are repeat buyers?
- Which periods or segments drive the most value?

---

## 🧱 Project Structure

Business Analyst Case/
├── src/                # Python source code (database connection, helpers)
│   ├── init.py
│   └── db.py
├── notebooks/          # Jupyter notebooks for analysis
│   └── analysis.ipynb
├── sql/                # SQL queries and schema definitions
├── data/               # Optional local datasets (not committed)
├── venv/               # Python virtual environment (gitignored)
├── .env                # Environment variables (gitignored)
├── .gitignore
├── README.md

## 🛠️ Tech Stack
- **Python 3**
- **MySQL** (remote database)
- **Jupyter Notebook**
- **pandas**
- **mysql‑connector‑python**
- **python‑dotenv**
- **Git & GitHub**
- **VS Code**

---

## 🔐 Configuration
Database credentials are managed securely using environment variables.

Create a `.env` file in the project root:

```env
DB_HOST=your_mysql_host
DB_PORT=3306
DB_USER=your_user
DB_PASSWORD=your_password
DB_NAME=your_database
```
<<<<<<< HEAD

=======
>>>>>>> e45155eaa00ce2cb74cff3344d85af74d79e547c

## Database Connection 
The MySQL connection logic is implemented in:
``` src/db.py ```
This separation ensures:

Clean notebook code
Reusable backend logic
Secure credential handling

 
## Analysis Approach

Connect to the MySQL database
Extract relevant tables using SQL
Load data into pandas DataFrames
Perform exploratory data analysis (EDA)
Calculate key business KPIs
Present insights clearly in Jupyter Notebook


## Key Metrics (Examples)

Total Revenue
Number of Orders
Average Order Value (AOV)
Unique Customers
Repeat Customer Rate
Revenue over Time

## Deliverables

Clean, reproducible Jupyter Notebook
Clear KPI calculations
Business‑focused insights
Professional GitHub repository structure

## 🚀 How to Run the Project
Activate virtual environment
``` venv\Scripts\Activate ```

# Install dependencies
``` pip install -r requirements.txt ```

# Start Jupyter Notebook
jupyter notebook

Open notebooks/analysis.ipynb to view the analysis.

## 👤 Author
Michael Schannong
Business Analyst Case Project
