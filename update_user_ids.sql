-- Update existing students
UPDATE users 
SET email = REPLACE(email, '@campus.edu', '.stu@campus.edu'), 
    user_code = REPLACE(user_code, 'STU-', 'CUS-') 
WHERE role_id = 1 AND email NOT LIKE '%.stu@campus.edu';

-- Update existing organizers
UPDATE users 
SET email = REPLACE(email, '@campus.edu', '.org@campus.edu'), 
    user_code = REPLACE(user_code, 'ORG-', 'CUO-') 
WHERE role_id = 2 AND email NOT LIKE '%.org@campus.edu';

-- Update existing admins
UPDATE users 
SET email = REPLACE(email, '@campus.edu', '.adm@campus.edu'), 
    user_code = REPLACE(user_code, 'ADM-', 'CUA-') 
WHERE role_id = 3 AND email NOT LIKE '%.adm@campus.edu';

-- Create a demo Faculty user if one doesn't exist
INSERT INTO users (user_code, full_name, email, password_hash, role_id, is_active)
SELECT 'CUF-2026-9999', 'Dr. Sarah Connor', 'sarah.connor.fac@campus.edu', 'demo_hash_4', 2, true
WHERE NOT EXISTS (
    SELECT 1 FROM users WHERE email = 'sarah.connor.fac@campus.edu'
);
