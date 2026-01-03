-- StyleCity Full-Text Search Setup
-- Run this after 002_functions_and_triggers.sql

-- ============================================================================
-- FULL-TEXT SEARCH SETUP
-- ============================================================================

-- Add search_vector column to businesses table
ALTER TABLE businesses 
ADD COLUMN IF NOT EXISTS search_vector tsvector;

-- Create function to update business search vector
CREATE OR REPLACE FUNCTION businesses_search_vector_update() 
RETURNS TRIGGER AS $$
BEGIN
    NEW.search_vector := 
        setweight(to_tsvector('english', COALESCE(NEW.business_name, '')), 'A') ||
        setweight(to_tsvector('english', COALESCE(NEW.business_bio, '')), 'B');
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Create trigger to update search vector
DROP TRIGGER IF EXISTS businesses_search_vector_trigger ON businesses;
CREATE TRIGGER businesses_search_vector_trigger
    BEFORE INSERT OR UPDATE ON businesses
    FOR EACH ROW 
    EXECUTE FUNCTION businesses_search_vector_update();

-- Update existing rows
UPDATE businesses SET 
    search_vector = 
        setweight(to_tsvector('english', COALESCE(business_name, '')), 'A') ||
        setweight(to_tsvector('english', COALESCE(business_bio, '')), 'B')
WHERE search_vector IS NULL;

-- Create GIN index for fast full-text search
CREATE INDEX IF NOT EXISTS idx_businesses_search_vector ON businesses 
USING GIN(search_vector);

-- Add search_vector column to services table
ALTER TABLE services 
ADD COLUMN IF NOT EXISTS search_vector tsvector;

-- Create function to update service search vector
CREATE OR REPLACE FUNCTION services_search_vector_update() 
RETURNS TRIGGER AS $$
BEGIN
    NEW.search_vector := 
        setweight(to_tsvector('english', COALESCE(NEW.name, '')), 'A') ||
        setweight(to_tsvector('english', COALESCE(NEW.description, '')), 'B');
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Create trigger to update search vector
DROP TRIGGER IF EXISTS services_search_vector_trigger ON services;
CREATE TRIGGER services_search_vector_trigger
    BEFORE INSERT OR UPDATE ON services
    FOR EACH ROW 
    EXECUTE FUNCTION services_search_vector_update();

-- Update existing rows
UPDATE services SET 
    search_vector = 
        setweight(to_tsvector('english', COALESCE(name, '')), 'A') ||
        setweight(to_tsvector('english', COALESCE(description, '')), 'B')
WHERE search_vector IS NULL;

-- Create GIN index for fast full-text search
CREATE INDEX IF NOT EXISTS idx_services_search_vector ON services 
USING GIN(search_vector);

-- Add search_vector column to reviews table (for searching review content)
ALTER TABLE reviews 
ADD COLUMN IF NOT EXISTS search_vector tsvector;

-- Create function to update review search vector
CREATE OR REPLACE FUNCTION reviews_search_vector_update() 
RETURNS TRIGGER AS $$
BEGIN
    NEW.search_vector := 
        setweight(to_tsvector('english', COALESCE(NEW.title, '')), 'A') ||
        setweight(to_tsvector('english', COALESCE(NEW.comment, '')), 'B');
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Create trigger to update search vector
DROP TRIGGER IF EXISTS reviews_search_vector_trigger ON reviews;
CREATE TRIGGER reviews_search_vector_trigger
    BEFORE INSERT OR UPDATE ON reviews
    FOR EACH ROW 
    EXECUTE FUNCTION reviews_search_vector_update();

-- Update existing rows
UPDATE reviews SET 
    search_vector = 
        setweight(to_tsvector('english', COALESCE(title, '')), 'A') ||
        setweight(to_tsvector('english', COALESCE(comment, '')), 'B')
WHERE search_vector IS NULL;

-- Create GIN index for fast full-text search
CREATE INDEX IF NOT EXISTS idx_reviews_search_vector ON reviews 
USING GIN(search_vector);



