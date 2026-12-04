# SQL Solution StrataScratch and DataLemur

PostgreSQL solutions to SQL interview exercises, organized by platform. Each file records the technique used and the edge cases I found, not just the query.

## Index

| # | Platform | Problem | Company | Difficulty | Techniques |
|---|----------|---------|---------|------------|------------|
| 001 | DataLemur | [Third Transaction](datalemur/001_third_transaction_uber.sql) | Uber | Medium | `ROW_NUMBER`, `PARTITION BY`, CTE |
| 002 | DataLemur | [Histogram of Tweets](datalemur/002_histogram_of_tweets_twitter.sql) | Twitter | Easy | CTE, two-level `GROUP BY` |
| 003 | DataLemur | [Data Science Skills](datalemur/003_data_science_skills_linkedin.sql) | LinkedIn | Easy | `HAVING`, `COUNT(DISTINCT)` |
| 004 | DataLemur | [Page With No Likes](datalemur/004_page_with_no_likes_facebook.sql) | Facebook | Easy | `LEFT JOIN` anti-join |
| 005 | DataLemur | [Laptop vs. Mobile Viewership](datalemur/005_laptop_vs_mobile_viewership.sql) | NYT | Easy | `COUNT ... FILTER` |

## Repository structure

```
sql-exercises/
├── README.md
├── datalemur/
└── stratascratch/ 
```

## Conventions

- **Dialect:** PostgreSQL.
- **File naming:** `NNN_problem_name_company.sql`, numbered in the order I solved them.
- **Header in every file:** platform, problem, link, difficulty, techniques, dialect and notes.
- **Problem statements and datasets are not copied.** Each file links to the original exercise and summarizes the task in my own words.

## Why this repo

I am building my SQL skills toward data analyst and data engineering roles, with a focus on window functions, aggregation and joins. Each solution includes the reasoning and the edge cases I found, such as ties in `ROW_NUMBER` vs `DENSE_RANK` and timestamp boundaries in date filters.

## About

Yoslava Gaófalo · Data Science student · https://www.linkedin.com/in/yoslava-gar%C3%B3falo-518a58258/
