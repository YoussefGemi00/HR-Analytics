# 👨‍💼 HR Analytics Dashboard | Employee Attrition Analysis

## 📖 Introduction

Employee attrition is one of the most critical challenges organizations face. High turnover not only increases recruitment and training costs but also affects productivity, employee morale, and business continuity.

This project aims to analyze employee attrition using Power BI by transforming raw HR data into meaningful business insights. Through interactive visualizations and HR metrics, the dashboard helps identify workforce patterns, understand the factors contributing to employee turnover, and support data-driven retention strategies.

---

# 🎯 Business Problem

The Human Resources department lacks an interactive analytical dashboard to monitor employee attrition and workforce demographics.

Without clear visual insights, HR managers struggle to:

- Identify departments with the highest employee turnover.
- Detect age groups that are more likely to leave.
- Understand how educational backgrounds relate to attrition.
- Compare attrition across gender and age groups.
- Evaluate employee job satisfaction across different job roles.

As a result, decision-makers cannot proactively address retention challenges or develop targeted HR initiatives.

---

# ❓ Business Questions

This dashboard was designed to answer the following business questions:

1. Which department experiences the highest employee attrition?
2. Which education fields have the highest employee turnover?
3. How are employees distributed across different age groups?
4. How does attrition vary by gender within each age group?
5. How satisfied are employees across different job roles?

---

# 📂 Dataset

The dataset contains **1,470 employee records** and provides demographic and workforce information used to analyze employee attrition.

### Dataset includes:

- Employee ID
- Gender
- Marital Status
- Age
- Age Group
- Department
- Job Role
- Education Level
- Education Field
- Business Travel
- Job Satisfaction
- Employee Status
- Attrition Status

---

# 🛠️ Tools & Technologies

This project was completed using the following tools:

- **Power BI Desktop**
- **Power Query**
- **DAX (Data Analysis Expressions)**
- **SQL**
- **Microsoft Excel (CSV Dataset)**

---

# 🧮 DAX Measures

The dashboard leverages custom DAX measures to calculate key HR metrics.

### Total Attrition

```DAX
Total Attrition =
CALCULATE(
    COUNT(HR_data[Employee Count]),
    HR_data[Attrition] = "Yes"
)
```

Calculates the total number of employees who left the company.

---

### Attrition Rate

```DAX
Attrition Rate =
DIVIDE(
    [Total Attrition],
    COUNT(HR_data[Employee Count])
)
```

Calculates the percentage of employees who left relative to the total workforce.

---

### Active Employees

```DAX
Active Employees =
COUNT(HR_data[Employee Count]) - [Total Attrition]
```

Calculates the total number of currently active employees.

---

# 📊 Dashboard Overview

The dashboard provides HR managers with an interactive overview of employee attrition across multiple business dimensions.

It focuses on answering the key business questions through five analytical views:

- 📌 Department-wise Attrition
- 📌 Attrition by Education Field
- 📌 Employee Distribution by Age Group
- 📌 Attrition by Gender across Age Groups
- 📌 Job Satisfaction Analysis

---

## 🖼️ Dashboard Preview

### Dashboard Overview
![HR Dashboard Overview](Overview.png)

### Insights & Recommendations
![HR Dashboard Insights](insights&recommendations%20.png)



---

# 📈 Analysis

The following sections present each business question along with the visualization, key observations, business insights, business impact, and actionable recommendations.



# 1️⃣ Department-wise Attrition Analysis

## 🎯 Business Question

**Which department experiences the highest employee attrition, and where should HR prioritize retention efforts?**

---

## 📊 Visualization

<img width="462" height="300" alt="first" src="https://github.com/user-attachments/assets/cff66c0a-86e1-4055-91fe-01bcd5b71055" />



---

## 💡 Observation

- The **Research & Development (R&D)** department accounts for **133 employee resignations (56.1%)**, representing the highest attrition among all departments.
- The **Sales** department recorded **92 resignations (38.8%)**.
- The **Human Resources** department experienced the lowest attrition with **12 resignations (5.1%)**.

---

## 🔍 Insight

Employee turnover is heavily concentrated in the **Research & Development** department. Since R&D is typically responsible for innovation and technical expertise, losing employees from this department can significantly impact business performance.

---

## 🤔 So What

A high attrition rate in a business-critical department increases recruitment costs, slows project delivery, and results in the loss of valuable organizational knowledge.

---

## ✅ Recommendation

- Conduct exit interviews with former R&D employees to identify the primary reasons for leaving.
- Review workload distribution and career progression opportunities.
- Strengthen employee engagement and recognition programs.
- Monitor attrition trends regularly to evaluate retention initiatives.

---

# 2️⃣ Employee Distribution by Age Group

## 🎯 Business Question

**How are employees distributed across different age groups?**

---

## 📊 Visualization

<img width="480" height="292" alt="image" src="https://github.com/user-attachments/assets/8746a521-d63c-47b0-b841-69438feda4d2" />


---

## 💡 Observation

- Employees aged **25–34** represent the largest workforce segment.
- The **35–44** age group is the second largest.
- Employees **under 25** and **over 55** make up only a small portion of the workforce.
- Male employees slightly outnumber female employees across most age groups.

---

## 🔍 Insight

The organization relies primarily on employees between **25 and 44 years old**, indicating a workforce dominated by professionals in their early and mid-career stages.

---

## 🤔 So What

Since most employees belong to the 25–44 age range, retention strategies targeting this group will have the greatest impact on maintaining workforce stability and organizational productivity.

---

## ✅ Recommendation

- Develop career development and leadership programs for mid-career employees.
- Create succession planning initiatives to prepare future leaders.
- Increase recruitment efforts targeting younger talent to maintain a balanced workforce.

---

# 3️⃣ Attrition by Education Field

## 🎯 Business Question

**Which educational backgrounds experience the highest employee attrition?**

---

## 📊 Visualization

<img width="405" height="282" alt="image" src="https://github.com/user-attachments/assets/93125d98-7c5a-40b4-8140-828dc34a015b" />


---

## 💡 Observation

- Employees with a **Life Sciences** background experienced the highest attrition (**89 employees**).
- **Medical** graduates ranked second (**63 employees**).
- **Marketing** and **Technical Degree** backgrounds showed moderate attrition.
- Employees from **Human Resources** education experienced the lowest attrition.

---

## 🔍 Insight

Attrition appears to be concentrated among employees from technical and scientific educational backgrounds, suggesting these professionals may have more external career opportunities.

---

## 🤔 So What

High turnover among specialized employees can make recruitment more difficult, increase hiring costs, and reduce organizational expertise.

---

## ✅ Recommendation

- Review career growth opportunities for employees in technical fields.
- Benchmark compensation against market standards.
- Strengthen learning and development programs to improve retention.

---

# 4️⃣ Attrition Rate by Gender Across Age Groups

## 🎯 Business Question

**How does employee attrition vary by gender across different age groups?**

---

## 📊 Visualization

<img width="988" height="282" alt="image" src="https://github.com/user-attachments/assets/57016526-9605-402c-9450-77a1e434054b" />


---

## 💡 Observation

- Employees aged **25–34** recorded the highest number of resignations.
- Male attrition is higher than female attrition in the **25–34** and **35–44** age groups.
- Female attrition becomes relatively higher in employees aged **45 and above**.
- Employees under **25** also exhibit relatively high turnover despite representing a smaller workforce.

---

## 🔍 Insight

Attrition patterns vary across demographic groups, indicating that employee retention challenges differ by career stage and gender.

---

## 🤔 So What

Applying the same retention strategy to every employee group is unlikely to be effective. HR initiatives should be tailored to the characteristics of each workforce segment.

---

## ✅ Recommendation

- Strengthen onboarding and mentoring programs for younger employees.
- Conduct targeted employee engagement surveys for the 25–34 age group.
- Review work-life balance initiatives for experienced employees.

---

# 5️⃣ Job Satisfaction Analysis

## 🎯 Business Question

**How satisfied are employees across different job roles?**

---

## 📊 Visualization

<img width="462" height="307" alt="image" src="https://github.com/user-attachments/assets/805a948e-50d2-41f0-a49c-53827be834be" />


---

## 💡 Observation

- Most job roles show higher counts of employees with satisfaction ratings **3** and **4**.
- Sales Executives and Research Scientists represent the largest employee populations.
- Some job roles contain relatively small employee groups, making satisfaction trends less representative.

---

## 🔍 Insight

Overall job satisfaction appears generally positive across the organization. However, satisfaction levels vary between job roles, suggesting that employee experience differs depending on responsibilities and work environment.

---

## 🤔 So What

Monitoring job satisfaction at the job-role level enables HR to identify departments requiring additional support before dissatisfaction leads to increased employee turnover.

---

## ✅ Recommendation

- Conduct regular employee satisfaction surveys.
- Investigate job roles with comparatively lower satisfaction ratings.
- Improve recognition, career development, and employee engagement programs for critical roles.

---

# 📌 Key Findings

- Research & Development experiences the highest employee attrition.
- Employees aged **25–34** represent the largest workforce segment and the highest number of resignations.
- Life Sciences and Medical education fields contribute the most to employee turnover.
- Attrition patterns differ across gender and age groups, highlighting the need for targeted retention strategies.
- Overall job satisfaction is positive, although continuous monitoring remains essential to support employee engagement.

---

# 🚀 Conclusion

This HR Analytics Dashboard transforms employee data into actionable business insights that help HR teams monitor workforce trends, identify high-risk employee segments, and support data-driven decision-making.

By combining SQL, Power BI, Power Query, and DAX, the project provides an interactive analytical solution that enables organizations to better understand employee attrition and implement targeted retention strategies based on real workforce data.
