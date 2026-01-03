-- StyleCity Row Level Security (RLS) Policies
-- Run this after 004_views.sql
-- These policies work with Supabase Auth to secure data access

-- ============================================================================
-- ENABLE ROW LEVEL SECURITY
-- ============================================================================

-- Enable RLS on all tables
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE businesses ENABLE ROW LEVEL SECURITY;
ALTER TABLE services ENABLE ROW LEVEL SECURITY;
ALTER TABLE appointments ENABLE ROW LEVEL SECURITY;
ALTER TABLE reviews ENABLE ROW LEVEL SECURITY;
ALTER TABLE favorites ENABLE ROW LEVEL SECURITY;
ALTER TABLE payment_methods ENABLE ROW LEVEL SECURITY;
ALTER TABLE transactions ENABLE ROW LEVEL SECURITY;
ALTER TABLE customer_addresses ENABLE ROW LEVEL SECURITY;
ALTER TABLE notifications ENABLE ROW LEVEL SECURITY;
ALTER TABLE business_availability ENABLE ROW LEVEL SECURITY;
ALTER TABLE business_holidays ENABLE ROW LEVEL SECURITY;

-- ============================================================================
-- USERS TABLE POLICIES
-- ============================================================================

-- Users can read their own profile
CREATE POLICY "Users can read own profile"
    ON users FOR SELECT
    USING (auth.uid() = id);

-- Users can update their own profile
CREATE POLICY "Users can update own profile"
    ON users FOR UPDATE
    USING (auth.uid() = id);

-- Public can read basic user info (for business profiles, etc.)
CREATE POLICY "Public can read basic user info"
    ON users FOR SELECT
    USING (true);

-- ============================================================================
-- BUSINESSES TABLE POLICIES
-- ============================================================================

-- Anyone can read active businesses
CREATE POLICY "Anyone can read active businesses"
    ON businesses FOR SELECT
    USING (is_active = true);

-- Business owners can read their own business (even if inactive)
CREATE POLICY "Business owners can read own business"
    ON businesses FOR SELECT
    USING (user_id = auth.uid());

-- Business owners can insert their own business
CREATE POLICY "Business owners can insert own business"
    ON businesses FOR INSERT
    WITH CHECK (user_id = auth.uid());

-- Business owners can update their own business
CREATE POLICY "Business owners can update own business"
    ON businesses FOR UPDATE
    USING (user_id = auth.uid());

-- ============================================================================
-- SERVICES TABLE POLICIES
-- ============================================================================

-- Anyone can read active services
CREATE POLICY "Anyone can read active services"
    ON services FOR SELECT
    USING (
        is_active = true AND
        EXISTS (
            SELECT 1 FROM businesses
            WHERE businesses.id = services.business_id
            AND businesses.is_active = true
        )
    );

-- Business owners can read all their services
CREATE POLICY "Business owners can read own services"
    ON services FOR SELECT
    USING (
        EXISTS (
            SELECT 1 FROM businesses
            WHERE businesses.id = services.business_id
            AND businesses.user_id = auth.uid()
        )
    );

-- Business owners can insert services for their business
CREATE POLICY "Business owners can insert own services"
    ON services FOR INSERT
    WITH CHECK (
        EXISTS (
            SELECT 1 FROM businesses
            WHERE businesses.id = services.business_id
            AND businesses.user_id = auth.uid()
        )
    );

-- Business owners can update their own services
CREATE POLICY "Business owners can update own services"
    ON services FOR UPDATE
    USING (
        EXISTS (
            SELECT 1 FROM businesses
            WHERE businesses.id = services.business_id
            AND businesses.user_id = auth.uid()
        )
    );

-- Business owners can delete their own services
CREATE POLICY "Business owners can delete own services"
    ON services FOR DELETE
    USING (
        EXISTS (
            SELECT 1 FROM businesses
            WHERE businesses.id = services.business_id
            AND businesses.user_id = auth.uid()
        )
    );

-- ============================================================================
-- APPOINTMENTS TABLE POLICIES
-- ============================================================================

-- Customers can read their own appointments
CREATE POLICY "Customers can read own appointments"
    ON appointments FOR SELECT
    USING (customer_id = auth.uid());

-- Business owners can read appointments for their business
CREATE POLICY "Business owners can read business appointments"
    ON appointments FOR SELECT
    USING (
        EXISTS (
            SELECT 1 FROM businesses
            WHERE businesses.id = appointments.business_id
            AND businesses.user_id = auth.uid()
        )
    );

-- Customers can create appointments
CREATE POLICY "Customers can create appointments"
    ON appointments FOR INSERT
    WITH CHECK (customer_id = auth.uid());

-- Customers can update their own appointments
CREATE POLICY "Customers can update own appointments"
    ON appointments FOR UPDATE
    USING (customer_id = auth.uid());

-- Business owners can update appointments for their business
CREATE POLICY "Business owners can update business appointments"
    ON appointments FOR UPDATE
    USING (
        EXISTS (
            SELECT 1 FROM businesses
            WHERE businesses.id = appointments.business_id
            AND businesses.user_id = auth.uid()
        )
    );

-- ============================================================================
-- REVIEWS TABLE POLICIES
-- ============================================================================

-- Anyone can read visible reviews
CREATE POLICY "Anyone can read visible reviews"
    ON reviews FOR SELECT
    USING (is_visible = true);

-- Customers can read their own reviews (even if not visible)
CREATE POLICY "Customers can read own reviews"
    ON reviews FOR SELECT
    USING (customer_id = auth.uid());

-- Business owners can read reviews for their business
CREATE POLICY "Business owners can read business reviews"
    ON reviews FOR SELECT
    USING (
        EXISTS (
            SELECT 1 FROM businesses
            WHERE businesses.id = reviews.business_id
            AND businesses.user_id = auth.uid()
        )
    );

-- Customers can create reviews
CREATE POLICY "Customers can create reviews"
    ON reviews FOR INSERT
    WITH CHECK (customer_id = auth.uid());

-- Customers can update their own reviews
CREATE POLICY "Customers can update own reviews"
    ON reviews FOR UPDATE
    USING (customer_id = auth.uid());

-- Business owners can respond to reviews for their business
CREATE POLICY "Business owners can respond to reviews"
    ON reviews FOR UPDATE
    USING (
        EXISTS (
            SELECT 1 FROM businesses
            WHERE businesses.id = reviews.business_id
            AND businesses.user_id = auth.uid()
        )
    )
    WITH CHECK (
        EXISTS (
            SELECT 1 FROM businesses
            WHERE businesses.id = reviews.business_id
            AND businesses.user_id = auth.uid()
        )
    );

-- ============================================================================
-- FAVORITES TABLE POLICIES
-- ============================================================================

-- Customers can read their own favorites
CREATE POLICY "Customers can read own favorites"
    ON favorites FOR SELECT
    USING (customer_id = auth.uid());

-- Customers can create favorites
CREATE POLICY "Customers can create favorites"
    ON favorites FOR INSERT
    WITH CHECK (customer_id = auth.uid());

-- Customers can delete their own favorites
CREATE POLICY "Customers can delete own favorites"
    ON favorites FOR DELETE
    USING (customer_id = auth.uid());

-- ============================================================================
-- PAYMENT METHODS TABLE POLICIES
-- ============================================================================

-- Customers can read their own payment methods
CREATE POLICY "Customers can read own payment methods"
    ON payment_methods FOR SELECT
    USING (customer_id = auth.uid());

-- Customers can create payment methods
CREATE POLICY "Customers can create payment methods"
    ON payment_methods FOR INSERT
    WITH CHECK (customer_id = auth.uid());

-- Customers can update their own payment methods
CREATE POLICY "Customers can update own payment methods"
    ON payment_methods FOR UPDATE
    USING (customer_id = auth.uid());

-- Customers can delete their own payment methods
CREATE POLICY "Customers can delete own payment methods"
    ON payment_methods FOR DELETE
    USING (customer_id = auth.uid());

-- ============================================================================
-- TRANSACTIONS TABLE POLICIES
-- ============================================================================

-- Customers can read their own transactions
CREATE POLICY "Customers can read own transactions"
    ON transactions FOR SELECT
    USING (customer_id = auth.uid());

-- Business owners can read transactions for their business
CREATE POLICY "Business owners can read business transactions"
    ON transactions FOR SELECT
    USING (
        EXISTS (
            SELECT 1 FROM businesses
            WHERE businesses.id = transactions.business_id
            AND businesses.user_id = auth.uid()
        )
    );

-- ============================================================================
-- CUSTOMER ADDRESSES TABLE POLICIES
-- ============================================================================

-- Customers can read their own addresses
CREATE POLICY "Customers can read own addresses"
    ON customer_addresses FOR SELECT
    USING (customer_id = auth.uid());

-- Customers can create addresses
CREATE POLICY "Customers can create addresses"
    ON customer_addresses FOR INSERT
    WITH CHECK (customer_id = auth.uid());

-- Customers can update their own addresses
CREATE POLICY "Customers can update own addresses"
    ON customer_addresses FOR UPDATE
    USING (customer_id = auth.uid());

-- Customers can delete their own addresses
CREATE POLICY "Customers can delete own addresses"
    ON customer_addresses FOR DELETE
    USING (customer_id = auth.uid());

-- ============================================================================
-- NOTIFICATIONS TABLE POLICIES
-- ============================================================================

-- Users can read their own notifications
CREATE POLICY "Users can read own notifications"
    ON notifications FOR SELECT
    USING (user_id = auth.uid());

-- Users can update their own notifications
CREATE POLICY "Users can update own notifications"
    ON notifications FOR UPDATE
    USING (user_id = auth.uid());

-- ============================================================================
-- BUSINESS AVAILABILITY TABLE POLICIES
-- ============================================================================

-- Business owners can read their own availability
CREATE POLICY "Business owners can read own availability"
    ON business_availability FOR SELECT
    USING (
        EXISTS (
            SELECT 1 FROM businesses
            WHERE businesses.id = business_availability.business_id
            AND businesses.user_id = auth.uid()
        )
    );

-- Anyone can read availability for active businesses
CREATE POLICY "Anyone can read active business availability"
    ON business_availability FOR SELECT
    USING (
        EXISTS (
            SELECT 1 FROM businesses
            WHERE businesses.id = business_availability.business_id
            AND businesses.is_active = true
        )
    );

-- Business owners can manage their own availability
CREATE POLICY "Business owners can manage own availability"
    ON business_availability FOR ALL
    USING (
        EXISTS (
            SELECT 1 FROM businesses
            WHERE businesses.id = business_availability.business_id
            AND businesses.user_id = auth.uid()
        )
    );

-- ============================================================================
-- BUSINESS HOLIDAYS TABLE POLICIES
-- ============================================================================

-- Business owners can read their own holidays
CREATE POLICY "Business owners can read own holidays"
    ON business_holidays FOR SELECT
    USING (
        EXISTS (
            SELECT 1 FROM businesses
            WHERE businesses.id = business_holidays.business_id
            AND businesses.user_id = auth.uid()
        )
    );

-- Anyone can read holidays for active businesses
CREATE POLICY "Anyone can read active business holidays"
    ON business_holidays FOR SELECT
    USING (
        EXISTS (
            SELECT 1 FROM businesses
            WHERE businesses.id = business_holidays.business_id
            AND businesses.is_active = true
        )
    );

-- Business owners can manage their own holidays
CREATE POLICY "Business owners can manage own holidays"
    ON business_holidays FOR ALL
    USING (
        EXISTS (
            SELECT 1 FROM businesses
            WHERE businesses.id = business_holidays.business_id
            AND businesses.user_id = auth.uid()
        )
    );



