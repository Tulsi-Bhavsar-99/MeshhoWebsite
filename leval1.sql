-- Create Table
CREATE TABLE Website_Score (
    Category_ID VARCHAR(5) PRIMARY KEY,
    Category VARCHAR(50),
    Weight_Percentage INT,
    Score DECIMAL(4,1),
    Status VARCHAR(20)
);

-- Insert Values
INSERT INTO Website_Score
(Category_ID, Category, Weight_Percentage, Score, Status)
VALUES
('C1','Performance',25,82.6,'Good'),
('C2','Accessibility',25,85.6,'Good'),
('C3','Best Practices',25,89.3,'Good'),
('C4','SEO',25,95.9,'Excellent'),
('OVR','Overall Score',100,88.4,'Good');

-- Queries
-- Display all records
SELECT * FROM Website_Score;

-- Display only categories (excluding Overall Score)
SELECT *
FROM Website_Score
WHERE Category_ID <> 'OVR';