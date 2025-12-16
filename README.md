# User Behavior & Conversion Analysis

## 📌 Overview
This project analyzes user behavior, engagement patterns, and upgrade conversions for an AI content generation web application.  
Using three core datasets—

- `users_v2.csv`
- `events_v2.csv`
- `payments_v2.csv`

—we build funnels, retention curves, segmentation insights, and conversion signals to understand how users activate, return, and convert into paid subscribers.

All analysis is performed using **Python (Pandas)** and supported by **SQL queries** that reflect equivalent analytical logic.

---

## 📁 Project Structure

user-behavior-analysis/
│
├── data/
│ ├── users_v2.csv
│ ├── events_v2.csv
│ ├── payments_v2.csv
│
├── notebooks/
│ ├── analysis.ipynb
│
├── sql/
│ ├── funnel.sql
│ ├── segmentation.sql
│ ├── retention.sql
│ ├── conversion_signals.sql
│
├── report/
│ ├── final_report.md
│
└── README.md


---

## 🛠️ Tools & Technologies

### **Languages**

- Python (Pandas, NumPy, Matplotlib)
- SQL (PostgreSQL syntax)

### **Tools**

- Jupyter Notebook
- VS Code (with Python + Jupyter extensions)

---

## ▶️ How to Run the Project

### 1. Install Dependencies

1. pip install jupyterlab pandas numpy matplotlib seaborn

2. Launch Jupyter Notebook
jupyter lab

3. Open and Run

Open:

notebooks/analysis.ipynb


Run all cells to generate:

Funnel metrics

Conversion rates

Weekly retention

Upgrade timing

Segmentation insights

Conversion signals

SQL files inside /sql/ folder contain equivalent analytical queries for reproducibility.