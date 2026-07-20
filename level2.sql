-- Create Table
-- Performance_SubFactor
CREATE TABLE Performance_SubFactor (
    SubFactor_ID VARCHAR(5) PRIMARY KEY,
    Category_ID VARCHAR(5),
    SubFactor_Name VARCHAR(100),
    Weight_Percentage INT,
    Score DECIMAL(4,1)
);

-- Insert Values
-- Performance_SubFactor
INSERT INTO Performance_SubFactor
(SubFactor_ID, Category_ID, SubFactor_Name, Weight_Percentage, Score)
VALUES
('P1','C1','Largest Contentful Paint (LCP)',25,87.9),
('P2','C1','Total Blocking Time (TBT)',30,75.3),
('P3','C1','Cumulative Layout Shift (CLS)',25,84.7),
('P4','C1','First Contentful Paint (FCP)',10,85.7),
('P5','C1','Speed Index',10,80.8);


-- Queries
Display all records
SELECT * FROM Performance_SubFactor;

-- Find the highest score
SELECT *
FROM Performance_SubFactor
ORDER BY Score DESC
LIMIT 1;


-- Create Table
-- Accessibility_SubFactor
CREATE TABLE Accessibility_SubFactor (
    SubFactor_ID VARCHAR(5) PRIMARY KEY,
    Category_ID VARCHAR(5),
    SubFactor_Name VARCHAR(100),
    Weight_Percentage INT,
    Score DECIMAL(4,1)
);

-- Insert Values
INSERT INTO Accessibility_SubFactor
(SubFactor_ID, Category_ID, SubFactor_Name, Weight_Percentage, Score)
VALUES
('A1','C2','Color Contrast',20,87.0),
('A2','C2','Image Alt Text',20,82.0),
('A3','C2','Form Labels',15,89.0),
('A4','C2','Keyboard Navigation',15,85.0),
('A5','C2','ARIA Attributes',15,80.0),
('A6','C2','Heading Structure',15,91.0);

-- Queries
-- Display all records
SELECT * FROM Accessibility_SubFactor;

-- Display sub-factors with score greater than 85
SELECT *
FROM Accessibility_SubFactor
WHERE Score > 85;

-- Create Table
-- BestPractices_SubFactor
CREATE TABLE BestPractices_SubFactor (
    SubFactor_ID VARCHAR(5) PRIMARY KEY,
    Category_ID VARCHAR(5),
    SubFactor_Name VARCHAR(100),
    Weight_Percentage INT,
    Score DECIMAL(5,1)
);

Insert Values
INSERT INTO BestPractices_SubFactor
(SubFactor_ID, Category_ID, SubFactor_Name, Weight_Percentage, Score)
VALUES
('B1','C3','HTTPS Security',25,100.0),
('B2','C3','JavaScript Errors',20,83.0),
('B3','C3','Console Errors',15,79.0),
('B4','C3','Deprecated APIs',15,90.0),
('B5','C3','Third-Party Libraries',15,85.0),
('B6','C3','Image Optimization',10,78.0);

-- Queries
-- Update a score
UPDATE BestPractices_SubFactor
SET Score = 82
WHERE SubFactor_ID = 'B3';


-- Delete a record
DELETE FROM BestPractices_SubFactor
WHERE SubFactor_ID = 'B6';

-- Create Table
-- SEO_SubFactor
CREATE TABLE SEO_SubFactor (
    SubFactor_ID VARCHAR(5) PRIMARY KEY,
    Category_ID VARCHAR(5),
    SubFactor_Name VARCHAR(100),
    Weight_Percentage INT,
    Score DECIMAL(5,1)
);

-- Insert Values
INSERT INTO SEO_SubFactor
(SubFactor_ID, Category_ID, SubFactor_Name, Weight_Percentage, Score)
VALUES
('S1','C4','Meta Title',25,98.0),
('S2','C4','Meta Description',20,90.0),
('S3','C4','Heading Structure',20,96.0),
('S4','C4','Robots.txt',15,100.0),
('S5','C4','Sitemap.xml',10,100.0),
('S6','C4','Mobile Friendliness',10,95.0);

-- Queries
-- Display all records
SELECT * FROM SEO_SubFactor;

-- Count total sub-factors
SELECT COUNT(*) AS Total_SubFactors
FROM SEO_SubFactor;
