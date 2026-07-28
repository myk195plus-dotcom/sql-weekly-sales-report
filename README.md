# UK Online Retail — Weekly Sales Snapshot Report

A SQL project that turns raw e-commerce transaction data into a weekly
"report card" for an online store: revenue, orders, customer growth,
and cancellations, tracked week over week.

## Business context

This project answers the kind of question a store owner asks every week:
- How much revenue did we make, and is it growing?
- How many orders came in, and what's the average order value?
- Are we bringing in new customers, or mostly repeat buyers?
- How much are we losing to cancellations?

## Dataset

- Source: "Online Retail" dataset (UK-based online gift retailer)
- Size: 541,909 transaction rows
- Period: December 2010 – December 2011
- Columns: InvoiceNo, StockCode, Description, Quantity, InvoiceDate, UnitPrice, CustomerID, Country

## Files

- `01_setup_and_load.sql` — creates the database/table and loads the raw CSV, handling date conversion, character encoding, and blank customer IDs
- `02_weekly_sales_snapshot.sql` — the four analysis queries that make up the weekly report

## SQL skills demonstrated

- Data cleaning during import (LOAD DATA INFILE, type conversion, NULL handling)
- Aggregate functions (SUM, COUNT, MIN, ROUND)
- Date/time grouping (YEARWEEK, DATE)
- Conditional aggregation (CASE WHEN)
- Multi-table logic using derived tables and JOIN
