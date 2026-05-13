# BrightCart: E-Commerce Profitability Analysis

**Prepared by: Maryam Najeeb - Business Intelligence Analyst**  
**May 13, 2026**

# BrightCart E‑Commerce Profitability Dashboard

## Project Overview

BrightCart is a direct‑to‑consumer e‑commerce brand selling products across 8 categories through its own website, mobile app, third‑party marketplaces (e.g., Amazon, eBay), and social commerce (Instagram, TikTok Shop). Annual gross revenue exceeds **$1M**, but net margins have been shrinking. The CEO needed answers to five critical questions:

1. Which product categories are truly profitable, and what drives the differences?
2. How does profitability differ across sales channels after accounting for platform fees?
3. What is the return rate by category and channel, and how much revenue is lost to returns?
4. Which marketing platforms deliver the best Return on Ad Spend (ROAS)? Are any losing money?
5. Where can we cut 20% of the marketing budget without hurting growth?

As the lead analyst, I cleaned and validated three datasets (orders, products, marketing spend) using SQL, built an interactive Power BI dashboard with six pages, and performed a deep‑dive profitability analysis. This repository contains the final dashboard, cleaned data, SQL scripts, and full documentation.

---

## Tools Used

| Tool       | Purpose                                      |
|------------|----------------------------------------------|
| **SQL**    | Data cleaning, validation, and transformation |
| **Power BI** | Dashboard creation, DAX measures, visualizations |
| **Excel**  | Initial data exploration                     |
| **GitHub** | Project documentation and version control    |

---

## Data Sources

The analysis uses three cleaned CSV files:

| File                          | Rows | Key Columns |
|-------------------------------|------|--------------|
| `orders_cleaned.csv`          | 2,000| order_id, channel, category, gross_revenue, discount, shipping_cost, product_cost, platform_fee, returned, refund_amount, profit |
| `products_cleaned.csv`        | 207  | product_id, category, sub_category, unit_cost, selling_price, shipping_cost_per_unit |
| `marketing_spend_cleaned.csv` | 144    | month, platform, spend, impressions, clicks, conversions, revenue_attributed, roas |

---

## Executive Summary (For the CEO)

| Metric                                   | Value          | Insight                                                                 |
|------------------------------------------|----------------|-------------------------------------------------------------------------|
| **Total Profit**                         | $56,330        | Healthy bottom line                                                     |
| **Average Profit Margin**                | 20.27%         | Within industry range (15‑25%)                                          |
| **Return Rate**                          | 7.2%           | Above 5% target – $24,260 lost to returns                               |
| **Best Category**                        | Electronics (26.43% margin) | High average order value absorbs costs |
| **Worst Category**                       | Books (10.4% margin) | Low AOV + flat shipping kills margin |
| **Best Channel**                         | Mobile App (25.86% margin, 0% fees) | Owned channel – keep all revenue |
| **Worst Channel**                        | Marketplace (11.19% margin, 13.79% fees) | Third‑party fees eat profit |
| **Best Marketing ROAS**                  | TikTok Ads (24x) | Extremely efficient                   |
| **Worst Marketing ROAS**                 | Email Marketing (4.8x) | Still profitable, but far behind |
| **20% Budget Cut Achieved**              | $100,345 (99.65% of $100,701 target) | Removes inefficient spend |

**Top CEO Recommendations:**

1. **Implement tiered shipping** (under $50 → $8, $50‑100 → $15, over $100 → free). Low‑margin categories (Books, Beauty, Clothing) gain 5‑8 margin points.
2. **Shift Marketplace ad spend to owned channels**. Every $100 moved saves $14 in fees – a 27% profit improvement.
3. **Reduce return rate from 7.2% to 5%** by fixing size guides (Clothing), improving descriptions (Books), and reviewing Social Commerce delivery. Saves $7,400 annually.
4. **Cut $49,620 from Email Marketing (all months) and Facebook’s worst months (Nov, Aug)**. Reinvest into TikTok and Influencer – gains **+$897,086** extra revenue at same total spend.
5. **Execute the 20% budget cut as per the ROAS‑based tiered plan** (RED/YELLOW/8 Group). Preserves all high‑performing campaigns.

---

## Detailed Analysis (Q1–Q5)

### Q1: Category Profitability

**📌 One‑Sentence Summary**  
*Flat shipping pricing is the real problem – low‑price categories lose 28% of revenue to shipping vs 13% for premium categories.*

**📊 Insight**  
- Average profit margin: **20%**  
- Most profitable: **Electronics (26.43%)** – average selling price $198  
- Least profitable: **Books (10.4%)** – average selling price $92  
- Both pay the same **$26 shipping**. For Books, shipping eats **28%** of revenue; for Electronics only **13%**.  
- Returns worsen the loss: the company refunds the full amount **and** loses the $26 shipping fee.

**✅ Recommendation**  
Replace flat shipping with tiered pricing:  
- Orders under $50 → **$8**  
- Orders $50‑$100 → **$15**  
- Orders over $100 → **FREE**  

Start with lowest‑margin categories: Books, Beauty, Clothing.

**💰 Impact**  
- Books’ margin jumps from 10% to **15‑18%** (5‑8 point gain)  
- Return loss per cheap item drops from $26 to $8‑$15  
- Estimated annual profit gain: **$15,000 – $20,000**

---

### Q2: Channel Profitability

**📌 One‑Sentence Summary**  
*Mobile App keeps 100% of revenue. Marketplace loses 14% to fees – that’s the difference between 26% and 11% profit margin.*

**📊 Insight**  
- Best channel: **Mobile App (25.86% margin, 0% platform fees)**  
- Worst channel: **Marketplace (11.19% margin, 13.79% platform fees)**  
- Owned channels (Mobile App, Website) have **0% fees**. Third‑party platforms take 7‑14% of revenue.  
- Per $100 sale: Mobile App keeps $100 → profit $26; Marketplace pays $14 fee → keeps $86 → profit $11.

**✅ Recommendation**  
Reduce ad spend on Marketplace and reinvest into owned channels (Mobile App, Website). Every $1 moved adds **14% to profit instantly**.

**💰 Impact**  
- Shifting 10% of Marketplace volume to Mobile App saves **$14 per $100** – a 27% profit improvement.  
- Annual gain: thousands of dollars.

---

### Q3: Returns Analysis

**📌 One‑Sentence Summary**  
*Returns cost us $24,260 annually – highest in Electronics, Books, Clothing, and Social Commerce channel.*

**📊 Insight**  
- **Highest return rate categories**: Electronics (8.61%), Books (8.37%), Clothing (8.19%)  
- **Highest return rate channel**: Social Commerce (9.14%)  
- Overall average return rate: **7.2%** (above industry 5%)  
- Total revenue lost (including shipping): **$24,260**

**✅ Recommendation**  
1. **Diagnose** – analyse 50 recent return reviews per high‑return category. Classify reasons (quality, size/fit, wrong item, damaged shipping, changed mind).  
2. **Fix based on findings** – add size guides for Clothing, improve descriptions for Books, check suppliers for Electronics.  
3. **Review Social Commerce** – delivery times, shipping costs, product representation.

**💰 Impact**  
- Every 1% reduction in return rate saves **~$3,370**  
- Reduce from 7.2% to 5.0% → save **$7,400** annually  
- Reduce to 3.0% → save **$14,000** annually

| Return Rate | Annual Revenue Lost | Savings |
|-------------|---------------------|---------|
| Current 7.2% | $24,260 | – |
| Target 5.0% | ~$16,850 | **$7,400** |
| Stretch 3.0% | ~$10,100 | **$14,160** |

---

### Q4: Marketing ROI

**📌 One‑Sentence Summary**  
*Cut $49,620 from Email and Facebook’s worst months. Reinvest into TikTok and Influencer – gain $1.16 million in additional revenue.*

**📊 Insight**  
- **Best ROAS**: TikTok Ads (24x) – $57,229 spend → $1,374,627 revenue  
- **Worst ROAS**: Email Marketing (4.8x) – $24,461 spend → $117,681 revenue  
- **Facebook problem months**: November (5.64x) and August (5.79x) – both below 6x  
- All other Facebook months are profitable and kept.

**✅ Recommendation**  

| Action                 | Platform                    | Amount    | Reinvest Into |
|------------------------|-----------------------------|-----------|---------------|
| Cut 100%               | Email Marketing (all months)| $24,461   | TikTok        |
| Cut 2 months only      | Facebook Ads (Nov & Aug)    | $25,159   | Influencer    |
| **Total to reinvest**  |                             | **$49,620**|               |

**📊 Before & After Reinvestment**

| Platform   | Old Spend | Old Revenue | New Spend Added | New Revenue Added | New Total Spend | New Total Revenue |
|------------|-----------|-------------|-----------------|-------------------|-----------------|-------------------|
| TikTok     | $57,229   | $1,374,627  | +$24,461        | +$587,064         | $81,690         | $1,961,691        |
| Influencer | $97,663   | $2,216,974  | +$25,159        | +$571,109         | $122,822        | $2,788,083        |

**💰 Impact**  
- **What we cut**: Email ($24,461 at 4.8x → $117,681) + Facebook worst months ($25,159 at ~5.7x → $143,406) = **$49,620 generating $261,087 revenue**  
- **What we gain after reinvestment**: TikTok additional $587,064 + Influencer additional $571,109 = **$1,158,173 new revenue**  
- **Net gain**: **+$897,086** (ROAS improves from ~5.3x to ~23.3x)

> *"By cutting $49,620 from Email and Facebook’s worst months and reinvesting into TikTok and Influencer, we gain nearly $900,000 in additional revenue – without spending a single extra dollar."*

---

### Q5: Budget Optimization (20% Cut)

**📌 One‑Sentence Summary**  
*We identified $100,345 in marketing budget cuts – achieving 99.65% of the 20% target ($100,701).*

**📊 Insight**  
- Total marketing spend: **$503,506** → 20% target = **$100,701**  
- Categorised every platform‑month by ROAS:

| Category | ROAS Range | Action       | Logic                                                       |
|----------|------------|--------------|-------------------------------------------------------------|
| 🔴 RED   | < 6x       | Full cut     | Worst performers – inefficient                              |
| 🟡 YELLOW| 6x – 8x    | Full cut     | Average – underperform vs best platforms (TikTok 24x etc.) |
| 🟢 8 GROUP| 8x – 9x   | Partial cut  | Good performers – tiered reduction by ROAS                  |

**Total cuts = $100,345** – just $356 short of target (99.65% achieved).

**🔴 Why cut RED fully?**  
ROAS < 6x means <$6 return per $1 spent. Example: Email Marketing Oct (1.95x) – blocks budget from better platforms.

**🟡 Why cut YELLOW fully?**  
Even though profitable, these months underperform compared to TikTok (24x) and Influencer (22.7x). Every dollar here could generate 2‑3x more elsewhere.

**🟢 Why partial cut for 8 GROUP?**  
Tiered reduction: lower ROAS → higher cut percentage.

| Platform          | Month     | ROAS  | Cut % | Logic                        |
|-------------------|-----------|-------|-------|------------------------------|
| Email Marketing   | May       | 8.03x | 45.5% | Lowest → highest cut         |
| Facebook Ads      | September | 8.25x | 35.0% | Middle‑low → medium‑high cut |
| Instagram Ads     | July      | 8.68x | 32.0% | Middle‑high → medium‑low cut |
| Instagram Ads     | August    | 8.92x | 30.0% | Highest → lowest cut         |

**📊 Summary Table**

| Category       | Total Cut |
|----------------|-----------|
| 🔴 RED cuts    | $53,181   |
| 🟡 YELLOW cuts | $40,853   |
| 🟢 8 GROUP cuts| $6,668    |
| **GRAND TOTAL**| **$100,345** |

**💰 Impact**

| Item                   | Amount         |
|------------------------|----------------|
| 20% Cut Target         | $100,701       |
| Actual Cut Achieved    | $100,345       |
| Difference             | $356 under target |
| Achievement Rate       | 99.65%         |

> *"We successfully cut $100,345 from the marketing budget – removing inefficient spend while preserving all high‑performing campaigns. The $356 shortfall (0.35%) is within acceptable tolerance."*

**📝 What We Keep**  
- **TikTok Ads** – all months (16x‑37x)  
- **Influencer** – all except January (12x‑45x)  
- **Google Ads** – all except July (12x‑20x)  
- **Instagram Ads** – all except November, July, August (8x‑29x)  
- **Facebook Ads** – February, April, May, June, July, December (11x‑21x)

**✅ CEO Action Summary**

| Action                                      | Timeline       | Owner             |
|---------------------------------------------|----------------|-------------------|
| Implement RED cuts (12 months)              | Immediate      | Marketing Manager |
| Implement YELLOW cuts (6 months)            | Immediate      | Marketing Manager |
| Apply 8 Group partial cuts (4 months)       | Next 30 days   | Marketing Manager |
| Monitor ROAS impact for 60 days             | Ongoing        | Analytics Team    |

---

## Power BI Dashboard Walkthrough

The dashboard consists of six pages, each answering one of the CEO’s questions.

| Page Name          | Content                                                                 |
|--------------------|-------------------------------------------------------------------------|
| **KPIs**           | 9 executive metrics: Total Profit, Profit Margin, Return Rate, Revenue Lost to Returns, Best/Worst Channel, Best/Worst Category, Overall ROAS, Best/Worst ROAS Platform. |
| **Category Analysis** | Bar chart (profit margin by category) + driver table (product cost, shipping %, returns, discounts). |
| **Channel Analysis**  | Bar charts (profit margin & profit per order by channel) + table with platform fees and return rates. |
| **Returns Analysis**  | Matrix (return rate by category & channel), bar chart (return rate by category), stacked column chart (returns by channel). |
| **Marketing ROI**     | Bar chart (ROAS by platform), column chart (spend vs revenue), table with spend, revenue, ROAS. |
| **Budget Optimization** | RED/YELLOW/8 Group cut tables, summary KPIs, CEO action plan. |

All visuals use consistent branding (corporate blue theme) and tooltips for additional context.

---

## About the Author

Hi, I'm Marium Najeeb a Business Intelligence Analyst, passionate about turning messy data into clear business insights. I'm specializing in SQL, Power BI, and dashboard storytelling.

This project was built independently to demonstrate:
- End‑to‑end data cleaning and analysis
- Strategic thinking (finding the real business problem behind the numbers)
- Executive communication (delivering actionable recommendations, not just charts)

**Connect with me:**

- **LinkedIn:** https://www.linkedin.com/in/marium-najeeb123/
- **GitHub:** https://github.com/MariumNajeeb
- **Portfolio:** https://www.datascienceportfol.io/shahzadnajeeb02
- **Email:** shahzadnajeeb02@gmail.com


I’m always open to feedback, collaboration, or full‑time opportunities in data analytics.
