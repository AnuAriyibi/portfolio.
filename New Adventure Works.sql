CREATE DATABASE AdventureWorks;

SELECT * FROM person_person;

CREATE TABLE JOIN_TABLE1(
E_ID INT,
E_NAME VARCHAR(50),
D_ID INT
);

CREATE TABLE JOIN_TABLE2(
D_ID INT,
D_NAME VARCHAR(50),
H_O_D VARCHAR(50)
);

INSERT INTO JOIN_TABLE1 VALUES
(1001, 'Thywill', 1),
(1002, 'Precious', 2),
(1003, 'Victory', 3),
(1004, 'Emmanuel', 4),
(1005, 'Gboyega', 5);

INSERT INTO JOIN_TABLE2 VALUES
(1, 'Finance', 'Prof. Mmesoma'),
(2, 'HR', 'Dr. Adewale'),
(3, 'IT', 'Dr. Aminat'),
(6, 'Academics', 'Dr. Khadijah'),
(7, 'Fishery', 'Mr. Ajibade'),
(8, 'Geology', 'Mrs. Anuoluwa');

SELECT * FROM JOIN_TABLE1;
SELECT * FROM JOIN_TABLE2;

-- INNER JOIN
SELECT JT1.E_ID, JT1.E_NAME, JT2.D_NAME
FROM JOIN_TABLE1 AS JT1
INNER JOIN JOIN_TABLE2 AS JT2
ON JT2.D_ID = JT1.D_ID;

-- LEFT JOIN
SELECT *
FROM JOIN_TABLE1 AS JT1
LEFT JOIN JOIN_TABLE2 AS JT2
ON JT2.D_ID = JT1.D_ID;

-- RIGHT JOIN
SELECT *
FROM JOIN_TABLE1 AS JT1
RIGHT JOIN JOIN_TABLE2 AS JT2
ON JT2.D_ID = JT1.D_ID;

-- FULL JOIN (only works on MSSQL so we use union which removes duplicates)
SELECT *
FROM JOIN_TABLE1 AS JT1
LEFT JOIN JOIN_TABLE2 AS JT2
ON JT2.D_ID = JT1.D_ID

UNION

SELECT *
FROM JOIN_TABLE1 AS JT1
RIGHT JOIN JOIN_TABLE2 AS JT2
ON JT2.D_ID = JT1.D_ID;

SELECT * FROM Person_Person;
SELECT * FROM person_emailaddress;

SELECT PP.FirstName, PP.LastName, PE.EmailAddress
FROM Person_Person AS PP
INNER JOIN person_emailaddress AS PE
ON PP.BusinessEntityID = PE.BusinessEntityID;

-- Retrieve the total sales amount for each customer who has placed orders, filtering those with total sales greater than $10,000.
SELECT * FROM Sales_Customer;
SELECT * FROM sales_salesorderheader;

SELECT *
FROM Sales_Customer SC
JOIN sales_salesorderheader SOH
ON SC.CustomerID = SOH.CustomerID;

SELECT SC.CustomerID, SUM(TotalDue) AS Total_Sales
FROM Sales_Customer SC
JOIN sales_salesorderheader SOH
ON SC.CustomerID = SOH.CustomerID
GROUP BY SC.CustomerID;

SELECT * FROM Person_Person;

SELECT SC.CustomerID, PP.FirstName, PP.LastName, CONCAT(PP.FirstName, " ", PP.LastName) AS FullName , ROUND(SUM(TotalDue),0) AS Total_Sales
FROM Sales_Customer SC
JOIN sales_salesorderheader SOH
ON SC.CustomerID = SOH.CustomerID
JOIN Person_Person PP
ON SC.PersonID = PP.BusinessEntityID
GROUP BY SC.CustomerID, PP.FirstName, PP.LastName
ORDER BY Total_Sales DESC;

SELECT HE.BusinessEntityID, HE.MaritalStatus, PP.FirstName, PP.LastName, HE.Gender
FROM humanresources_employee AS HE
JOIN person_person AS PP
ON HE.BusinessEntityID = PP.BusinessEntityID
WHERE MaritalStatus = 'S';

SELECT HE.Gender, COUNT(HE.Gender) AS Gender_count
FROM humanresources_employee AS HE
JOIN person_person AS PP
ON HE.BusinessEntityID = PP.BusinessEntityID
WHERE MaritalStatus = 'S'
GROUP BY HE.Gender;

-- Retrieve all customerID, names and their total sales including customers who haven't placed any orders
SELECT * FROM Person_Person;
SELECT * FROM sales_customer;


SELECT SC.CustomerID, PP.FirstName, PP.LastName, ROUND(SUM(TotalDue),0) AS Total_Sales
FROM Sales_Customer SC
LEFT JOIN sales_salesorderheader SOH
ON SC.CustomerID = SOH.CustomerID
LEFT JOIN Person_Person PP
ON SC.PersonID = PP.BusinessEntityID
GROUP BY SC.CustomerID, PP.FirstName, PP.LastName;
-- HAVING SUM(TotalDue) IS NULL;

-- You are working in the HR department and need to retrieve a list of all employees' full names (which should combine the first name, last name,
-- and middle name with a space between the names and a full stop before the middle name), email addresses, and phone numbers

SELECT * FROM Person_Person; -- BusinessEntityID
SELECT * FROM person_emailaddress; -- BusinessEntityID
SELECT * FROM person_personphone; -- BusinessEntityID

-- FULL JOIN 
SELECT CONCAT(PP.FirstName, " ", PP.LastName, " .", PP.MiddleName ) AS FullName, EmailAddress, PhoneNumber
FROM person_person AS PP
LEFT JOIN person_emailaddress AS PE
ON PP.BusinessEntityID = PE.BusinessEntityID
RIGHT JOIN person_personphone AS PPP
ON PP.BusinessEntityID = PPP.BusinessEntityID
WHERE PE.EmailAddress IS NULL;

SELECT CONCAT (PP.FirstName, " ", PP.LastName, " .", COALESCE (PP.MiddleName,"")) AS FullName, EmailAddress, PhoneNumber
FROM Person_Person AS PP
INNER JOIN person_emailaddress AS PE
ON PP.BusinessEntityID = PE.BusinessEntityID
INNER JOIN person_personphone AS PPP
ON PP.BusinessEntityID = PPP.BusinessEntityID
WHERE PP.Persontype = "EM";

-- OR

SELECT PP.BusinessEntityID, CONCAT_WS (' ', PP.FirstName, PP.MiddleName, PP.LastName) AS FullName, EmailAddress, PhoneNumber
FROM Person_Person AS PP
INNER JOIN person_emailaddress AS PE
ON PP.BusinessEntityID = PE.BusinessEntityID
INNER JOIN person_personphone AS PPP
ON PP.BusinessEntityID = PPP.BusinessEntityID
WHERE PP.Persontype = "EM";

-- Retrieve the first and last names of employeees, their job titles, and the name of the department they work in.
SELECT * FROM humanresources_employee;
SELECT * FROM person_person;
SELECT * FROM humanresources_department;
SELECT * FROM humanresources_employeedepartmenthistory;

SELECT PP.FirstName, PP.MiddleName, PP.LastName, HE.JobTitle, HD.Name AS Dept_Name, HE.HireDate, Month(HE.HireDate), Monthname(HE.HireDate)
FROM humanresources_employee AS HE
JOIN person_person AS PP
ON HE.BusinessEntityID = PP.BusinessEntityID
JOIN humanresources_employeedepartmenthistory AS HED
ON HED.BusinessEntityID = HE.BusinessEntityID
JOIN humanresources_department AS HD
ON HED.DepartmentID = HD.DepartmentID
WHERE Year(HE.HireDate) = 2010 AND Month(HE.HireDate) = 3;

