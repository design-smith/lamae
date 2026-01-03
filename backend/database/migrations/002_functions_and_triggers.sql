-- StyleCity Database Functions and Triggers
-- Run this after 001_initial_schema.sql

-- ============================================================================
-- FUNCTIONS
-- ============================================================================

-- Function to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Function to update business ratings when reviews change
CREATE OR REPLACE FUNCTION update_business_ratings()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE businesses
    SET 
        overall_rating = (
            SELECT COALESCE(AVG(rating), 0)
            FROM reviews
            WHERE business_id = COALESCE(NEW.business_id, OLD.business_id) 
            AND is_visible = true
        ),
        total_reviews = (
            SELECT COUNT(*)
            FROM reviews
            WHERE business_id = COALESCE(NEW.business_id, OLD.business_id) 
            AND is_visible = true
        ),
        updated_at = CURRENT_TIMESTAMP
    WHERE id = COALESCE(NEW.business_id, OLD.business_id);
    
    RETURN COALESCE(NEW, OLD);
END;
$$ LANGUAGE plpgsql;

-- Function to calculate distance between two coordinates (Haversine formula)
CREATE OR REPLACE FUNCTION calculate_distance(
    lat1 DECIMAL,
    lon1 DECIMAL,
    lat2 DECIMAL,
    lon2 DECIMAL
) RETURNS DECIMAL AS $$
BEGIN
    RETURN (
        6371 * acos(
            cos(radians(lat1)) * cos(radians(lat2)) *
            cos(radians(lon2) - radians(lon1)) +
            sin(radians(lat1)) * sin(radians(lat2))
        )
    );
END;
$$ LANGUAGE plpgsql;

-- Function to get available time slots for a business on a specific date
CREATE OR REPLACE FUNCTION get_available_slots(
    p_business_id UUID,
    p_date DATE,
    p_service_duration INTEGER,
    p_buffer_minutes INTEGER DEFAULT 15
) RETURNS TABLE(slot_time TIMESTAMP) AS $$
DECLARE
    v_day_of_week INTEGER;
    v_start_time TIME;
    v_end_time TIME;
    v_current_slot TIMESTAMP;
    v_slot_duration INTERVAL;
    v_buffer INTERVAL;
BEGIN
    -- Get day of week (0=Sunday, 6=Saturday)
    v_day_of_week := EXTRACT(DOW FROM p_date);
    
    -- Get business availability for this day
    SELECT start_time, end_time INTO v_start_time, v_end_time
    FROM business_availability
    WHERE business_id = p_business_id
      AND day_of_week = v_day_of_week
      AND is_available = true;
    
    -- If no availability set, return empty
    IF v_start_time IS NULL OR v_end_time IS NULL THEN
        RETURN;
    END IF;
    
    -- Check if business is closed (holiday)
    IF EXISTS (
        SELECT 1 FROM business_holidays
        WHERE business_id = p_business_id
          AND holiday_date = p_date
    ) THEN
        RETURN; -- No slots available
    END IF;
    
    -- Get buffer time from business settings
    SELECT COALESCE(buffer_minutes, p_buffer_minutes) INTO p_buffer_minutes
    FROM businesses
    WHERE id = p_business_id;
    
    -- Generate time slots
    v_current_slot := p_date + v_start_time;
    v_slot_duration := (p_service_duration + p_buffer_minutes) || ' minutes';
    v_buffer := p_buffer_minutes || ' minutes';
    
    WHILE v_current_slot + (p_service_duration || ' minutes')::INTERVAL <= p_date + v_end_time LOOP
        -- Check if slot conflicts with existing appointment
        IF NOT EXISTS (
            SELECT 1 FROM appointments
            WHERE business_id = p_business_id
              AND status = 'upcoming'
              AND appointment_date_time < v_current_slot + v_slot_duration
              AND appointment_date_time + (
                  SELECT SUM(service_duration_minutes) || ' minutes'
                  FROM appointment_services
                  WHERE appointment_id = appointments.id
              )::INTERVAL > v_current_slot
        ) THEN
            RETURN NEXT; -- Slot is available
        END IF;
        
        v_current_slot := v_current_slot + v_slot_duration;
    END LOOP;
    
    RETURN;
END;
$$ LANGUAGE plpgsql;

-- Function to check appointment conflict
CREATE OR REPLACE FUNCTION check_appointment_conflict(
    p_business_id UUID,
    p_appointment_time TIMESTAMP,
    p_duration_minutes INTEGER
) RETURNS BOOLEAN AS $$
DECLARE
    v_conflict_exists BOOLEAN;
    v_appointment_end TIMESTAMP;
BEGIN
    v_appointment_end := p_appointment_time + (p_duration_minutes || ' minutes')::INTERVAL;
    
    SELECT EXISTS (
        SELECT 1 FROM appointments
        WHERE business_id = p_business_id
          AND status = 'upcoming'
          AND (
              -- New appointment starts during existing appointment
              (appointment_date_time <= p_appointment_time 
               AND appointment_date_time + (
                   SELECT SUM(service_duration_minutes) || ' minutes'
                   FROM appointment_services
                   WHERE appointment_id = appointments.id
               )::INTERVAL > p_appointment_time)
              OR
              -- New appointment ends during existing appointment
              (appointment_date_time < v_appointment_end
               AND appointment_date_time + (
                   SELECT SUM(service_duration_minutes) || ' minutes'
                   FROM appointment_services
                   WHERE appointment_id = appointments.id
               )::INTERVAL >= v_appointment_end)
              OR
              -- New appointment completely contains existing appointment
              (p_appointment_time <= appointment_date_time
               AND v_appointment_end >= appointment_date_time + (
                   SELECT SUM(service_duration_minutes) || ' minutes'
                   FROM appointment_services
                   WHERE appointment_id = appointments.id
               )::INTERVAL)
          )
    ) INTO v_conflict_exists;
    
    RETURN v_conflict_exists;
END;
$$ LANGUAGE plpgsql;

-- ============================================================================
-- TRIGGERS
-- ============================================================================

-- Trigger to update updated_at for users
DROP TRIGGER IF EXISTS update_users_updated_at ON users;
CREATE TRIGGER update_users_updated_at 
    BEFORE UPDATE ON users
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

-- Trigger to update updated_at for businesses
DROP TRIGGER IF EXISTS update_businesses_updated_at ON businesses;
CREATE TRIGGER update_businesses_updated_at 
    BEFORE UPDATE ON businesses
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

-- Trigger to update updated_at for services
DROP TRIGGER IF EXISTS update_services_updated_at ON services;
CREATE TRIGGER update_services_updated_at 
    BEFORE UPDATE ON services
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

-- Trigger to update updated_at for appointments
DROP TRIGGER IF EXISTS update_appointments_updated_at ON appointments;
CREATE TRIGGER update_appointments_updated_at 
    BEFORE UPDATE ON appointments
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

-- Trigger to update updated_at for reviews
DROP TRIGGER IF EXISTS update_reviews_updated_at ON reviews;
CREATE TRIGGER update_reviews_updated_at 
    BEFORE UPDATE ON reviews
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

-- Trigger to update updated_at for payment_methods
DROP TRIGGER IF EXISTS update_payment_methods_updated_at ON payment_methods;
CREATE TRIGGER update_payment_methods_updated_at 
    BEFORE UPDATE ON payment_methods
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

-- Trigger to update updated_at for transactions
DROP TRIGGER IF EXISTS update_transactions_updated_at ON transactions;
CREATE TRIGGER update_transactions_updated_at 
    BEFORE UPDATE ON transactions
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

-- Trigger to update updated_at for customer_addresses
DROP TRIGGER IF EXISTS update_customer_addresses_updated_at ON customer_addresses;
CREATE TRIGGER update_customer_addresses_updated_at 
    BEFORE UPDATE ON customer_addresses
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

-- Trigger to update updated_at for business_availability
DROP TRIGGER IF EXISTS update_business_availability_updated_at ON business_availability;
CREATE TRIGGER update_business_availability_updated_at 
    BEFORE UPDATE ON business_availability
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

-- Trigger to update business ratings when reviews are inserted
DROP TRIGGER IF EXISTS trigger_update_business_ratings_insert ON reviews;
CREATE TRIGGER trigger_update_business_ratings_insert
    AFTER INSERT ON reviews
    FOR EACH ROW
    EXECUTE FUNCTION update_business_ratings();

-- Trigger to update business ratings when reviews are updated
DROP TRIGGER IF EXISTS trigger_update_business_ratings_update ON reviews;
CREATE TRIGGER trigger_update_business_ratings_update
    AFTER UPDATE ON reviews
    FOR EACH ROW
    EXECUTE FUNCTION update_business_ratings();

-- Trigger to update business ratings when reviews are deleted
DROP TRIGGER IF EXISTS trigger_update_business_ratings_delete ON reviews;
CREATE TRIGGER trigger_update_business_ratings_delete
    AFTER DELETE ON reviews
    FOR EACH ROW
    EXECUTE FUNCTION update_business_ratings();



