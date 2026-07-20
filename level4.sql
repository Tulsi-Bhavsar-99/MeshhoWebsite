-- Create Table
-- Performance_Suggestions
CREATE TABLE Performance_Suggestions (
    Suggestion_ID VARCHAR(10) PRIMARY KEY,
    SubFactor_ID VARCHAR(5),
    Problem VARCHAR(255),
    Recommendation VARCHAR(255),
    Est_Score_Gain DECIMAL(4,1),
    Priority VARCHAR(20)
);


Insert Value
INSERT INTO Performance_Suggestions
(Suggestion_ID, SubFactor_ID, Problem, Recommendation, Est_Score_Gain, Priority)
VALUES
('SGP1','P1','Large listing thumbnails and banner creatives inflate LCP',
'Compress images and serve AVIF/WebP with responsive sizing',9.0,'High'),

('SGP2','P2','Ad-network and analytics scripts add heavy blocking JS',
'Defer non-critical third-party scripts and remove unused JavaScript',12.0,'High'),

('SGP3','P4','Render-blocking CSS delays First Contentful Paint',
'Inline critical CSS and defer remaining stylesheets',4.0,'Medium'),

('SGP4','P5','Above-the-fold and hero banner assets slow Speed Index',
'Preload hero image and lazy-load below-the-fold content',5.5,'Medium');

-- Queries
-- Update a recommendation
UPDATE Performance_Suggestions
SET Recommendation='Optimize images using AVIF/WebP and responsive image sizes'
WHERE Suggestion_ID='SGP1';


-- Delete a suggestion
DELETE FROM Performance_Suggestions
WHERE Suggestion_ID='SGP4';


-- Create Table
-- Accessibility_Suggestions
CREATE TABLE Accessibility_Suggestions (
    Suggestion_ID VARCHAR(10) PRIMARY KEY,
    SubFactor_ID VARCHAR(5),
    Problem VARCHAR(255),
    Recommendation VARCHAR(255),
    Est_Score_Gain DECIMAL(4,1),
    Priority VARCHAR(20)
);

Insert Values
INSERT INTO Accessibility_Suggestions
(Suggestion_ID, SubFactor_ID, Problem, Recommendation, Est_Score_Gain, Priority)
VALUES
('SGA1','A5','Custom filter/carousel widgets lack ARIA roles',
'Add appropriate ARIA roles and attributes to interactive components',4.5,'Medium'),

('SGA2','A2','Product thumbnails frequently missing descriptive alt text',
'Add meaningful alt attributes across catalog and category pages',5.0,'Medium'),

('SGA3','A4','Some category filters not fully keyboard-operable',
'Ensure all interactive elements are reachable via keyboard',3.8,'Low');

-- Update a recommendation
UPDATE Accessibility_Suggestions
SET Recommendation='Add meaningful ARIA roles, labels, and attributes to all interactive components'
WHERE Suggestion_ID='SGA1';


-- Delete a suggestion
DELETE FROM Accessibility_Suggestions
WHERE Suggestion_ID='SGA3';


-- Create Table
-- best_practices_suggestions
CREATE TABLE best_practices_suggestions (
    suggestion_id VARCHAR(10) PRIMARY KEY,
    sub_factor_id VARCHAR(10) NOT NULL,
    problem VARCHAR(255),
    recommendation VARCHAR(255),
    est_score_gain DECIMAL(5,2),
    priority VARCHAR(20)
);

Insert Values
INSERT INTO best_practices_suggestions
(suggestion_id, sub_factor_id, problem, recommendation, est_score_gain, priority)
VALUES
('SGB1','B6','Product images not consistently compressed',
'Serve modern formats and enforce a compression pipeline for uploads',3.5,'Medium'),

('SGB2','B3','Console warnings from third-party ad/tracking scripts',
'Audit and fix console errors; sandbox third-party scripts',3,'Low'),

('SGB3','B5','Some third-party libraries running outdated versions',
'Update to latest secure versions and remove unused libraries',2.5,'Low');


-- -- Queries
-- SELECT Suggestion_ID, Recommendation, Est_Score_Gain
FROM BestPractices_Suggestions
WHERE Est_Score_Gain > 3;

-- Count suggestions by priority
SELECT Priority, COUNT(*) AS Total
FROM BestPractices_Suggestions
GROUP BY Priority;


Create Table
SEO_Suggestions
CREATE TABLE SEO_Suggestions (
    Suggestion_ID VARCHAR(10) PRIMARY KEY,
    SubFactor_ID VARCHAR(5),
    Problem VARCHAR(255),
    Recommendation VARCHAR(255),
    Est_Score_Gain DECIMAL(4,1),
    Priority VARCHAR(20)
);


-- Insert Values
INSERT INTO SEO_Suggestions
(Suggestion_ID, SubFactor_ID, Problem, Recommendation, Est_Score_Gain, Priority)
VALUES
('SGS1','S2','Meta descriptions duplicated across similar product/category pages',
'Generate unique, keyword-relevant meta descriptions per page',1.8,'Low'),

('SGS2','S6','Some mobile tap targets (filters/buttons) closely spaced',
'Increase touch target size and spacing for mobile UI',1.4,'Low'),

('SGS3','S3','Structured data coverage incomplete for product pages',
'Add and validate Product, Breadcrumb, and Offer schema',2.0,'Low');

-- Queries
-- Display all suggestions
SELECT * FROM SEO_Suggestions;

-- Search recommendations containing the word "Product"
SELECT *
FROM SEO_Suggestions
WHERE Recommendation LIKE '%Product%';