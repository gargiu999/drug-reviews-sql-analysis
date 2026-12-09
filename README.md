# Drug Reviews SQL Analysis: Finding Market Gaps in the Pharmaceutical Sector

**Bachelor's thesis, Economics & Big Data, Roma Tre University (A.Y. 2025/2026)**
Author: **Marco Gargiulo** · Supervisor: Prof. Francesco Benedetto

Original title (Italian): *Sistemi di analisi dati su base SQL: valutazione della qualità terapeutica e identificazione di lacune nel mercato farmaceutico*

---

## The question

Patients review the drugs they take online. Can thousands of these reviews, organised in a relational database and queried with SQL, show **which treatments really work for patients** and **where the market is failing them**?

## Data

- **Source:** [Drug Review Dataset (Drugs.com)](https://www.kaggle.com/datasets/jessicali9530/kuc-hackathon-winter-2018/data) on Kaggle
- **Size:** ~60,000 patient reviews
- **Fields used:** condition, drug, rating (1–10), review date, "useful" count

## Approach

1. **Data modelling:** split the flat dataset into a normalised relational model (conditions, drugs, patients, reviews) with primary and foreign keys to avoid duplicates and keep the data consistent.
2. **Exploratory analysis:** review volumes by condition, trends over time, and a relevance threshold (more than 50 reviews per drug) to avoid misleading averages.
3. **Strategic analysis:** rating dispersion, top-rated niche drugs, and a high/low quality split per condition to find **market gaps**.

**Tools:** MySQL, MySQL Workbench (modelling and reverse engineering), SQL (joins, aggregations, `group by` / `having`, `case when`).

![ER diagram](docs/er_diagram.png)

## Key findings

**1. Some conditions are far more reviewed than others.**
Birth Control leads with 9,648 reviews, followed by Depression (3,095) and Pain (2,100). Treatments with less social stigma get much more online feedback than mental-health ones.

**2. The average rating is misleading.**
Widely used antidepressants such as Sertraline (avg 7.08), Escitalopram (7.41), Bupropion (7.46), Venlafaxine (6.74) and Duloxetine (6.31) **all** get both a 10 and a 1. A "stable" average hides strongly polarised patient experiences, so quality has to be analysed beyond the mean.

**3. Volume vs. satisfaction trade-off.**
Mass-market drugs get lower averages because they reach a large, diverse population. The highest-rated products are niche: Dexbrompheniramine / pseudoephedrine (9.94), Rabeprazole (9.75), Prevacid (9.73), Elocon (9.67), Aciphex (9.60).

**4. Market gaps.**
Splitting ratings into high quality (≥ 7) and low quality (≤ 6) for each condition isolates the conditions where **no well-rated treatment exists** or negative ratings outnumber positive ones. These are areas of unmet patient need: opportunities for repositioning existing products, new formulations or targeted R&D.

<p>
  <img src="docs/q4_top_rated_drugs.png" width="48%" alt="Top-rated drugs">
  <img src="docs/q6_market_gaps.png" width="48%" alt="Market gaps query result">
</p>

## Repository structure

```
sql/
  01_schema.sql               -- relational model (tables, keys)
  02_exploratory_analysis.sql -- reviews per condition, >50 reviews threshold
  03_strategic_analysis.sql   -- dispersion, top-rated drugs, market gaps
docs/
  er_diagram.png              -- schema from MySQL Workbench
  q*.png                      -- query results from the thesis
  thesis_marco_gargiulo_IT.pdf -- full thesis (Italian)
```

## Limitations and next steps

- **Data cleaning:** some raw text from the source website ended up in the condition field (e.g. `33</span> users found this comment helpful.`), visible in the market-gaps output. A cleaning step before loading would remove these rows.
- **Sample size for niche drugs:** top-rated drugs have 10–25 reviews each, so a minimum-review filter should be combined with the ranking.
- **Next:** add the review text with Python (sentiment analysis / NLP) to explain *why* patients are dissatisfied, and build a dashboard on top of the SQL views.

## How to run

1. Download the dataset from Kaggle.
2. Run `sql/01_schema.sql` in MySQL to create the database.
3. Load the CSV into the tables (e.g. MySQL Workbench Table Data Import Wizard).
4. Run the analysis queries in `sql/02_*` and `sql/03_*`.

---

📫 [LinkedIn](https://www.linkedin.com/in/marco-gargiulo-75253b432)
