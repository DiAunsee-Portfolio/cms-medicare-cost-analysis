# CMS Medicare Inpatient Cost & Reimbursement Analysis (2011 vs. 2015)

## 📊 Project Overview
An end-to-end exploratory data analysis (EDA) of U.S. hospital inpatient charges and Medicare reimbursements using **Google BigQuery SQL** and **Google Data Studio**. This project examines over **14.4 million inpatient discharges** across all 50 U.S. states to uncover billing variances, high-cost diagnosis groups, and reimbursement gaps.

🔗 **[View Interactive Data Studio Dashboard](https://datastudio.google.com/reporting/46f35cfe-87dd-4d22-b7b7-16aee8287e5a)** 

<img width="1207" height="819" alt="image" src="https://github.com/user-attachments/assets/9d338dc7-a193-4d26-beb5-3b53e0ed9412" />


---

## 🎯 Business Questions
1. **Reimbursement Gap:** Which inpatient diagnosis groups (DRGs) exhibit the widest gap between hospital covered charges and actual Medicare payments?
2. **Geographic Variance:** How do average hospital charges and Medicare reimbursement rates compare across U.S. states?
3. **Multi-Year Trends:** How did inpatient discharge volumes and charges shift between 2011 and 2015?

---

## 🛠️ Tools & SQL Techniques Used
* **Google BigQuery (SQL):** Multi-table `UNION ALL`, Common Table Expressions (`WITH`), Window Functions (`RANK() OVER`), `SAFE_DIVIDE`, string parsing (`SPLIT`), and `HAVING` aggregations.
* **Google Data Studio:** Interactive executive dashboard with dynamic year/state filters, KPI scorecards, U.S. state geo-mapping, and top-10 ranking bar charts.

---

## 💡 Key Findings & Recommendations
* **Significant Billing-to-Reimbursement Gap:** Across the dataset, average hospital charges reached **$59,656.71** while average Medicare payments were **$13,902.79** (~23.3% direct Medicare reimbursement rate).
* **High-Cost Outliers:** Complex transplant and critical care procedures (such as Heart Transplants, Extensive Burns, and Lung Transplants) drive the largest unreimbursed dollar gaps, averaging over **$400K–$600K+** in billed differences.
* **Regional Disparities:** Hospital charges vary dramatically by state, with coastal and high-cost-of-living states (such as California, New Jersey, and Nevada) averaging significantly higher billed charges than Midwest and Southern states.
* **Actionable Recommendation:** Hospital revenue cycle teams should benchmark high-variance DRGs against state averages and audit charge-master pricing transparency for complex surgical admissions.
