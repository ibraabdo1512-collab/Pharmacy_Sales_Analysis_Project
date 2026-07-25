-- ==========================================================
-- Section 1: General Statistics
-- Provides an overview of the pharmacy database,
-- including counts of core entities and key business metrics.
-- ==========================================================
USE Pharmacy_Project;
GO

SELECT COUNT(*) AS Total_Doctors
FROM Doctor;
SELECT COUNT(*) AS Total_Customers
FROM Customer;
SELECT COUNT(*) AS Total_Manufacturers
FROM Manufacturer;
SELECT COUNT(*) AS Total_Medicines
FROM Medicine;
SELECT COUNT(*) AS Total_Prescriptions
FROM Prescription;
SELECT COUNT(*) AS Total_Prescription_Details
FROM Prescription_Details;


SELECT COUNT(DISTINCT Final_Category) AS Total_Categories
FROM Medicine;
SELECT
    COUNT(DISTINCT Payment_Type) AS Payment_Methods
FROM Prescription;

SELECT ROUND(AVG(1.0 * Medicine_Count), 2)
 AS Avg_Medicines_Per_Prescription
FROM
(
SELECT
        Prescription_ID,
        COUNT(*) AS Medicine_Count
    FROM Prescription_Details
    GROUP BY Prescription_ID
) AS T; 
SELECT ROUND(SUM(Selling_Price),2) AS Total_Sales
FROM Prescription_Details;

SELECT MAX(Selling_Price) AS Highest_Selling_Price
FROM Prescription_Details;

SELECT ROUND(AVG(Selling_Price),2) AS Average_Selling_Price
FROM Prescription_Details;

SELECT COUNT(*) AS AI0618_Outlier_Count
FROM Prescription_Details
WHERE Medication_ID = 'AI-0618';

SELECT ROUND(SUM(Selling_Price),2)
AS Total_Sales_Without_Outliers
FROM Prescription_Details
WHERE Medication_ID <> 'AI-0618';

SELECT 
    ROUND(AVG(Selling_Price), 2) AS Average_Selling_Price_Without_Outliers
FROM Prescription_Details
WHERE Medication_ID <> 'AI-0618';
--Latest Prescription Date
SELECT
MAX(Date)
AS Latest_Prescription_Date
FROM Prescription;

-- ==========================================================
-- Section 2: Business Analysis
-- This section analyzes pharmacy performance using
-- medicine sales, customers, doctors, manufacturers,
-- payment methods, and compounding activities
-- to generate meaningful business insights.
-- ==========================================================
-- Medicine Analysis
-- ==========================================================
-- 1- Top 10 Best-Selling Medicines (By Quantity)
SELECT TOP 10
    M.Medicine_Name,
    SUM(PD.Quantity) AS Total_Quantity_Sold
FROM Prescription_Details AS PD
JOIN Medicine AS M
    ON PD.Medication_ID = M.Medication_ID
GROUP BY M.Medicine_Name
ORDER BY Total_Quantity_Sold DESC;
-- 2- Top 10 Medicines by Revenue
SELECT TOP 10
    M.Medicine_Name,
    ROUND(SUM(PD.Selling_Price),2) AS Total_Revenue
FROM Prescription_Details AS PD
JOIN Medicine AS M
    ON PD.Medication_ID = M.Medication_ID
GROUP BY M.Medicine_Name
ORDER BY Total_Revenue DESC;
-- 3- Top Categories by Quantity Sold
SELECT
    M.Final_Category,
    SUM(PD.Quantity) AS Total_Quantity_Sold
FROM Prescription_Details AS PD
JOIN Medicine AS M
    ON PD.Medication_ID = M.Medication_ID
GROUP BY M.Final_Category
ORDER BY Total_Quantity_Sold DESC;
-- 4- Top Categories by Revenue
SELECT
    M.Final_Category,
    ROUND(SUM(PD.Selling_Price),2) AS Total_Revenue
FROM Prescription_Details AS PD
JOIN Medicine AS M
    ON PD.Medication_ID = M.Medication_ID
GROUP BY M.Final_Category
ORDER BY Total_Revenue DESC;
-- 5- Average Selling Price per Medicine
SELECT
    M.Medicine_Name,
    ROUND(AVG(PD.Selling_Price),2) AS Average_Selling_Price
FROM Prescription_Details AS PD
JOIN Medicine AS M
    ON PD.Medication_ID = M.Medication_ID
GROUP BY M.Medicine_Name
ORDER BY Average_Selling_Price DESC;
-- ==========================================================
-- Customer Analysis
-- ==========================================================
-- 1- Top Customers by Number of Prescriptions
SELECT TOP 10
    C.Customer_ID,
    COUNT(P.Prescription_ID) AS Total_Prescriptions
FROM Customer AS C
JOIN Prescription AS P
    ON C.Customer_ID = P.Customer_ID
GROUP BY C.Customer_ID
ORDER BY Total_Prescriptions DESC;
-- 2- Top Customers by Total Spending
SELECT TOP 10
    P.Customer_ID,
    ROUND(SUM(PD.Selling_Price),2) AS Total_Spending
FROM Prescription AS P
JOIN Prescription_Details AS PD
    ON P.Prescription_ID = PD.Prescription_ID
GROUP BY P.Customer_ID
ORDER BY Total_Spending DESC;
-- 3- Average Spending Per Customer
SELECT
    P.Customer_ID,
    ROUND(AVG(PD.Selling_Price),2) AS Average_Spending
FROM Prescription AS P
JOIN Prescription_Details AS PD
    ON P.Prescription_ID = PD.Prescription_ID
GROUP BY P.Customer_ID
ORDER BY Average_Spending DESC;
-- ==========================================================
-- Doctor Analysis
-- This section analyzes doctors' performance based on
-- the number of prescriptions, total revenue generated,
-- and average revenue per prescription.
-- ==========================================================
-- 1- Top 10 Doctors by Number of Prescriptions
SELECT TOP 10
    D.Doctor_ID,
    COUNT(P.Prescription_ID) AS Total_Prescriptions
FROM Doctor AS D
JOIN Prescription AS P
    ON D.Doctor_ID = P.Doctor_ID
GROUP BY D.Doctor_ID
ORDER BY Total_Prescriptions DESC;
-- 2- Top 10 Doctors by Revenue
SELECT TOP 10
    P.Doctor_ID,
    ROUND(SUM(PD.Selling_Price),2) AS Total_Revenue
FROM Prescription AS P
JOIN Prescription_Details AS PD
    ON P.Prescription_ID = PD.Prescription_ID
GROUP BY P.Doctor_ID
ORDER BY Total_Revenue DESC;
-- 3- Average Revenue Per Prescription for Each Doctor
SELECT
    P.Doctor_ID,
    ROUND(AVG(PD.Selling_Price),2) AS Average_Revenue_Per_Prescription
FROM Prescription AS P
JOIN Prescription_Details AS PD
    ON P.Prescription_ID = PD.Prescription_ID
GROUP BY P.Doctor_ID
ORDER BY Average_Revenue_Per_Prescription DESC;

-- ==========================================================
-- Manufacturer Analysis
-- This section analyzes manufacturers' performance based on
-- the number of medicines, total sales, and total quantity sold.
-- ==========================================================
-- 1- Top 10 Manufacturers by Revenue
SELECT TOP 10
    MF.Manufacturer_ID,
    ROUND(SUM(PD.Selling_Price),2) AS Total_Revenue
FROM Prescription_Details AS PD
JOIN Medicine AS M
    ON PD.Medication_ID = M.Medication_ID
JOIN Manufacturer AS MF
    ON M.Manufacturer_ID = MF.Manufacturer_ID
GROUP BY MF.Manufacturer_ID
ORDER BY Total_Revenue DESC;
-- 2- Top 10 Manufacturers by Quantity Sold
SELECT TOP 10
    MF.Manufacturer_ID,
    SUM(PD.Quantity) AS Total_Quantity_Sold
FROM Prescription_Details AS PD
JOIN Medicine AS M
    ON PD.Medication_ID = M.Medication_ID
JOIN Manufacturer AS MF
    ON M.Manufacturer_ID = MF.Manufacturer_ID
GROUP BY MF.Manufacturer_ID
ORDER BY Total_Quantity_Sold DESC;
-- 3- Number of Medicines for Each Manufacturer
SELECT
    MF.Manufacturer_ID,
    COUNT(M.Medication_ID) AS Total_Medicines
FROM Manufacturer AS MF
JOIN Medicine AS M
    ON MF.Manufacturer_ID = M.Manufacturer_ID
GROUP BY MF.Manufacturer_ID
ORDER BY Total_Medicines DESC;

-- ==========================================================
-- Payment Analysis
-- This section analyzes payment methods by examining
-- the number of prescriptions and total revenue
-- generated by each payment type.
-- ==========================================================
-- 1- Number of Prescriptions by Payment Method
SELECT
    Payment_Type,
    COUNT(*) AS Total_Prescriptions
FROM Prescription
GROUP BY Payment_Type
ORDER BY Total_Prescriptions DESC;
-- 2- Revenue by Payment Method
SELECT
    P.Payment_Type,
    ROUND(SUM(PD.Selling_Price),2) AS Total_Revenue
FROM Prescription AS P
JOIN Prescription_Details AS PD
ON P.Prescription_ID = PD.Prescription_ID
GROUP BY P.Payment_Type
ORDER BY Total_Revenue DESC;

-- ==========================================================
-- Compounding Analysis
-- This section analyzes compounded and non-compounded
-- prescriptions based on prescription count
-- and total revenue.
-- ==========================================================
-- 1- Number of Prescriptions by Compounding Status
SELECT
    Compounding_Status,
    COUNT(*) AS Total_Prescriptions
FROM Prescription
GROUP BY Compounding_Status
ORDER BY Total_Prescriptions DESC;
-- 2- Revenue by Compounding Status
SELECT
    P.Compounding_Status,
    ROUND(SUM(PD.Selling_Price),2) AS Total_Revenue
FROM Prescription AS P
JOIN Prescription_Details AS PD
ON P.Prescription_ID = PD.Prescription_ID
GROUP BY P.Compounding_Status
ORDER BY Total_Revenue DESC;
