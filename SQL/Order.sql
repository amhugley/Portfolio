--Create tables
CREATE TABLE Accounts
(
    AccountId INT PRIMARY KEY,
    CompanyName NVARCHAR(100) NOT NULL,
    IsActive BIT NOT NULL
);

CREATE TABLE PurchaseOrders (
    PoId INT PRIMARY KEY,
    AccountId INT NOT NULL FOREIGN KEY REFERENCES Accounts(AccountId),
    SubmittedUtc DATETIME2 NOT NULL,
    OrderStatus NVARCHAR(20) NOT NULL, -- 'Draft', 'Approved', 'Fulfilled', 'Voided'
    Amount DECIMAL(12, 2) NOT NULL
);

--Add Seed data
INSERT INTO Accounts
(
    AccountId,
    CompanyName,
    IsActive
)
VALUES
(1, 'Acme Manufacturing', 1),
(2, 'Midwest Supply', 1),
(3, 'Cornerstone Logistics', 1),
(4, 'Legacy Retail', 0);


INSERT INTO PurchaseOrders
(
    PoId,
    AccountId,
    SubmittedUtc,
    OrderStatus,
    Amount
)
VALUES

-- Acme Manufacturing
(1001, 1, '2026-01-05 08:15:00', 'Approved', 1500.00),
(1002, 1, '2026-02-10 09:30:00', 'Fulfilled', 2300.00),
(1003, 1, '2026-03-15 10:45:00', 'Draft', 5000.00),

-- Midwest Supply
(2001, 2, '2026-01-12 11:00:00', 'Approved', 750.00),
(2002, 2, '2026-03-20 13:30:00', 'Approved', 4200.00),
(2003, 2, '2026-04-01 08:00:00', 'Fulfilled', 3900.00),
(2004, 2, '2026-04-15 14:15:00', 'Voided', 10000.00),

-- Cornerstone Logistics
(3001, 3, '2026-02-22 09:20:00', 'Approved', 1800.00),
(3002, 3, '2026-05-10 11:45:00', 'Fulfilled', 6100.00),

-- Inactive Account
(4001, 4, '2026-03-01 15:00:00', 'Approved', 9000.00),
(4002, 4, '2026-04-01 10:30:00', 'Fulfilled', 12000.00);

--SELECT The top 10 most recent orders by submitted date.
SELECT TOP 10 a.CompanyName,
    p.PoId,
    p.SubmittedUtc,
    p.OrderStatus,
    p.Amount
FROM Accounts a
INNER JOIN PurchaseOrders p ON a.AccountId = p.AccountId
ORDER BY p.SubmittedUtc desc


--For every active account, show the most recent valid purchase order and how many valid purchase orders the account has.
;WITH RankedValidOrders AS (
    SELECT
        a.AccountId,
        a.CompanyName,
        po.PoId,
        po.SubmittedUtc,
        po.Amount,
        COUNT(*) OVER (PARTITION BY po.AccountId) AS TotalValidOrders,
        ROW_NUMBER() OVER (
            PARTITION BY po.AccountId
            ORDER BY po.SubmittedUtc DESC, po.PoId DESC
        ) AS OrderRank
    FROM Accounts AS a
    INNER JOIN PurchaseOrders AS po
        ON po.AccountId = a.AccountId
    WHERE a.IsActive = 1
      AND po.OrderStatus NOT IN ('Draft', 'Voided')
)
SELECT
    AccountId,
    CompanyName,
    PoId,
    SubmittedUtc,
    Amount,
    TotalValidOrders
FROM RankedValidOrders
WHERE OrderRank = 1
ORDER BY Amount DESC, AccountId ASC;

-- Total purchase order amount by account
SELECT
    a.CompanyName,
    COUNT(*) AS OrderCount,
    SUM(po.Amount) AS TotalOrderAmount
FROM Accounts a
INNER JOIN PurchaseOrders po
    ON a.AccountId = po.AccountId
WHERE a.IsActive = 1
GROUP BY a.CompanyName
ORDER BY TotalOrderAmount DESC;

--Cleanup tables.
DROP TABLE PurchaseOrders;
DROP TABLE Accounts;