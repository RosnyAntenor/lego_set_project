
-- I want to spend this time looking through this lego set, mostly for practicing building, 
-- but I also wanted to try making on of those simple filters on Power BI to check what
-- someone's prefered lego set could be based on the given factors 

-- I'll use this to check between changes and such
SELECT *
FROM lego_sets;


-- Don't know why set_id is named wrong, but whatever, I fixed it
ALTER TABLE lego_sets 
RENAME COLUMN ï»¿set_id TO set_id;


-- Checking for duplicates, there were none, I'll likely recheck this as more changes are made
WITH duplicates AS
(
SELECT 
	*,
    ROW_NUMBER() OVER(PARTITION BY set_id, `name`, `year`, theme, subtheme) AS appearance
FROM lego_sets
)
SELECT *
FROM duplicates
WHERE appearance > 1
;

-- Checking for errors by going through each distinct set_id, year, theme, and category
SELECT DISTINCT set_id
FROM lego_sets;

SELECT DISTINCT year
FROM lego_sets
WHERE year - 1 not in 
	(SELECT DISTINCT year
	FROM lego_sets) -- This was to check whether every consecutive year was there as well
;

SELECT DISTINCT theme 
FROM lego_sets
ORDER BY theme; 
-- There are multiple "Dinos", however there is a notiable distinction as according to google, the 'Dino 2010' brand is a European version of the American 'Dino Attack' brand that has reduced violent content

-- To see the Dino example mentioned, I won't be changing it, since it does seem there is a difference
SELECT *
FROM lego_sets
WHERE theme LIKE "%dino%"
ORDER BY theme;

SELECT DISTINCT category
FROM lego_sets;


-- Making a new table to export with the columns I want, since I've checked what I wanted to, 
-- and will now be making the few changes that I want to make for the visual
CREATE TABLE lego_sets_data AS 
SELECT * FROM lego_sets;

-- For reference
SELECT *
FROM lego_sets_data;

-- I don't know how to incorporate photos into PowerBI, and it seems a bit much to do so, so I am removing the photo URLs
ALTER TABLE lego_sets_data
DROP bricksetURL, 
DROP thumbnailURL,
DROP imageURL;


-- I exported lego_sets_data








