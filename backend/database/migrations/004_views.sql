-- StyleCity Database Views
-- Run this after 003_full_text_search.sql

-- ============================================================================
-- VIEWS
-- ============================================================================

-- Business ratings view (materialized for performance)
DROP MATERIALIZED VIEW IF EXISTS business_ratings_view;
CREATE MATERIALIZED VIEW business_ratings_view AS
SELECT 
    b.id AS business_id,
    COUNT(r.id) AS total_reviews,
    COALESCE(AVG(r.rating), 0) AS average_rating,
    COUNT(CASE WHEN r.rating = 5 THEN 1 END) AS five_star_count,
    COUNT(CASE WHEN r.rating = 4 THEN 1 END) AS four_star_count,
    COUNT(CASE WHEN r.rating = 3 THEN 1 END) AS three_star_count,
    COUNT(CASE WHEN r.rating = 2 THEN 1 END) AS two_star_count,
    COUNT(CASE WHEN r.rating = 1 THEN 1 END) AS one_star_count
FROM businesses b
LEFT JOIN reviews r ON b.id = r.business_id AND r.is_visible = true
GROUP BY b.id;

CREATE UNIQUE INDEX IF NOT EXISTS idx_business_ratings_view_business_id 
ON business_ratings_view(business_id);

-- Function to refresh business ratings view
CREATE OR REPLACE FUNCTION refresh_business_ratings_view()
RETURNS void AS $$
BEGIN
    REFRESH MATERIALIZED VIEW CONCURRENTLY business_ratings_view;
END;
$$ LANGUAGE plpgsql;

-- Business details view (for quick lookups)
CREATE OR REPLACE VIEW business_details_view AS
SELECT 
    b.id,
    b.user_id,
    b.business_name,
    b.business_phone,
    b.business_address,
    b.business_bio,
    b.profile_image_url,
    b.shareable_link,
    b.latitude,
    b.longitude,
    b.overall_rating,
    b.total_reviews,
    b.is_verified,
    b.is_active,
    b.timezone,
    b.buffer_minutes,
    b.created_at,
    b.updated_at,
    u.email AS owner_email,
    u.first_name AS owner_first_name,
    u.last_name AS owner_last_name,
    u.phone AS owner_phone,
    (
        SELECT COUNT(*) 
        FROM services 
        WHERE business_id = b.id AND is_active = true
    ) AS active_services_count,
    (
        SELECT COUNT(*) 
        FROM appointments 
        WHERE business_id = b.id AND status = 'upcoming'
    ) AS upcoming_appointments_count
FROM businesses b
JOIN users u ON b.user_id = u.id;

-- Service details view
CREATE OR REPLACE VIEW service_details_view AS
SELECT 
    s.id,
    s.business_id,
    s.category_id,
    s.name,
    s.description,
    s.price,
    s.duration_minutes,
    s.main_image_url,
    s.is_active,
    s.display_order,
    s.created_at,
    s.updated_at,
    sc.name AS category_name,
    b.business_name,
    b.overall_rating AS business_rating,
    (
        SELECT COUNT(*) 
        FROM service_gallery_images 
        WHERE service_id = s.id
    ) AS gallery_images_count
FROM services s
LEFT JOIN service_categories sc ON s.category_id = sc.id
LEFT JOIN businesses b ON s.business_id = b.id;

-- Appointment details view
CREATE OR REPLACE VIEW appointment_details_view AS
SELECT 
    a.id,
    a.customer_id,
    a.business_id,
    a.appointment_date_time,
    a.order_placed_at,
    a.total_price,
    a.status,
    a.cancellation_reason,
    a.cancelled_at,
    a.completed_at,
    a.customer_notes,
    a.business_notes,
    a.created_at,
    a.updated_at,
    u.first_name || ' ' || u.last_name AS customer_name,
    u.email AS customer_email,
    u.phone AS customer_phone,
    b.business_name,
    b.business_phone,
    b.business_address,
    (
        SELECT json_agg(
            json_build_object(
                'service_id', as2.service_id,
                'service_name', as2.service_name,
                'service_price', as2.service_price,
                'service_duration_minutes', as2.service_duration_minutes
            )
        )
        FROM appointment_services as2
        WHERE as2.appointment_id = a.id
    ) AS services,
    (
        SELECT SUM(service_duration_minutes)
        FROM appointment_services
        WHERE appointment_id = a.id
    ) AS total_duration_minutes
FROM appointments a
JOIN users u ON a.customer_id = u.id
JOIN businesses b ON a.business_id = b.id;



