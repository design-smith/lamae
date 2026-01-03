-- Migration: Update user_type to support multiple types (customer, business, or both)
-- This allows users to be both customer and business

-- Step 1: First, update all existing rows to valid values BEFORE changing the constraint
-- Update 'pending' users to 'customer' (default)
UPDATE users 
SET user_type = 'customer' 
WHERE user_type = 'pending' OR user_type IS NULL;

-- Update any invalid values to 'customer' as default
UPDATE users 
SET user_type = 'customer' 
WHERE user_type NOT IN ('customer', 'business', 'customer,business', 'business,customer');

-- Step 2: Now drop the old constraint
ALTER TABLE users 
DROP CONSTRAINT IF EXISTS users_user_type_check;

-- Step 3: Add the new constraint that allows comma-separated values
ALTER TABLE users
ADD CONSTRAINT users_user_type_check 
CHECK (
  user_type = 'customer' OR 
  user_type = 'business' OR 
  user_type = 'customer,business' OR
  user_type = 'business,customer'
);

-- Step 4: Increase VARCHAR length to accommodate 'customer,business' (18 characters)
-- 'customer,business' = 18 chars, so we need at least 20, but let's make it 50 to be safe
ALTER TABLE users 
ALTER COLUMN user_type TYPE VARCHAR(50);

-- Verify: Check what user_type values exist (for debugging)
-- SELECT DISTINCT user_type FROM users;

