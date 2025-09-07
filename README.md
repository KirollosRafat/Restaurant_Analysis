# 🍽️ Restaurant Sales & Menu Analysis (MySQL)

This project is an end-to-end **SQL analysis** of a restaurant’s menu and order data.  
It demonstrates querying, data cleaning, and customer behavior insights using **MySQL**.

---

## 📂 Files in Repository
- **restaurant_analysis.sql** → Contains all SQL queries for analysis (menu insights, order behavior, and customer analysis).

---

## 🎯 Objectives & Analysis

### **Objective 1: Menu Insights**
- Counted the total number of unique menu items.  
- Identified the **most and least expensive** menu items.  
- Found the **highest and lowest priced items per category**.  
- Calculated the **number of dishes per category** and their **average prices**.

### **Objective 2: Order Analysis**
- Cleaned and converted order dates into proper `DATE` format.  
- Explored the **date range of orders**.  
- Calculated:
  - Total number of orders  
  - Total items ordered  
  - Orders with the **highest number of items**  
  - Orders that had more than 12 items  

### **Objective 3: Customer Behavior**
- Top **5 most frequently ordered items**.  
- Top **5 orders with the highest spend** (ranked using `DENSE_RANK`).  
- Inspected categories contributing most to the **highest-value orders**.  
- Highlighted an insight: **Italian food is booming at this restaurant!**

---

## 🛠️ Tools & Skills
- **MySQL** (Workbench / CLI)  
- SQL concepts:
  - Aggregations (`COUNT`, `AVG`, `SUM`, `ROUND`)  
  - Joins  
  - Common Table Expressions (CTEs)  
  - Window functions (`DENSE_RANK`)  
  - Data type conversion (`STR_TO_DATE`)  

---

## 📊 Key Insights
- Wide variety of menu items with distinct category pricing.  
- Some orders include **12+ items**, indicating group or family dining trends.  
- **Italian food** dominates customer choices.  
- High-value orders show strong spending on specific categories.  

---

## 🚀 How to Use
1. Clone the repo:
   ```bash
   git clone https://github.com/YourUsername/restaurant_analysis.git
   ```
2. Import the `restaurant_analysis.sql` file into **MySQL Workbench**.  
3. Run queries step by step to reproduce the analysis.  

---

## 📌 Future Improvements
- Automate analysis with **Python + SQLAlchemy**.  
- Create interactive **dashboards in Power BI / Tableau**.  
- Expand to **predictive modeling** (customer trends & sales forecasting).
