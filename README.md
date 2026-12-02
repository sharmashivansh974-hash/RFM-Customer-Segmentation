# RFM-Customer-Segmentation
Customer segmentation using RFM analysis with Python, SQL and Power BI.
# RFM Customer Segmentation Analysis

A data analytics project focused on customer segmentation using **Recency, Frequency, and Monetary (RFM) Analysis** to identify valuable customers, understand purchasing behaviour, and support data-driven marketing decisions.

## Project Overview

Customer segmentation helps businesses understand their customers based on purchasing behaviour.

In this project, RFM Analysis is used to divide customers into meaningful segments based on:

- **Recency (R):** How recently a customer made a purchase.
- **Frequency (F):** How frequently a customer makes purchases.
- **Monetary (M):** How much a customer spends.

The analysis uses Python for data cleaning and analysis, SQL for querying and extracting insights, and Power BI for interactive dashboard development.

## Business Objectives

- Identify high-value and loyal customers.
- Understand customer purchasing behaviour.
- Identify customers who may be at risk of becoming inactive.
- Analyse customer contribution to overall revenue.
- Support targeted marketing and customer retention strategies.
- Convert raw transactional data into actionable business insights.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning, preprocessing and analysis |
| Jupyter Notebook | Exploratory data analysis and RFM calculations |
| Pandas & NumPy | Data manipulation |
| Matplotlib & Seaborn | Data visualization |
| SQL | Data querying and business analysis |
| Power BI | Interactive dashboard and reporting |
| Microsoft Excel | Data inspection and preparation |
| GitHub | Project documentation and version control |

## Project Workflow

1. **Data Understanding:** Explored the transactional dataset and examined its structure.
2. **Data Cleaning:** Handled duplicate records, missing values, returns and invalid transactions.
3. **Exploratory Data Analysis:** Analysed customer purchasing patterns and transaction behaviour.
4. **RFM Analysis:** Calculated Recency, Frequency and Monetary metrics for customers.
5. **Customer Segmentation:** Grouped customers into meaningful segments.
6. **SQL Analysis:** Used SQL queries to explore customer and segment-level performance.
7. **Power BI Dashboard:** Developed an interactive dashboard to present key findings.
8. **Business Insights:** Identified opportunities for customer retention and revenue improvement.

## Customer Segments

The project identifies the following customer segments:

| Customer Segment | Business Interpretation |
|---|---|
| Champions | Most valuable and highly engaged customers |
| Loyal Customers | Customers who purchase regularly |
| Potential Loyalists | Customers with potential to become loyal |
| New Customers | Customers who have recently started purchasing |
| At Risk | Previously valuable customers who may become inactive |
| Hibernating | Customers with low recent engagement |

## Key Business Insights

The analysis produced the following customer-level findings:

- **Total Customers:** 5,878
- **Repeat Customers:** 4,255
- **One-Time Customers:** 1,623
- **Repeat Customer Share:** Approximately 72.39%
- **One-Time Customer Share:** Approximately 27.61%

### Revenue Concentration

The Pareto analysis indicates that approximately **22.58% of customers contribute to 80% of revenue**.

This highlights the importance of retaining high-value customers and developing targeted engagement strategies.

*Note: These figures represent the results recorded in the project analysis and should be interpreted in the context of the processed dataset.*

## Power BI Dashboard

The Power BI dashboard presents customer segmentation and business performance through visual reports.

Dashboard file: `RFM Dashboard.pbix`

Open the PBIX file using Microsoft Power BI Desktop.

![RFM Power BI Dashboard](RFM_Dashboard.png)

## Repository Structure

```text
RFM-Customer-Segmentation/
│
├── RFM_Customer_Segmentation_Analysis.ipynb
├── RFM_Project_All_Notebook_Code.py
├── RFM_Analysis_Queries.sql
├── RFM_Customer_Segments.csv
├── RFM_Segment_Performances.csv
├── RFM_Project_Documentation.docx
├── RFM Dashboard.pbix
│
├── README.md
├── LICENSE
└── .gitignore
```

## How to Explore This Project

1. Clone or download this repository.
2. Open `RFM_Customer_Segmentation_Analysis.ipynb` in Jupyter Notebook.
3. Install the required Python libraries if they are not already available.
4. Review the notebook cells to understand the data cleaning and RFM analysis.
5. Explore `RFM_Analysis_Queries.sql` for SQL-based analysis.
6. Open `RFM Dashboard.pbix` in Power BI Desktop to explore the dashboard.

### Python Libraries

```bash
pip install pandas numpy matplotlib seaborn jupyter openpyxl
```

**Dataset note:** The original dataset is not included in this repository. You may need to obtain the source dataset separately and update the file path in the notebook before rerunning the analysis. Please check the original dataset's licensing and redistribution conditions.

## Skills Demonstrated

- Data Cleaning and Preprocessing
- Exploratory Data Analysis (EDA)
- Customer Segmentation
- RFM Analysis
- SQL Querying
- Data Visualization
- Power BI Dashboard Development
- Business Insights and Analytical Thinking

## Future Improvements

- Develop automated customer segmentation.
- Add customer lifetime value (CLV) analysis.
- Build customer churn prediction models.
- Create automated dashboard refresh workflows.
- Develop targeted marketing recommendations for each segment.

## Author

**Shivansh Sharma**

PGDM – Business Analytics

Jagdish Sheth School of Management (JAGSoM), Bangalore

---

If you find this project useful, feel free to explore the repository and share your feedback.

**Thank you for visiting!**
