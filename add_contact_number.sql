-- Add contact_number to participants table
ALTER TABLE participants ADD COLUMN IF NOT EXISTS contact_number VARCHAR(15);
