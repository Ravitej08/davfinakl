-- Add is_intercollege flag to events table to support public registration links
ALTER TABLE events ADD COLUMN IF NOT EXISTS is_intercollege BOOLEAN DEFAULT false;

-- Add external participant details
ALTER TABLE participants ADD COLUMN IF NOT EXISTS email VARCHAR(150);
ALTER TABLE participants ADD COLUMN IF NOT EXISTS college_name VARCHAR(255);
ALTER TABLE participants ADD COLUMN IF NOT EXISTS external_department VARCHAR(150);
