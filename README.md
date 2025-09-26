# ShopEasy Strategic Marketing Analysis for ShopEasy
Analyzing an online retail business to identify key factors for declining customer engagement and views using SQL, Python, and Power BI.

## Table of Contents
- [Overview](#overview)
- [Business Problem](#business-problem)
- [Dataset](#dataset)
- [Tools & Technologies](#tools--technologies)
- [Project Structure](#project-structure)
- [Exploratory Data Analysis (EDA)](#exploratory-data-analysis-eda)
- [Data Cleaning & Preparation](#data-cleaning--preparation)
- [Key Findings](#key-findings)
- [Dashboard](#dashboard)
- [How to Run This Project](#how-to-run-this-project)
- [Final Recommendations](#final-recommendations)
- [Author & Contact](#author--contact)

# Overview
The business is facing declining in overall engagements, views and  likes. The analysis aims to track business activity through 2023,2024 and 2025 these are the years in the database to identify key areas for improvements and possibles reasons. The Business data is stored as database, using **SQL** for  EDA and data preprocessing , **Python** for sentiment analysis using nltk, **Power query** for data importing and **Power BI** for visualization.

# Business Problem
Business Problem
ShopEasy, an online retail business, is facing reduced customer engagement and conversion rates despite launching several new online marketing campaigns. They are reaching out to help conduct a detailed analysis and identify areas for improvement in their marketing strategies.


# Dataset
- Database backup located in `/data/backups/MarketingAnalytics.bak` folder
- Sentiment analysis csv file was created from customer reviews located in `/data/csv/fact_customer_review_with_sentiment.csv` folder
- SQL queries for data cleaning located in `/data/sql` folder

# Tools & Technologies
- **SQL** (EDA and preprocessing)
- **Python** (Sentiment analysis, NLTK)
- **Power BI** (Interactive Visualizations and power query)


# Project Structure
```
shopEasy-marketing-analysis/
│
├── data/
│   ├── backups/                       
│   │   └── MarketingAnalytics.bak
│   ├── csv/                          
│   │   └── fact_customer_review_with_sentiment.csv
│   ├── sql/                          
│   │   ├── queries
│   │                       
│   │                 
│   └── images/                        
│                               
│
├── dashboard/                         
│   └── dashboard.pbix
│
├── notebook/                          
│   └── SentimentAnalysis.ipynb
│
├── Report.pdf/                           
│   
│
├── README.md                         
├── .gitignore                         

```



# Exploratory Data Analysis (EDA)

![engagement_data Table](images/engagement_data.PNG)
**engagement_data Table:**
- ViewsClicksCombine column need to be seperated
- ContentType column Socialmedia need to be replaced with Social media
- ContentType column newsletter is not required
- this table has no duplicates
```
-- check duplicates
with dups as (
select * ,
row_number() over(

partition by EngagementID,ContentID,ContentType,Likes, EngagementDate,CampaignID,ProductID,ViewsClicksCombined

order by EngagementID

) as row_num
from engagement_data
)
select * from dups
where row_num >1
```
- engagement_data table has no duplicated values
```
-- check for nulls 
select * from engagement_data 
where EngagementID is null or ContentID is null or ContentType is null
or Likes is null or EngagementDate is null or CampaignID is null or ProductID is null or ViewsClicksCombined is null
```
![customer_journey Table](images/customer_journey_nulls.PNG)
  
- **Same procedure has been followed with other tables to identify each table issues**


# Data Cleaning & Preparation
- Insde `data/sql` folder there are the final queries for cleaning each table issues
- **example** of engagement_data table
```
select 
EngagementID,
ContentID,
CampaignID,
ProductID,
upper(replace(ContentType,'Socialmedia','Social Media')) as ContentType,
left(ViewsClicksCombined,charindex('-',ViewsClicksCombined) - 1   ) AS Views,
right(ViewsClicksCombined, len(ViewsClicksCombined) - charindex('-', ViewsClicksCombined)) 
AS Clicks,
Likes,
format(convert(date,EngagementDate),'dd.MM.yyyy') as EngagementDate

from engagement_data
where ContentType != 'NEWSLETTER'
```

- **customer_reviews Table** example
```
select 
ReviewID,CustomerID,ProductID,ReviewDate,Rating,
replace(ReviewText,'  ',' ') as ReviewText

from customer_reviews
```
- null values in **customer_journey Table**, in **Duration** column will be grouped by the date and filled with average duration of that day
- All queries will be imported in Power query in power bi after connecting the database

# Key Findings
**Conversion Decline:** Overall conversion rate dropped from 11.4% (2023) to 8.4% (2025), with a steep fall in 2024 (-25.8%) and no recovery in 2025 despite new campaigns.

**Engagement Drop:** Social media views, clicks, and likes collapsed (Views ↓63%, Clicks ↓85%, Likes ↓94% vs 2024), showing severe audience loss and weak content resonance.

**Funnel Weakness:**

- Click-through rate (CTR) fell from 53.6% to 48%.

- Drop-off rate remains high (~58% in 2025).

- Purchase rate stuck at ~30%.

**Product Performance:** Top 6 vs Bottom 6 products have similar impressions but a wide conversion gap (16% vs 3.6% in 2025) → ineffective targeting and lack of strong differentiation.

**Customer Sentiment:** Positive reviews (>60%) dominate, but negative feedback (16.5%) highlights operational issues (wrong colors, late delivery, functionality errors).

**Geographic Trends:** Key markets (Germany, Sweden, UK, Switzerland, France) show sharp 2024 declines, with slight recovery in 2025. Austria and Italy show steady growth potential.

**Seasonality:** January and year-end months consistently deliver higher conversions and profits → strong seasonal demand.

**Product Perception:** Average rating stable at 3.7, indicating product quality is not the main issue; marketing and execution are the weak links.

# Dashboard

![Overview](images/overview.PNG)

The **Power BI Dashboard** includes:
- Overview
- conversion_details
- conversion_details_by_country
- social_media
- top_bottom_products
- customer_reviews_details

# How to Run This Project
1. **Clone the repository**  

   git clone https://github.com/karrarhayderali/shopeasy-marketing-analysis-sql-python-powerbi.git

2. **Restore the database in any sql**
   SQL data/backups/MarketingAnalytics.bak

3. **Run notebook**
    notebook/SentimentAnalysis.ipynb
    csv file will be created **titled:** fact_customer_review_with_sentiment.csv
    the csv file is already in `data/csv`

4. **Connect Power bi to databse**
   import all tables except geography table

5. **import sql queries**
    import all queries execpt EDA, from`data/sql` folder inside power bi power query after removing the defaul steps of each table
  
6. **import the csv file inside power bi**
   dashboard/vendor_performance_dashboard.pbix



## Final Recommendations

**Optimize Targeting & Segmentation:**

- Use advanced audience segmentation to reach high-converting groups.

- Focus on core markets (Germany, UK, France) with localized campaigns to regain engagement.

**Campaign & Content Strategy:**

- Redesign social media strategy (new formats, influencer partnerships, interactive content) to reverse engagement decline.

- Increase personalized offers and messaging aligned with customer needs.

**Retention & Funnel Improvement:**

- Address high drop-off with stronger retargeting, better landing pages, and simplified checkout.

- Offer loyalty rewards and incentives to reduce churn.

**Operational Fixes:**

- Improve order accuracy, delivery speed, and product QA to reduce negative reviews.

- Strengthen customer service for faster resolution of complaints.

**Pricing & Promotions:**

- Monitor competitor pricing and offer seasonal discounts (especially in Q1 & year-end).

- Provide targeted promotions for top products to protect market leaders.

**Product Strategy:**

- Regularly review top/bottom performers and reallocate marketing spend to high-potential items.

**Geographic Expansion:**

- Scale marketing investment in Austria and Italy, leveraging their growth momentum. 

## Author & Contact
**Karar Haider – Data Analyst**  
📧 Email: [karrarhayderali@gmail.com](mailto:karrarhayderali@gmail.com)  
🔗 GitHub: [karrarhayderali](https://github.com/karrarhayderali)  
🔗 LinkedIn: [https://www.linkedin.com/in/karrar-hayder-33758a284](https://www.linkedin.com/in/karrar-hayder-33758a284)


