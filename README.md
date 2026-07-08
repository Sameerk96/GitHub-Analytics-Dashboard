# 📊 GitHub Analytics Dashboard

A complete end-to-end **Data Analytics Project** that collects GitHub repository data using the GitHub REST API, performs ETL and data transformation, stores the data in SQL Server using a Star Schema, and visualizes key insights through an interactive Power BI dashboard.

---

# 🚀 Project Overview

This project demonstrates a complete Business Intelligence workflow from **data extraction** to **interactive visualization**.

The dashboard helps analyze repository popularity, programming language trends, repository ownership, repository growth, and developer engagement using real GitHub repository data.

---

# 🎯 Project Objectives

- Collect real-world GitHub repository data using the GitHub REST API.
- Perform ETL (Extract, Transform & Load) using Python and Pandas.
- Clean and preprocess the dataset.
- Design a SQL Server Star Schema.
- Build an interactive Power BI Dashboard.
- Generate business insights from repository data.

---

# 🛠️ Tech Stack

### Programming
- Python
- SQL

### Libraries
- Pandas
- Requests
- SQLAlchemy
- python-dotenv

### Database
- Microsoft SQL Server

### BI Tool
- Microsoft Power BI

### Other Tools
- VS Code
- Git
- GitHub

---

# 📂 Project Workflow

```
GitHub REST API
        │
        ▼
Python Data Scraper
        │
        ▼
Raw Dataset (CSV)
        │
        ▼
ETL & Data Cleaning
        │
        ▼
SQL Server (Star Schema)
        │
        ▼
Power BI Dashboard
```

---

# 🗄️ Database Schema

The project follows a **Star Schema** to improve analytical performance.

### Fact Table
- FactGitHubMetrics

### Dimension Tables
- DimRepository
- DimOwner
- DimDate

---

# 📈 Dashboard Pages

## 🏠 Executive Overview

- Executive KPIs
- Top Programming Languages
- Repository Growth Trend
- Top Repositories
- Owner Distribution

---

## 📦 Repository Analytics

- Repository Details
- Top Starred Repositories
- License Distribution
- Repository Performance

---

## 👤 Owner Analysis

- Top Repository Owners
- Repository Count by Owner
- Owner Type Distribution
- Average Stars by Owner Type

---

## 💻 Programming Language Analysis

- Top Languages by Stars
- Language Popularity
- Average Forks by Language
- Language Comparison

---

## 📈 Trends & Insights

- Repository Creation Trend
- Repository Engagement Analysis
- Top Watched Repositories
- Executive Insights

---

# 🔍 Key Insights

- ⭐ Python repositories received the highest total stars.
- 📈 Repository creation increased significantly over recent years.
- 👤 Organizations own most of the popular repositories.
- 👀 Highly starred repositories generally attract more watchers and forks.
- 📦 MIT License is the most commonly used license.

---

# ✨ Dashboard Features

- Interactive Slicers
- Cross Filtering
- Navigation Buttons
- Multi-page Dashboard
- Responsive Layout
- Dark Theme UI
- Executive KPI Cards
- Interactive Drill-down Analysis

---

# 📷 Dashboard Preview

## 🏠 Executive Overview

![Home Dashboard](Dashboard%20Screenshots/Home%20Page.png)

---

## 📦 Repository Analytics

![Repository Dashboard](Dashboard%20Screenshots/Repository.png)

---

## 👤 Owner Analysis

![Owner Dashboard](Dashboard%20Screenshots/Owner%20Analysis.png)

---

## 💻 Programming Language Analysis

![Language Dashboard](Dashboard%20Screenshots/Language%20Analysis.png)

---

## 📈 Trends & Insights

![Trends Dashboard](Dashboard%20Screenshots/Trends%20%26%20Insight.png)

---

# 💼 Skills Demonstrated

- REST API Integration
- Data Collection
- ETL Pipeline
- Data Cleaning
- SQL Server
- Star Schema Design
- Data Modeling
- Power BI
- DAX
- Dashboard Design
- Business Intelligence

