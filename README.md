# 🛡️ CyberSentinel – India Cyber Fraud Intelligence & Awareness System

Analyze Cyber Fraud. Detect Unusual Patterns. Promote a Safer India.

CyberSentinel is a data analytics and visualization project analyzing cybercrime and financial fraud patterns across India. Built using SQL, Python, and Power BI, the project processes structured fraud records, flags unusual state-level spikes through anomaly detection, and presents actionable insights alongside cyber safety guidance.

---

## 📌 Project Scope

The analysis answers five core questions around cyber fraud in India:
* How Much? — Total reported cases, financial amounts, complaints on hold, and lien amounts.
* What? — Breakdown across cybercrime categories and sub-categories.
* Where? — State and Union Territory (UT) distribution of fraud cases and financial impact.
* How? — Year-over-year trends (2021–2025) and statistical anomalies requiring closer review.
* How to Stay Safe? — Practical prevention steps and official reporting channels.

---

## 📊 Dashboard Pages

### 1. India Cyber Fraud Overview
Executive summary of reported cyber fraud cases, total financial loss, complaints put on hold, lien amounts, state-wise comparison, and a Jan–Jun 2026 snapshot.

![India Cyber Fraud Overview](dashboard/India%20Cyber%20Fraud%20Overview.png)

### 2. Fraud Distribution
Geographical and category-level breakdown highlighting top affected States/UTs, financial fraud distribution, and crime category comparisons.

![Fraud Distribution](dashboard/Fraud%20Distribution.png)

### 3. Trend & Anomaly Insights
Multi-year trend tracking (2021–2025), year-over-year growth, category shifts, and flagged state-level anomalies.
> Note: Anomaly flags highlight statistical deviations for further investigation and do not confirm fraudulent activity on their own.

![Trend & Anomaly Insights](dashboard/Trend%20&%20Anomaly%20Insights.png)

### 4. Cyber Safety Hub
Awareness guide covering common fraud types, red flags, UPI/banking precautions, account security, and official helpline details (1930 & [cybercrime.gov.in](https://cybercrime.gov.in)).

![Cyber Safety Hub](dashboard/Cyber%20Safety%20Hub.png)

---

## 🗂️ Datasets & Repository Structure

| Folder / File | Description |
| :--- | :--- |
| `data/financial_fraud_2023.csv` | 2023 state/UT-wise reported cases, financial amounts (₹ Lakh), hold complaints, and lien amounts (₹ Lakh) |
| `data/Cyber_Fraud_MHA PROJECT.csv` / `.xlsx` | Annual cybercrime records (2021–2025) by category & sub-category, Jan–Jun 2026 snapshot, and safety tips |
| `data/cyber_fraud_anomaly_results_2023.csv` | Output dataset containing anomaly detection flags from Python analysis |
| `sql/Cyber database.sql` | MySQL database schema and analytical queries for aggregations and state/category comparisons |
| `notebooks/cyber_fraud_analysis.ipynb` | Python (Pandas, Scikit-learn) data cleaning, exploratory analysis, and anomaly detection |
| `dashboard/CyberSentinel dashboard.pbix` | Interactive 4-page Power BI report built with Power Query and DAX measures |

---

## 📈 Key Metrics & Safety Takeaways

* Financial Fraud (2023): State/UT reported cases, reported amounts (₹ Lakh), complaints on hold, and lien amounts (₹ Lakh).
* Multi-Year Trends (2021–2025): Category and sub-category cybercrime shifts and YoY growth.
* 2026 Snapshot (Jan–Jun): Total complaints reported and amount saved (₹ Crore).
* Anomaly Flags: Unusual state-level spikes highlighted for further investigation.
* Cyber Safety: Never share OTP, UPI PIN, or CVV; report fraud immediately on **1930** or [cybercrime.gov.in](https://cybercrime.gov.in).

---

## ⚙️ Workflow

1. Data Cleaning & Structuring: Standardized government cybercrime and financial fraud records using Excel and Python (Pandas).
2. SQL Storage & Querying: Loaded tables into MySQL (`Cyber database.sql`) to run state-wise aggregations, hold percentages, and multi-year comparisons.
3. Anomaly Detection: Applied Scikit-learn anomaly detection in `cyber_fraud_analysis.ipynb` to flag unusual state-level fraud spikes.
4. Visualization & Reporting: Modeled data in Power Query and built a 4-page interactive dashboard in Power BI using DAX KPIs.

---

## 🛠️ Tech Stack

* Languages & Libraries: Python (Pandas, Scikit-learn), SQL
* Database: MySQL
* BI & Data Prep: Power BI, DAX, Power Query, Microsoft Excel
* Environment: Jupyter Notebook, VS Code

---

## 👩‍💻 Author

**Mansi Kose**  
MCA Graduate | Aspiring Data Analyst | Power BI Developer  
Skills: Python • Pandas • SQL • MySQL • Power BI • DAX • Data Analytics
