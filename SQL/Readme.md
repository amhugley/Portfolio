\# SQL Reporting Example



\## Overview



This project contains a SQL Server reporting query designed to demonstrate common database development and reporting concepts used in enterprise applications.



The script creates sample tables, seeds test data, and generates a reports that identify the most recent valid purchase order for each active customer account while also providing the total number of valid purchase orders per account.



\## Business Requirement



For each active account:



\- Return the most recent valid purchase order

\- Return the total count of valid purchase orders

\- Exclude Draft orders

\- Exclude Voided orders

\- Exclude inactive accounts

\- Sort results by order amount in descending order



\## Concepts Demonstrated



\- SQL Server

\- T-SQL

\- Table Design

\- Foreign Key Relationships

\- Common Table Expressions (CTEs)

\- Window Functions

\- ROW\_NUMBER()

\- COUNT() OVER()

\- INNER JOINs

\- Filtering and Sorting

\- Reporting Queries



\## Database Model



\### Accounts



Stores customer account information.



| Column | Description |

|----------|-------------|

| AccountId | Account identifier |

| CompanyName | Customer name |

| IsActive | Active account flag |



\### PurchaseOrders



Stores purchase orders for customer accounts.



| Column | Description |

|----------|-------------|

| PoId | Purchase Order identifier |

| AccountId | Associated account |

| SubmittedUtc | Submission date and time |

| OrderStatus | Order status |

| Amount | Purchase order amount |



\## Sample Output - Recent Orders



\##Requirement - SELECT The top 10 most recent orders by submitted date.



| Company Name           | Purchase Order | Submitted Date       | Order Status | Amount   |

|------------------------|----------------|---------------------|--------------|----------|

| Cornerstone Logistics  | 3002           | 2026-05-10 11:45:00 | Fulfilled    | 6100.00  |

| Midwest Supply         | 2004           | 2026-04-15 14:15:00 | Voided       | 10000.00 |

| Legacy Retail          | 4002           | 2026-04-01 10:30:00 | Fulfilled    | 12000.00 |

| Midwest Supply         | 2003           | 2026-04-01 08:00:00 | Fulfilled    | 3900.00  |

| Midwest Supply         | 2002           | 2026-03-20 13:30:00 | Approved     | 4200.00  |

| Acme Manufacturing     | 1003           | 2026-03-15 10:45:00 | Draft        | 5000.00  |

| Legacy Retail          | 4001           | 2026-03-01 15:00:00 | Approved     | 9000.00  |

| Cornerstone Logistics  | 3001           | 2026-02-22 09:20:00 | Approved     | 1800.00  |

| Acme Manufacturing     | 1002           | 2026-02-10 09:30:00 | Fulfilled    | 2300.00  |

| Midwest Supply         | 2001           | 2026-01-12 11:00:00 | Approved     | 750.00   |







\##Requirement - Generate a report that identifies the most recent valid purchase order for each active customer account while also providing the total number of valid purchase orders per account

Using the included sample data, the query returns:



| Company Name           | Purchase Order | Amount  | Valid Order Count |

|------------------------|----------------|---------|-------------------|

| Cornerstone Logistics  | 3002           | 6100.00 | 2                 |

| Midwest Supply         | 2003           | 3900.00 | 3                 |

| Acme Manufacturing     | 1002           | 2300.00 | 2                 |



\##Requirement - Summarize valid purchase order activity for active accounts and displays both the total order count and total purchase order amount.

\## Sample Output - Order Summary by Account



| Company Name           | Order Count | Total Order Amount |

|------------------------|-------------|-------------------:|

| Midwest Supply         | 4           | 18850.00           |

| Acme Manufacturing     | 3           | 8800.00            |

| Cornerstone Logistics  | 2           | 7900.00            |





\## How to Run



1\. Open SQL Server Management Studio (SSMS).

2\. Create a new query window.

3\. Execute the script.

4\. Review the generated Results.



\## Notes



This example was created as a demonstration project and does not contain proprietary database objects, schemas, or business logic from previous employers.

\*

