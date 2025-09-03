create database Banking_Transaction_Analysis;
Use Banking_Transaction_Analysis;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Gender CHAR(1),
    Age INT,
    City VARCHAR(100)
);

CREATE TABLE Accounts (
    AccountID INT PRIMARY KEY,
    CustomerID INT,
    AccountType VARCHAR(50),
    Balance DECIMAL(10, 2),
    Branch VARCHAR(100),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE Transactions (
    TransactionID INT PRIMARY KEY,
    AccountID INT,
    Date DATE,
    Amount DECIMAL(10, 2),
    Type VARCHAR(10),  -- 'Credit' or 'Debit'
    Description VARCHAR(255),
    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID)
);

INSERT INTO Customers VALUES
(1, 'Arun Kumar', 'M', 34, 'Chennai'),
(2, 'Divya Sharma', 'F', 28, 'Delhi'),
(3, 'Ravi Teja', 'M', 45, 'Hyderabad'),
(4, 'Neha Singh', 'F', 32, 'Mumbai'),
(5, 'Kiran Reddy', 'M', 38, 'Bangalore'),
(6, 'Aarti Nair', 'F', 26, 'Kochi'),
(7, 'Ramesh Iyer', 'M', 52, 'Chennai'),
(8, 'Sneha Patil', 'F', 30, 'Pune'),
(9, 'Sourav Das', 'M', 29, 'Kolkata'),
(10,'Megha Jain', 'F', 36, 'Ahmedabad');

INSERT INTO Accounts VALUES
(101, 1, 'Savings', 25000, 'T.Nagar'),
(102, 2, 'Savings', 45000, 'Connaught'),
(103, 3, 'Current', 98000, 'Banjara Hills'),
(104, 4, 'Savings', 23000, 'Andheri'),
(105, 5, 'Current', 125000, 'Koramangala'),
(106, 6, 'Savings', 17500, 'MG Road'),
(107, 7, 'Savings', 62000, 'T.Nagar'),
(108, 8, 'Current', 87000, 'Shivaji Nagar'),
(109, 9, 'Savings', 32000, 'Salt Lake'),
(110,10, 'Savings', 39000, 'Navrangpura'),
(111, 3, 'Savings', 28000, 'Banjara Hills'),
(112, 5, 'Savings', 33000, 'Koramangala'),
(113, 1, 'Current', 71000, 'T.Nagar'),
(114, 2, 'Current', 56000, 'Connaught'),
(115, 4, 'Current', 43000, 'Andheri');

INSERT INTO Transactions VALUES
(1001, 101, '2025-07-01', 5000, 'Debit', 'ATM Withdrawal'),
(1002, 101, '2025-07-03', 10000, 'Credit', 'Salary'),
(1003, 102, '2025-07-02', 3000, 'Debit', 'Online Shopping'),
(1004, 103, '2025-07-01', 20000, 'Credit', 'Client Payment'),
(1005, 104, '2025-07-04', 1000, 'Debit', 'Recharge'),
(1006, 105, '2025-07-03', 15000, 'Debit', 'Travel Booking'),
(1007, 106, '2025-07-02', 4000, 'Credit', 'Gift'),
(1008, 107, '2025-07-01', 3000, 'Debit', 'Fuel'),
(1009, 108, '2025-07-04', 5000, 'Debit', 'Dining'),
(1010, 109, '2025-07-05', 7000, 'Credit', 'Cash Deposit'),
(1011, 110, '2025-07-03', 2000, 'Debit', 'Groceries'),
(1012, 111, '2025-07-04', 9000, 'Credit', 'Freelance'),
(1013, 112, '2025-07-01', 6000, 'Debit', 'Rent'),
(1014, 113, '2025-07-02', 12000, 'Credit', 'Bonus'),
(1015, 114, '2025-07-01', 5000, 'Debit', 'EMI Payment'),
(1016, 115, '2025-07-03', 3500, 'Credit', 'Refund'),
(1017, 101, '2025-07-06', 2500, 'Debit', 'Recharge'),
(1018, 102, '2025-07-07', 1500, 'Debit', 'Fastag'),
(1019, 103, '2025-07-07', 12000, 'Debit', 'Vendor Payment'),
(1020, 104, '2025-07-06', 4000, 'Credit', 'Interest'),
(1021, 105, '2025-07-05', 10000, 'Credit', 'Bonus'),
(1022, 106, '2025-07-06', 3000, 'Debit', 'ATM'),
(1023, 107, '2025-07-07', 7000, 'Credit', 'Deposit'),
(1024, 108, '2025-07-05', 2000, 'Debit', 'Cab'),
(1025, 109, '2025-07-06', 3500, 'Debit', 'Shopping');

select * from customers;
select * from accounts;
select * from transactions;

select city, count(name) from customers
group by city;

select sum(balance), Accounttype from accounts
group by accounttype;

select * from transactions
where amount > '10000';

select accountid,
sum(case when type = 'credit' then amount else 0 end) as total_credit,
sum(case when type = 'debit' then amount else 0 end) as total_debit
from transactions
group by accountid;

select name, accounttype, balance from customers as c
join accounts as a on c.customerid = a.customerid;

select accountid, branch, balance,
RANK() over (partition by branch order by balance desc) as total
from accounts;

select customerid, count(*) as customercount
from accounts
group by customerid
having count(*) > '1';

select accountid, max(date) as ld
from transactions
group by accountid;

select type, round(avg(amount), 2) from transactions
group by type;

select city, sum(balance) from customers as c
join accounts as a on c.customerid = a.customerid
group by city;

with credit_total as
(select accountid, sum(amount) as totalcredit
from transactions
where type = 'credit'
group by accountid)
select * from credit_total 
order by totalcredit desc
limit 3;

SELECT AccountID, Date, Type, Amount,
SUM(Amount) OVER (PARTITION BY AccountID ORDER BY Date) AS RunningTotal
FROM Transactions
ORDER BY AccountID, Date;

SELECT c.CustomerID, c.Name
FROM Customers c
WHERE EXISTS (
    SELECT 1
    FROM Accounts a
    JOIN Transactions t ON a.AccountID = t.AccountID
    WHERE a.CustomerID = c.CustomerID
      AND t.Type = 'Debit'
    GROUP BY a.CustomerID
    HAVING SUM(t.Amount) > 10000
);

CREATE VIEW CustomerTransactionSummary AS
SELECT c.CustomerID, c.Name,
       SUM(CASE WHEN t.Type = 'Credit' THEN t.Amount ELSE 0 END) AS TotalCredit,
       SUM(CASE WHEN t.Type = 'Debit' THEN t.Amount ELSE 0 END) AS TotalDebit
FROM Customers c
JOIN Accounts a ON c.CustomerID = a.CustomerID
JOIN Transactions t ON a.AccountID = t.AccountID
GROUP BY c.CustomerID, c.Name;

WITH RankedTxns AS (
    SELECT c.CustomerID, c.Name, t.TransactionID, t.Date, t.Amount,
           ROW_NUMBER() OVER (PARTITION BY c.CustomerID ORDER BY t.Date DESC) AS rn
    FROM Customers c
    JOIN Accounts a ON c.CustomerID = a.CustomerID
    JOIN Transactions t ON a.AccountID = t.AccountID
)
SELECT CustomerID, Name, TransactionID, Date, Amount
FROM RankedTxns
WHERE rn = 1;

