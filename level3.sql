-- Create Table
-- LCP_Detail_Factors
CREATE TABLE LCP_Detail_Factors (
    Factor_ID VARCHAR(10) PRIMARY KEY,
    SubFactor_ID VARCHAR(5),
    Factor_Name VARCHAR(100),
    Value DECIMAL(8,2),
    Unit VARCHAR(20),
    Type VARCHAR(20),
    Threshold DECIMAL(8,2),
    Score DECIMAL(5,1),
    Good_Range VARCHAR(30),
    Flag VARCHAR(20)
);

-- Insert Values
INSERT INTO LCP_Detail_Factors
(Factor_ID, SubFactor_ID, Factor_Name, Value, Unit, Type, Threshold, Score, Good_Range, Flag)
VALUES
('P1F1','P1','Time to First Byte',175,'ms','Lower',200,100.0,'<200 ms','OK'),
('P1F2','P1','HTML Download Time',140,'ms','Lower',300,100.0,'<300 ms','OK'),
('P1F3','P1','CSS Blocking Time',230,'ms','Lower',200,87.0,'<200 ms','Fix'),
('P1F4','P1','Largest Image Download',860,'ms','Lower',500,58.1,'<500 ms','Fix'),
('P1F5','P1','Largest Element Render',365,'ms','Lower',300,82.2,'<300 ms','Fix'),
('P1F6','P1','Font Loading Time',95,'ms','Lower',100,100.0,'<100 ms','OK');

Queries
Display only factors with Flag = 'OK'
SELECT *
FROM LCP_Detail_Factors
WHERE Flag='OK';

Count total factors
SELECT COUNT(*) AS Total_Factors
FROM LCP_Detail_Factors;


-- Create Table
-- TBT_Detail_Factors
CREATE TABLE TBT_Detail_Factors (
    Factor_ID VARCHAR(10) PRIMARY KEY,
    SubFactor_ID VARCHAR(5),
    Factor_Name VARCHAR(100),
    Value DECIMAL(8,2),
    Unit VARCHAR(20),
    Type VARCHAR(20),
    Threshold DECIMAL(8,2),
    Score DECIMAL(5,1),
    Good_Range VARCHAR(30),
    Flag VARCHAR(20)
);


-- Insert Values
INSERT INTO TBT_Detail_Factors
(Factor_ID, SubFactor_ID, Factor_Name, Value, Unit, Type, Threshold, Score, Good_Range, Flag)
VALUES
('P2F1','P2','JavaScript Execution Time',260,'ms','Lower',200,76.9,'<200 ms','Fix'),
('P2F2','P2','Long Tasks',5,'Count','Lower',0,50.0,'0 tasks','Fix'),
('P2F3','P2','Main Thread Blocking',225,'ms','Lower',200,88.9,'<200 ms','Fix'),
('P2F4','P2','Third-Party Script Time',165,'ms','Lower',100,60.6,'<100 ms','Fix'),
('P2F5','P2','DOM Processing Time',78,'ms','Lower',100,100.0,'<100 ms','OK');

-- Queries
-- Display all records
SELECT * FROM TBT_Detail_Factors;

-- Display factors with score below 80
SELECT Factor_Name, Score
FROM TBT_Detail_Factors
WHERE Score < 80;


-- Create Table
-- CLS_Detail_Factors
CREATE TABLE CLS_Detail_Factors (
    Factor_ID VARCHAR(10) PRIMARY KEY,
    SubFactor_ID VARCHAR(5),
    Factor_Name VARCHAR(100),
    Value DECIMAL(8,2),
    Unit VARCHAR(20),
    Type VARCHAR(20),
    Threshold DECIMAL(8,2),
    Score DECIMAL(5,1),
    Good_Range VARCHAR(30),
    Flag VARCHAR(20)
);


Insert Values
INSERT INTO CLS_Detail_Factors
(Factor_ID, SubFactor_ID, Factor_Name, Value, Unit, Type, Threshold, Score, Good_Range, Flag)
VALUES
('P3F1','P3','Unexpected Layout Shifts',0.09,'CLS','Lower',0.10,100.0,'<0.1 CLS','OK'),
('P3F2','P3','Image Dimension Attributes',91,'%','Higher',100,91.0,'>=100%','Fix'),
('P3F3','P3','Dynamic Content Stability',0.13,'CLS','Lower',0.10,76.9,'<0.1 CLS','Fix'),
('P3F4','P3','Web Font Stability',0.05,'CLS','Lower',0.10,100.0,'<0.1 CLS','OK'),
('P3F5','P3','Advertisement Layout Stability',0.18,'CLS','Lower',0.10,55.6,'<0.1 CLS','Fix');

-- Queries
-- Display only factors that need fixing
SELECT *
FROM CLS_Detail_Factors
WHERE Flag = 'Fix';

-- Count factors by Flag
SELECT Flag, COUNT(*) AS Total
FROM CLS_Detail_Factors
GROUP BY Flag;

-- Create Table
-- FCP_Detail_Factors
CREATE TABLE FCP_Detail_Factors (
    Factor_ID VARCHAR(10) PRIMARY KEY,
    SubFactor_ID VARCHAR(5),
    Factor_Name VARCHAR(100),
    Value DECIMAL(8,2),
    Unit VARCHAR(20),
    Type VARCHAR(20),
    Threshold DECIMAL(8,2),
    Score DECIMAL(5,1),
    Good_Range VARCHAR(30),
    Flag VARCHAR(20)
);

-- Insert Values
INSERT INTO FCP_Detail_Factors
(Factor_ID, SubFactor_ID, Factor_Name, Value, Unit, Type, Threshold, Score, Good_Range, Flag)
VALUES
('P4F1','P4','DNS Lookup Time',38,'ms','Lower',50,100.0,'<50 ms','OK'),
('P4F2','P4','Initial Server Response',215,'ms','Lower',200,93.0,'<200 ms','Fix'),
('P4F3','P4','Render Blocking Resources',4,'Count','Lower',2,50.0,'<2 resources','Fix'),
('P4F4','P4','CSS Rendering Time',175,'ms','Lower',150,85.7,'<150 ms','Fix'),
('P4F5','P4','First Paint Time',1.6,'sec','Lower',1.8,100.0,'<1.8 sec','OK');

-- Queries
-- Update a score
UPDATE FCP_Detail_Factors
SET Score = 95
WHERE Factor_ID = 'P4F2';

-- Count total factors
SELECT COUNT(*) AS Total_Factors
FROM FCP_Detail_Factors;

-- Create Table
-- SpeedIndex_Detail_Factors
CREATE TABLE SpeedIndex_Detail_Factors (
    Factor_ID VARCHAR(10) PRIMARY KEY,
    SubFactor_ID VARCHAR(5),
    Factor_Name VARCHAR(100),
    Value DECIMAL(8,2),
    Unit VARCHAR(20),
    Type VARCHAR(20),
    Threshold DECIMAL(8,2),
    Score DECIMAL(5,1),
    Good_Range VARCHAR(30),
    Flag VARCHAR(20)
);

-- Insert Values
INSERT INTO SpeedIndex_Detail_Factors
(Factor_ID, SubFactor_ID, Factor_Name, Value, Unit, Type, Threshold, Score, Good_Range, Flag)
VALUES
('P5F1','P5','Above-the-Fold Rendering',3.1,'sec','Lower',2.5,80.6,'<2.5 sec','Fix'),
('P5F2','P5','Hero Image Loading',2.1,'sec','Lower',1.5,71.4,'<1.5 sec','Fix'),
('P5F3','P5','Lazy Loading Efficiency',85,'%','Higher',100,85.0,'>=100%','Fix'),
('P5F4','P5','Visual Completion Time',3.8,'sec','Lower',3.0,78.9,'<3 sec','Fix'),
('P5F5','P5','Overall Speed Index',3.4,'sec','Lower',3.0,88.2,'<3 sec','Fix');

-- Queries
-- Count total factors
SELECT COUNT(*) AS Total_Factors
FROM SpeedIndex_Detail_Factors;

-- Display factor names in uppercase
SELECT UPPER(Factor_Name) AS Factor
FROM SpeedIndex_Detail_Factors;