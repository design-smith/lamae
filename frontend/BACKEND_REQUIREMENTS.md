# StyleCity - Backend Requirements

## Overview
StyleCity is a marketplace for beauty and wellness services that connects customers with local professionals. This document outlines the backend API requirements, endpoints, and technical specifications.

## Technology Stack

### Core Backend
- **Framework**: Node.js (Express/Fastify) or Python (FastAPI/Django) or Go (Gin/Echo)
- **Database**: PostgreSQL (with PostGIS extension for geospatial queries)
- **Cache**: Redis (for session management, rate limiting, and frequently accessed data)

### Authentication & Authorization
- **Primary**: **Supabase Auth** (preferred)
  - User registration and login
  - Password reset functionality
  - Phone number verification (SMS OTP)
  - Email verification
  - Session management (JWT tokens with refresh tokens)
  - Role-based access control (RBAC)
  - Social authentication (Google, Apple, etc.)
  - Multi-factor authentication (MFA) support

### Storage & Media
- **Primary Storage**: **AWS S3** (or compatible: DigitalOcean Spaces, Cloudflare R2)
  - Profile images (users and businesses)
  - Service main images
  - Service gallery images
  - Business gallery images
- **CDN**: CloudFront (AWS) or Cloudflare CDN
  - Fast image delivery globally
  - Caching strategy for static assets
- **Image Processing**: 
  - AWS Lambda + Sharp/ImageMagick for on-the-fly resizing
  - Or: ImageKit, Cloudinary (alternative solutions)
  - Automatic image optimization (WebP conversion, compression)
  - Multiple size variants (thumbnail, medium, large, original)

### Location Services
- **Primary**: **Google Maps Platform**
  - **Places API**: Address autocomplete
  - **Geocoding API**: Address → coordinates conversion
  - **Reverse Geocoding API**: Coordinates → address conversion
  - **Distance Matrix API**: Distance calculations between locations
  - **Maps JavaScript API**: Map display in frontend
  - **Geolocation API**: "Use my current location" feature
- **Alternative**: Mapbox (if needed)

### Search & Discovery
- **Primary**: **PostgreSQL Full-Text Search** (tsvector/tsquery)
  - Business name and description search
  - Service name and description search
  - Review content search
- **Advanced**: **Elasticsearch** (optional, for complex search needs)
  - Advanced ranking algorithms
  - Faceted search
  - Aggregations
- **Search Features**:
  - Location-based search with distance ranking
  - Category filtering
  - Rating-based filtering
  - Price range filtering
  - Combined text + location + filter queries

### Scheduling & Calendar
- **Custom Implementation** with PostgreSQL
  - Availability management (weekly patterns)
  - Appointment conflict detection
  - Timezone handling (store in UTC, convert for display)
  - Recurring availability patterns
  - Holiday/vacation blocking
  - Buffer time between appointments
  - Service duration consideration

### Third-Party Integrations
- **Payment Processing**: Stripe (primary), PayPal (optional)
- **Email Service**: SendGrid, AWS SES, or Mailgun
- **Push Notifications**: Firebase Cloud Messaging (FCM) or OneSignal
- **SMS**: Twilio or AWS SNS (for phone verification)

---

## API Architecture

### Base URL Structure
```
/api/v1/
```

### Authentication
- **Method**: Supabase Auth (JWT-based)
- **Token Types**: 
  - Access Token (short-lived, 1 hour default)
  - Refresh Token (long-lived, configurable, typically 7-30 days)
- **Session Management**: Handled by Supabase
- **Role-Based Access Control**: 
  - User roles: `customer`, `business`
  - Row Level Security (RLS) policies in Supabase
  - Custom claims in JWT tokens

---

## Implementation Details

### 1. Supabase Authentication

#### 1.1 Setup & Configuration
- **Supabase Project**: Create project and configure authentication settings
- **Database**: Use Supabase PostgreSQL (or connect external PostgreSQL)
- **Auth Settings**:
  - Enable email/password authentication
  - Enable phone authentication (SMS OTP)
  - Configure JWT expiration times
  - Set up email templates for verification and password reset
  - Configure redirect URLs

#### 1.2 User Registration Flow
```
1. Frontend calls Supabase: auth.signUp({ email, password, phone, metadata })
2. Supabase creates user in auth.users table
3. Backend webhook/trigger creates user in public.users table with user_type
4. Email verification link sent (if email verification enabled)
5. Phone verification OTP sent (if phone provided)
6. Return JWT tokens to frontend
```

#### 1.3 Password Reset Flow
```
1. User requests password reset: auth.resetPasswordForEmail(email)
2. Supabase sends password reset email with token
3. User clicks link, enters new password
4. Frontend calls: auth.updateUser({ password: newPassword })
5. Supabase validates token and updates password
6. User can now login with new password
```

#### 1.4 Phone Verification Flow
```
1. User provides phone number during registration or profile update
2. Backend calls: auth.signInWithOtp({ phone })
3. Supabase sends SMS OTP to phone
4. User enters OTP
5. Frontend calls: auth.verifyOtp({ phone, token, type: 'sms' })
6. Supabase verifies OTP and returns session
7. Update user record with verified phone
```

#### 1.5 Session Management
- **Access Tokens**: Short-lived (1 hour), included in Authorization header
- **Refresh Tokens**: Long-lived (7-30 days), stored securely
- **Token Refresh**: Automatic refresh before expiration
- **Multi-device Support**: Multiple sessions per user
- **Session Revocation**: Logout invalidates refresh token

#### 1.6 Role-Based Access Control (RBAC)
- **User Metadata**: Store `user_type` in Supabase user metadata
- **Custom Claims**: Add role to JWT token via Supabase hooks
- **Row Level Security (RLS)**: 
  ```sql
  -- Example: Users can only read their own profile
  CREATE POLICY "Users can read own profile"
    ON users FOR SELECT
    USING (auth.uid() = id);
  
  -- Example: Business users can only update their own business
  CREATE POLICY "Business owners can update own business"
    ON businesses FOR UPDATE
    USING (auth.uid() = user_id);
  ```
- **API Middleware**: Verify JWT and check user_type/role before allowing access

#### 1.7 Supabase Auth Endpoints (Direct Integration)
Instead of custom auth endpoints, can use Supabase client directly:
- `supabase.auth.signUp()` - Registration
- `supabase.auth.signInWithPassword()` - Login
- `supabase.auth.signInWithOtp()` - Phone/Email OTP
- `supabase.auth.signOut()` - Logout
- `supabase.auth.refreshSession()` - Refresh token
- `supabase.auth.resetPasswordForEmail()` - Password reset
- `supabase.auth.updateUser()` - Update user profile

#### 1.8 Custom Backend Auth Endpoints
If using custom backend endpoints, they should:
- Validate Supabase JWT tokens
- Extract user info from token
- Check user_type from user metadata
- Enforce role-based permissions

---

### 2. AWS S3 Storage & Image Management

#### 2.1 S3 Bucket Structure
```
s3://stylecity-media/
├── profiles/
│   ├── users/
│   │   └── {user_id}/
│   │       └── profile.{ext}
│   └── businesses/
│       └── {business_id}/
│           └── profile.{ext}
├── services/
│   └── {service_id}/
│       ├── main.{ext}
│       └── gallery/
│           ├── {image_id}_thumb.{ext}
│           ├── {image_id}_medium.{ext}
│           └── {image_id}_large.{ext}
└── businesses/
    └── {business_id}/
        └── gallery/
            ├── {image_id}_thumb.{ext}
            ├── {image_id}_medium.{ext}
            └── {image_id}_large.{ext}
```

#### 2.2 Image Upload Flow
```
1. Frontend requests signed upload URL from backend
2. Backend generates presigned POST URL for S3 (with size/type restrictions)
3. Frontend uploads directly to S3 using presigned URL
4. S3 triggers Lambda function on upload
5. Lambda processes image (resize, optimize, create variants)
6. Lambda stores optimized images in S3
7. Backend receives webhook/notification with image URLs
8. Backend saves URLs to database
```

#### 2.3 Image Processing Pipeline
- **On Upload**: 
  - Validate file type (JPEG, PNG, WebP)
  - Validate file size (max 10MB for original)
  - Generate multiple sizes:
    - Thumbnail: 150x150px (for lists)
    - Small: 300x300px (for cards)
    - Medium: 600x600px (for detail views)
    - Large: 1200x1200px (for full view)
    - Original: Keep original (for download)
  - Convert to WebP format (with JPEG fallback)
  - Compress images (quality: 80-85%)
  - Strip EXIF data (privacy)

#### 2.4 Presigned URL Generation
```javascript
// Backend endpoint: POST /api/v1/media/upload-url
{
  "file_type": "profile_image",
  "entity_type": "user",
  "entity_id": "uuid",
  "file_name": "photo.jpg",
  "content_type": "image/jpeg"
}

// Response:
{
  "upload_url": "https://s3.amazonaws.com/...",
  "fields": { /* form fields for POST */ },
  "file_key": "profiles/users/uuid/profile.jpg",
  "expires_in": 300 // 5 minutes
}
```

#### 2.5 CDN Configuration
- **CloudFront Distribution**: 
  - Origin: S3 bucket
  - Caching: 
    - Images: 1 year (with cache invalidation on update)
    - HTML/JSON: No cache or short cache
  - Compression: Gzip/Brotli enabled
  - HTTPS: Required
  - Custom domain: `cdn.stylecity.com`
- **Image URLs**: `https://cdn.stylecity.com/profiles/users/{user_id}/profile_medium.webp`

#### 2.6 Image Optimization Service
**Option A: AWS Lambda + Sharp**
```javascript
// Lambda function triggered on S3 upload
exports.handler = async (event) => {
  const s3 = new AWS.S3();
  const sharp = require('sharp');
  
  for (const record of event.Records) {
    const bucket = record.s3.bucket.name;
    const key = record.s3.object.key;
    
    // Download original
    const image = await s3.getObject({ Bucket: bucket, Key: key }).promise();
    
    // Generate sizes
    const sizes = [
      { name: 'thumb', width: 150, height: 150 },
      { name: 'small', width: 300, height: 300 },
      { name: 'medium', width: 600, height: 600 },
      { name: 'large', width: 1200, height: 1200 }
    ];
    
    for (const size of sizes) {
      const resized = await sharp(image.Body)
        .resize(size.width, size.height, { fit: 'inside', withoutEnlargement: true })
        .webp({ quality: 85 })
        .toBuffer();
      
      await s3.putObject({
        Bucket: bucket,
        Key: key.replace(/\.[^.]+$/, `_${size.name}.webp`),
        Body: resized,
        ContentType: 'image/webp'
      }).promise();
    }
  }
};
```

**Option B: ImageKit/Cloudinary**
- Use third-party service for automatic optimization
- Simpler implementation, but additional cost
- Built-in CDN and optimization

#### 2.7 Image Deletion
- When entity is deleted, trigger cleanup:
  - Delete all image variants from S3
  - Update database records
  - Invalidate CDN cache

---

### 3. Google Maps Platform Integration

#### 3.1 API Keys & Setup
- Create Google Cloud Project
- Enable required APIs:
  - Places API
  - Geocoding API
  - Maps JavaScript API
  - Distance Matrix API
- Generate API keys (separate for frontend/backend)
- Set up API key restrictions (HTTP referrers, IP addresses)

#### 3.2 Address Autocomplete
**Frontend Integration:**
```javascript
// Use Google Places Autocomplete widget
const autocomplete = new google.maps.places.Autocomplete(input);
autocomplete.addListener('place_changed', () => {
  const place = autocomplete.getPlace();
  // Extract: formatted_address, geometry.location, address_components
});
```

**Backend Endpoint (if needed):**
```
POST /api/v1/location/autocomplete
Query: ?input=123 Main St&sessiontoken=xxx
Response: {
  "predictions": [
    {
      "description": "123 Main St, New York, NY, USA",
      "place_id": "ChIJ...",
      "structured_formatting": { ... }
    }
  ]
}
```

#### 3.3 Geocoding (Address → Coordinates)
**Backend Endpoint:**
```
POST /api/v1/location/geocode
Request: {
  "address": "123 Main St, New York, NY 10001"
}
Response: {
  "latitude": 40.7128,
  "longitude": -74.0060,
  "formatted_address": "123 Main St, New York, NY 10001, USA",
  "address_components": {
    "street_number": "123",
    "route": "Main St",
    "locality": "New York",
    "administrative_area_level_1": "NY",
    "postal_code": "10001",
    "country": "US"
  }
}
```

**Implementation:**
```javascript
const { Client } = require('@googlemaps/google-maps-services-js');
const client = new Client({});

const response = await client.geocode({
  params: {
    address: address,
    key: process.env.GOOGLE_MAPS_API_KEY
  }
});

const result = response.data.results[0];
return {
  latitude: result.geometry.location.lat,
  longitude: result.geometry.location.lng,
  formatted_address: result.formatted_address,
  address_components: parseAddressComponents(result.address_components)
};
```

#### 3.4 Reverse Geocoding (Coordinates → Address)
**Backend Endpoint:**
```
POST /api/v1/location/reverse-geocode
Request: {
  "latitude": 40.7128,
  "longitude": -74.0060
}
Response: {
  "formatted_address": "123 Main St, New York, NY 10001, USA",
  "address_components": { ... }
}
```

#### 3.5 Distance Calculations
**Backend Endpoint:**
```
POST /api/v1/location/distance
Request: {
  "origins": [
    { "latitude": 40.7128, "longitude": -74.0060 }
  ],
  "destinations": [
    { "latitude": 40.7589, "longitude": -73.9851 },
    { "latitude": 40.7489, "longitude": -73.9680 }
  ],
  "mode": "driving" | "walking" | "transit"
}
Response: {
  "distances": [
    {
      "destination": { "latitude": 40.7589, "longitude": -73.9851 },
      "distance_meters": 5234,
      "distance_miles": 3.25,
      "duration_seconds": 720,
      "duration_text": "12 mins"
    }
  ]
}
```

**Implementation:**
```javascript
const response = await client.distancematrix({
  params: {
    origins: origins.map(o => `${o.latitude},${o.longitude}`),
    destinations: destinations.map(d => `${d.latitude},${d.longitude}`),
    mode: mode,
    key: process.env.GOOGLE_MAPS_API_KEY
  }
});
```

**Alternative: Haversine Formula** (for simple distance, no API cost):
```sql
-- PostgreSQL function for distance calculation
CREATE OR REPLACE FUNCTION calculate_distance(
  lat1 DECIMAL, lon1 DECIMAL,
  lat2 DECIMAL, lon2 DECIMAL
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
```

#### 3.6 "Use My Current Location"
**Frontend:**
```javascript
navigator.geolocation.getCurrentPosition(
  (position) => {
    const { latitude, longitude } = position.coords;
    // Call reverse geocoding to get address
    // Update search location
  }
);
```

**Backend:** Use reverse geocoding endpoint to convert coordinates to address.

#### 3.7 Place Details
**Backend Endpoint:**
```
GET /api/v1/location/place-details?place_id=ChIJ...
Response: {
  "place_id": "ChIJ...",
  "name": "Style Salon",
  "formatted_address": "123 Main St, New York, NY",
  "geometry": {
    "location": { "lat": 40.7128, "lng": -74.0060 }
  },
  "rating": 4.5,
  "user_ratings_total": 120,
  "photos": [ ... ]
}
```

---

### 4. Search & Discovery

#### 4.1 PostgreSQL Full-Text Search Setup
```sql
-- Add full-text search columns
ALTER TABLE businesses 
ADD COLUMN search_vector tsvector;

-- Create function to update search vector
CREATE OR REPLACE FUNCTION businesses_search_vector_update() 
RETURNS TRIGGER AS $$
BEGIN
  NEW.search_vector := 
    setweight(to_tsvector('english', COALESCE(NEW.business_name, '')), 'A') ||
    setweight(to_tsvector('english', COALESCE(NEW.business_bio, '')), 'B');
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Create trigger
CREATE TRIGGER businesses_search_vector_trigger
BEFORE INSERT OR UPDATE ON businesses
FOR EACH ROW EXECUTE FUNCTION businesses_search_vector_update();

-- Create GIN index for fast search
CREATE INDEX idx_businesses_search_vector ON businesses 
USING GIN(search_vector);

-- Similar setup for services table
```

#### 4.2 Business Search Query
```sql
-- Combined text + location + filter search
SELECT 
  b.*,
  calculate_distance(
    $user_lat, $user_lon,
    b.latitude, b.longitude
  ) AS distance,
  ts_rank(b.search_vector, query) AS rank
FROM businesses b,
  to_tsquery('english', $search_term) AS query
WHERE 
  b.is_active = true
  AND b.search_vector @@ query
  AND calculate_distance($user_lat, $user_lon, b.latitude, b.longitude) <= $radius
  AND ($category_id IS NULL OR EXISTS (
    SELECT 1 FROM business_categories bc 
    WHERE bc.business_id = b.id AND bc.category_id = $category_id
  ))
  AND ($min_rating IS NULL OR b.overall_rating >= $min_rating)
ORDER BY 
  CASE WHEN $sort = 'distance' THEN distance END ASC,
  CASE WHEN $sort = 'rating' THEN b.overall_rating END DESC,
  CASE WHEN $sort = 'reviews' THEN b.total_reviews END DESC,
  rank DESC
LIMIT $limit OFFSET $offset;
```

#### 4.3 Search Ranking Algorithm
**Factors:**
1. **Text Relevance**: Full-text search rank (ts_rank)
2. **Distance**: Closer businesses ranked higher
3. **Rating**: Higher ratings ranked higher
4. **Review Count**: More reviews = more trusted
5. **Recency**: Recently active businesses (optional)

**Combined Score:**
```sql
(
  ts_rank(search_vector, query) * 0.4 +
  (1 - (distance / max_distance)) * 0.3 +
  (overall_rating / 5.0) * 0.2 +
  LEAST(total_reviews / 100.0, 1.0) * 0.1
) AS combined_score
```

#### 4.4 Service Search
```sql
SELECT 
  s.*,
  b.business_name,
  b.overall_rating,
  calculate_distance($user_lat, $user_lon, b.latitude, b.longitude) AS distance
FROM services s
JOIN businesses b ON s.business_id = b.id
WHERE 
  s.is_active = true
  AND b.is_active = true
  AND to_tsvector('english', s.name || ' ' || COALESCE(s.description, '')) 
      @@ to_tsquery('english', $search_term)
  AND ($category_id IS NULL OR s.category_id = $category_id)
  AND ($min_price IS NULL OR s.price >= $min_price)
  AND ($max_price IS NULL OR s.price <= $max_price)
ORDER BY 
  distance ASC,
  b.overall_rating DESC
LIMIT $limit OFFSET $offset;
```

#### 4.5 Elasticsearch Integration (Optional, Advanced)
**Setup:**
- Deploy Elasticsearch cluster
- Sync data from PostgreSQL to Elasticsearch (using Logstash or custom sync)
- Use Elasticsearch for complex queries, aggregations, faceted search

**Benefits:**
- Advanced ranking algorithms (BM25, custom scoring)
- Faceted search (filter by multiple categories, price ranges)
- Aggregations (count by category, average price by location)
- Fuzzy matching, typo tolerance
- Real-time search analytics

---

### 5. Scheduling & Calendar Service

#### 5.1 Availability Management

**Weekly Availability Pattern:**
```sql
-- business_availability table stores weekly schedule
-- Each row = one day of week (0=Sunday, 6=Saturday)

-- Example: Business open Mon-Fri 9am-5pm
INSERT INTO business_availability (business_id, day_of_week, start_time, end_time, is_available)
VALUES
  ('business_uuid', 1, '09:00:00', '17:00:00', true), -- Monday
  ('business_uuid', 2, '09:00:00', '17:00:00', true), -- Tuesday
  -- ... etc
```

**Get Business Availability:**
```sql
SELECT * FROM business_availability 
WHERE business_id = $business_id 
ORDER BY day_of_week;
```

#### 5.2 Timezone Handling
**Storage Strategy:**
- Store all timestamps in UTC in database
- Store business timezone in business record:
  ```sql
  ALTER TABLE businesses ADD COLUMN timezone VARCHAR(50) DEFAULT 'America/New_York';
  ```
- Convert to business timezone for display:
  ```javascript
  // Backend: Convert UTC to business timezone
  const moment = require('moment-timezone');
  const businessTime = moment.utc(appointment_date_time)
    .tz(business.timezone)
    .format('YYYY-MM-DD HH:mm:ss');
  ```

**Frontend:**
- Display times in user's local timezone
- Or display in business timezone with timezone indicator

#### 5.3 Available Time Slots Calculation
```sql
-- Function to get available time slots for a date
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
BEGIN
  -- Get day of week (0=Sunday, 6=Saturday)
  v_day_of_week := EXTRACT(DOW FROM p_date);
  
  -- Get business availability for this day
  SELECT start_time, end_time INTO v_start_time, v_end_time
  FROM business_availability
  WHERE business_id = p_business_id
    AND day_of_week = v_day_of_week
    AND is_available = true;
  
  -- Check if business is closed (holiday)
  IF EXISTS (
    SELECT 1 FROM business_holidays
    WHERE business_id = p_business_id
      AND holiday_date = p_date
  ) THEN
    RETURN; -- No slots available
  END IF;
  
  -- Generate time slots
  v_current_slot := p_date + v_start_time;
  v_slot_duration := (p_service_duration + p_buffer_minutes) || ' minutes';
  
  WHILE v_current_slot + (p_service_duration || ' minutes')::INTERVAL <= p_date + v_end_time LOOP
    -- Check if slot conflicts with existing appointment
    IF NOT EXISTS (
      SELECT 1 FROM appointments
      WHERE business_id = p_business_id
        AND status = 'upcoming'
        AND appointment_date_time < v_current_slot + v_slot_duration
        AND appointment_date_time + (duration_minutes || ' minutes')::INTERVAL > v_current_slot
    ) THEN
      RETURN NEXT; -- Slot is available
    END IF;
    
    v_current_slot := v_current_slot + v_slot_duration;
  END LOOP;
  
  RETURN;
END;
$$ LANGUAGE plpgsql;
```

#### 5.4 Appointment Conflict Detection
```sql
-- Check for conflicts before creating appointment
CREATE OR REPLACE FUNCTION check_appointment_conflict(
  p_business_id UUID,
  p_appointment_time TIMESTAMP,
  p_duration_minutes INTEGER
) RETURNS BOOLEAN AS $$
DECLARE
  v_conflict_exists BOOLEAN;
BEGIN
  SELECT EXISTS (
    SELECT 1 FROM appointments
    WHERE business_id = p_business_id
      AND status = 'upcoming'
      AND (
        -- New appointment starts during existing appointment
        (appointment_date_time <= p_appointment_time 
         AND appointment_date_time + (duration_minutes || ' minutes')::INTERVAL > p_appointment_time)
        OR
        -- New appointment ends during existing appointment
        (appointment_date_time < p_appointment_time + (p_duration_minutes || ' minutes')::INTERVAL
         AND appointment_date_time + (duration_minutes || ' minutes')::INTERVAL >= p_appointment_time + (p_duration_minutes || ' minutes')::INTERVAL)
        OR
        -- New appointment completely contains existing appointment
        (p_appointment_time <= appointment_date_time
         AND p_appointment_time + (p_duration_minutes || ' minutes')::INTERVAL >= appointment_date_time + (duration_minutes || ' minutes')::INTERVAL)
      )
  ) INTO v_conflict_exists;
  
  RETURN v_conflict_exists;
END;
$$ LANGUAGE plpgsql;
```

#### 5.5 Recurring Availability Patterns
**Support for recurring patterns:**
- Weekly pattern (default): Same hours every week
- Custom weekly pattern: Different hours for different weeks
- Monthly pattern: Specific days of month
- Date range availability: Available from X to Y date

**Implementation:**
```sql
-- Add pattern type to availability
ALTER TABLE business_availability 
ADD COLUMN pattern_type VARCHAR(20) DEFAULT 'weekly',
ADD COLUMN valid_from DATE,
ADD COLUMN valid_until DATE;

-- Pattern types: 'weekly', 'monthly', 'date_range'
```

#### 5.6 Holiday/Vacation Blocking
```sql
-- business_holidays table already exists
-- Add single date or date range

-- Single date
INSERT INTO business_holidays (business_id, holiday_date, reason)
VALUES ('business_uuid', '2024-12-25', 'Christmas Day');

-- Date range (vacation)
INSERT INTO business_holidays (business_id, holiday_date, reason)
VALUES 
  ('business_uuid', '2024-07-01', 'Summer Vacation Start'),
  ('business_uuid', '2024-07-07', 'Summer Vacation End');
```

**Check if date is blocked:**
```sql
SELECT EXISTS (
  SELECT 1 FROM business_holidays
  WHERE business_id = $business_id
    AND holiday_date = $date
) AS is_blocked;
```

#### 5.7 Buffer Time Between Appointments
**Implementation:**
- Add `buffer_minutes` column to businesses table
- Include buffer in time slot calculation
- Ensure minimum gap between appointments

```sql
ALTER TABLE businesses 
ADD COLUMN buffer_minutes INTEGER DEFAULT 15;

-- In slot calculation, add buffer:
v_slot_duration := (p_service_duration + business.buffer_minutes) || ' minutes';
```

#### 5.8 Calendar View API
**Backend Endpoint:**
```
GET /api/v1/businesses/me/appointments/calendar?start_date=2024-12-01&end_date=2024-12-31
```

**Response:**
```json
{
  "appointments": [
    {
      "id": "uuid",
      "date": "2024-12-25",
      "time": "14:00:00",
      "appointment_date_time": "2024-12-25T14:00:00Z",
      "customer_name": "John Doe",
      "customer_phone": "+1234567890",
      "services": [
        { "name": "Haircut", "duration": 60, "price": 45.00 }
      ],
      "total_price": 45.00,
      "status": "upcoming",
      "customer_notes": "Please use organic products"
    }
  ],
  "availability": {
    "2024-12-25": {
      "is_available": true,
      "hours": { "start": "09:00:00", "end": "17:00:00" }
    }
  },
  "holidays": ["2024-12-25"]
}
```

---

## API Endpoints

### 1. Authentication & User Management

**Note:** With Supabase Auth, most authentication can be handled directly by the Supabase client on the frontend. Backend endpoints are optional for custom logic or additional validation.

#### 1.1 User Registration
**Option A: Direct Supabase (Recommended)**
```javascript
// Frontend: Use Supabase client directly
const { data, error } = await supabase.auth.signUp({
  email: 'user@example.com',
  password: 'securePassword123',
  phone: '+1234567890',
  options: {
    data: {
      first_name: 'John',
      last_name: 'Doe',
      user_type: 'customer' // or 'business'
    }
  }
});
```

**Option B: Backend Endpoint (if custom validation needed)**
```
POST /api/v1/auth/register
```
**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "securePassword123",
  "first_name": "John",
  "last_name": "Doe",
  "phone": "+1234567890",
  "user_type": "customer" | "business"
}
```
**Backend Logic:**
1. Validate input
2. Call Supabase: `supabase.auth.admin.createUser()` or forward to Supabase
3. Create user record in public.users table with user_type
4. Return Supabase session tokens

**Response:**
```json
{
  "user": {
    "id": "uuid",
    "email": "user@example.com",
    "first_name": "John",
    "last_name": "Doe",
    "user_type": "customer",
    "is_verified": false
  },
  "session": {
    "access_token": "jwt_token",
    "refresh_token": "refresh_token",
    "expires_at": 1234567890
  }
}
```

#### 1.2 User Login
**Option A: Direct Supabase (Recommended)**
```javascript
// Frontend
const { data, error } = await supabase.auth.signInWithPassword({
  email: 'user@example.com',
  password: 'securePassword123'
});
```

**Option B: Backend Endpoint**
```
POST /api/v1/auth/login
```
**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "securePassword123"
}
```

#### 1.3 Phone Verification (SMS OTP)
**Request OTP:**
```javascript
// Frontend: Direct Supabase
const { data, error } = await supabase.auth.signInWithOtp({
  phone: '+1234567890'
});
```

**Verify OTP:**
```javascript
// Frontend
const { data, error } = await supabase.auth.verifyOtp({
  phone: '+1234567890',
  token: '123456',
  type: 'sms'
});
```

**Backend Endpoint (if needed):**
```
POST /api/v1/auth/phone/request-otp
Request: { "phone": "+1234567890" }

POST /api/v1/auth/phone/verify-otp
Request: { "phone": "+1234567890", "token": "123456" }
```

#### 1.4 Refresh Token
**Option A: Direct Supabase (Automatic)**
```javascript
// Supabase client automatically refreshes tokens
const { data, error } = await supabase.auth.refreshSession();
```

**Option B: Backend Endpoint**
```
POST /api/v1/auth/refresh
```
**Request Body:**
```json
{
  "refresh_token": "refresh_token"
}
```

#### 1.5 Logout
**Option A: Direct Supabase**
```javascript
// Frontend
await supabase.auth.signOut();
```

**Option B: Backend Endpoint**
```
POST /api/v1/auth/logout
```
**Headers:** `Authorization: Bearer {access_token}`
**Backend Logic:** Revoke refresh token in Supabase

#### 1.6 Password Reset Request
**Option A: Direct Supabase**
```javascript
// Frontend
await supabase.auth.resetPasswordForEmail('user@example.com', {
  redirectTo: 'https://app.stylecity.com/reset-password'
});
```

**Option B: Backend Endpoint**
```
POST /api/v1/auth/password-reset/request
```
**Request Body:**
```json
{
  "email": "user@example.com"
}
```

#### 1.7 Password Reset Confirm
**Option A: Direct Supabase**
```javascript
// Frontend: After user clicks reset link
await supabase.auth.updateUser({
  password: 'newSecurePassword123'
});
```

**Option B: Backend Endpoint**
```
POST /api/v1/auth/password-reset/confirm
```
**Request Body:**
```json
{
  "token": "reset_token_from_email",
  "new_password": "newSecurePassword123"
}
```

#### 1.8 Email Verification
**Option A: Direct Supabase**
```javascript
// Frontend: After user clicks verification link
// Supabase automatically verifies on link click
// Or manually:
await supabase.auth.verifyOtp({
  email: 'user@example.com',
  token: 'verification_token',
  type: 'email'
});
```

**Option B: Backend Endpoint**
```
POST /api/v1/auth/verify-email
```
**Request Body:**
```json
{
  "token": "verification_token"
}
```

#### 1.9 Get Current User
```
GET /api/v1/users/me
```
**Headers:** `Authorization: Bearer {access_token}`
**Backend Logic:**
1. Verify JWT token with Supabase
2. Extract user ID from token
3. Query public.users table
4. Return user profile with user_type

**Response:**
```json
{
  "id": "uuid",
  "email": "user@example.com",
  "first_name": "John",
  "last_name": "Doe",
  "phone": "+1234567890",
  "phone_verified": true,
  "email_verified": true,
  "user_type": "customer",
  "profile_image_url": "https://...",
  "created_at": "2024-01-01T00:00:00Z"
}
```

#### 1.10 Update User Profile
```
PATCH /api/v1/users/me
```
**Headers:** `Authorization: Bearer {access_token}`
**Request Body:**
```json
{
  "first_name": "John",
  "last_name": "Doe",
  "phone": "+1234567890",
  "profile_image_url": "https://..."
}
```

---

### 2. Business Management

#### 2.1 Create Business Profile
```
POST /api/v1/businesses
```
**Headers:** `Authorization: Bearer {access_token}` (business user only)
**Request Body:**
```json
{
  "business_name": "Style Salon",
  "business_phone": "+1234567890",
  "business_address": "123 Main St, City, State 12345",
  "business_bio": "Professional beauty services",
  "latitude": 40.7128,
  "longitude": -74.0060,
  "profile_image_url": "https://..."
}
```

#### 2.2 Get Business Profile
```
GET /api/v1/businesses/:business_id
```
**Response includes:**
- Business details
- Overall rating and total reviews
- Services count
- Categories

#### 2.3 Update Business Profile
```
PATCH /api/v1/businesses/:business_id
```
**Headers:** `Authorization: Bearer {access_token}` (business owner only)

#### 2.4 Get My Business Profile (for business owner)
```
GET /api/v1/businesses/me
```
**Headers:** `Authorization: Bearer {access_token}` (business user only)

#### 2.5 Search Businesses
```
GET /api/v1/businesses/search
```
**Query Parameters:**
- `latitude` (required): User's latitude
- `longitude` (required): User's longitude
- `radius` (optional, default: 10): Search radius in miles/km
- `category` (optional): Filter by service category ID
- `min_rating` (optional): Minimum rating filter
- `search` (optional): Text search for business name
- `page` (optional, default: 1): Page number
- `limit` (optional, default: 20): Results per page
- `sort` (optional): `distance`, `rating`, `reviews` (default: distance)

**Response:**
```json
{
  "businesses": [
    {
      "id": "uuid",
      "business_name": "Style Salon",
      "distance": 2.5,
      "overall_rating": 4.5,
      "total_reviews": 120,
      "profile_image_url": "https://...",
      "categories": ["Haircut", "Makeup"]
    }
  ],
  "pagination": {
    "page": 1,
    "limit": 20,
    "total": 45,
    "total_pages": 3
  }
}
```

**Note:** Distance calculation using Haversine formula or PostGIS.

---

### 3. Services Management

#### 3.1 Create Service
```
POST /api/v1/businesses/:business_id/services
```
**Headers:** `Authorization: Bearer {access_token}` (business owner only)
**Request Body:**
```json
{
  "category_id": "uuid",
  "name": "Haircut & Styling",
  "description": "Professional haircut with styling",
  "price": 45.00,
  "duration_minutes": 60,
  "main_image_url": "https://...",
  "gallery_images": [
    "https://...",
    "https://..."
  ]
}
```

#### 3.2 Get Service Details
```
GET /api/v1/services/:service_id
```

#### 3.3 Update Service
```
PATCH /api/v1/services/:service_id
```
**Headers:** `Authorization: Bearer {access_token}` (business owner only)

#### 3.4 Delete Service
```
DELETE /api/v1/services/:service_id
```
**Headers:** `Authorization: Bearer {access_token}` (business owner only)

#### 3.5 Get Business Services
```
GET /api/v1/businesses/:business_id/services
```

#### 3.6 Get Services by Category
```
GET /api/v1/services?category_id=uuid&latitude=40.7128&longitude=-74.0060&radius=10
```

#### 3.7 Get Service Categories
```
GET /api/v1/service-categories
```

---

### 4. Appointments

#### 4.1 Create Appointment
```
POST /api/v1/appointments
```
**Headers:** `Authorization: Bearer {access_token}` (customer only)
**Request Body:**
```json
{
  "business_id": "uuid",
  "appointment_date_time": "2024-12-25T14:00:00Z",
  "service_ids": ["uuid1", "uuid2"],
  "customer_notes": "Please use organic products"
}
```
**Business Logic:**
- Validate business availability for the requested time
- Check for conflicts with existing appointments
- Calculate total price from services
- Create appointment with status 'upcoming'

#### 4.2 Get Appointment Details
```
GET /api/v1/appointments/:appointment_id
```
**Headers:** `Authorization: Bearer {access_token}` (customer or business owner)

#### 4.3 Get Customer Appointments
```
GET /api/v1/appointments/me
```
**Headers:** `Authorization: Bearer {access_token}` (customer only)
**Query Parameters:**
- `status` (optional): `upcoming`, `completed`, `cancelled`
- `page`, `limit`

#### 4.4 Get Business Appointments
```
GET /api/v1/businesses/me/appointments
```
**Headers:** `Authorization: Bearer {access_token}` (business owner only)
**Query Parameters:**
- `status` (optional): `upcoming`, `completed`, `cancelled`
- `date` (optional): Filter by date (YYYY-MM-DD)
- `view` (optional): `list`, `calendar` (affects response format)
- `page`, `limit`

#### 4.5 Update Appointment Status
```
PATCH /api/v1/appointments/:appointment_id/status
```
**Headers:** `Authorization: Bearer {access_token}` (customer or business owner)
**Request Body:**
```json
{
  "status": "cancelled",
  "cancellation_reason": "Customer request"
}
```
**Business Logic:**
- Customers can cancel their own appointments
- Businesses can cancel or mark as completed
- Update `cancelled_at` or `completed_at` timestamps

#### 4.6 Get Appointment Calendar View
```
GET /api/v1/businesses/me/appointments/calendar
```
**Headers:** `Authorization: Bearer {access_token}` (business owner only)
**Query Parameters:**
- `start_date` (required): YYYY-MM-DD
- `end_date` (required): YYYY-MM-DD

**Response:**
```json
{
  "appointments": [
    {
      "id": "uuid",
      "appointment_date_time": "2024-12-25T14:00:00Z",
      "customer_name": "John Doe",
      "services": ["Haircut", "Styling"],
      "total_price": 45.00,
      "status": "upcoming"
    }
  ]
}
```

---

### 5. Reviews & Ratings

#### 5.1 Create Review
```
POST /api/v1/reviews
```
**Headers:** `Authorization: Bearer {access_token}` (customer only)
**Request Body:**
```json
{
  "business_id": "uuid",
  "appointment_id": "uuid", // Optional but recommended
  "rating": 4.5,
  "title": "Great service!",
  "comment": "The stylist was professional and friendly.",
  "location": "New York, NY"
}
```
**Business Logic:**
- Validate customer had a completed appointment with the business
- Update business overall_rating and total_reviews (via trigger)
- Send notification to business owner

#### 5.2 Get Business Reviews
```
GET /api/v1/businesses/:business_id/reviews
```
**Query Parameters:**
- `page`, `limit`
- `rating` (optional): Filter by rating (1-5)
- `sort` (optional): `newest`, `oldest`, `highest`, `lowest`

#### 5.3 Get Review Details
```
GET /api/v1/reviews/:review_id
```

#### 5.4 Update Review
```
PATCH /api/v1/reviews/:review_id
```
**Headers:** `Authorization: Bearer {access_token}` (review author only)
**Business Logic:**
- Set `is_edited` flag to true
- Update `edited_at` timestamp

#### 5.5 Delete Review
```
DELETE /api/v1/reviews/:review_id
```
**Headers:** `Authorization: Bearer {access_token}` (review author only)
**Business Logic:**
- Soft delete: Set `is_visible` to false
- Recalculate business ratings

#### 5.6 Business Response to Review
```
POST /api/v1/reviews/:review_id/response
```
**Headers:** `Authorization: Bearer {access_token}` (business owner only)
**Request Body:**
```json
{
  "response": "Thank you for your feedback! We're glad you enjoyed your visit."
}
```
**Note:** Add `business_response` and `business_response_at` columns to reviews table if not present.

#### 5.7 Get Business Rating Breakdown
```
GET /api/v1/businesses/:business_id/ratings
```
**Response:**
```json
{
  "overall_rating": 4.5,
  "total_reviews": 120,
  "rating_breakdown": {
    "5": 60,
    "4": 40,
    "3": 15,
    "2": 3,
    "1": 2
  }
}
```

---

### 6. Availability & Scheduling

#### 6.1 Set Business Availability
```
POST /api/v1/businesses/me/availability
```
**Headers:** `Authorization: Bearer {access_token}` (business owner only)
**Request Body:**
```json
{
  "schedule": [
    {
      "day_of_week": 1, // Monday (0=Sunday, 1=Monday, etc.)
      "start_time": "09:00:00",
      "end_time": "17:00:00",
      "is_available": true
    },
    {
      "day_of_week": 2,
      "start_time": "09:00:00",
      "end_time": "17:00:00",
      "is_available": true
    }
    // ... for all days
  ]
}
```

#### 6.2 Get Business Availability
```
GET /api/v1/businesses/:business_id/availability
```

#### 6.3 Add Holiday/Unavailable Date
```
POST /api/v1/businesses/me/holidays
```
**Headers:** `Authorization: Bearer {access_token}` (business owner only)
**Request Body:**
```json
{
  "holiday_date": "2024-12-25",
  "reason": "Christmas Day"
}
```

#### 6.4 Get Available Time Slots
```
GET /api/v1/businesses/:business_id/available-slots
```
**Query Parameters:**
- `date` (required): YYYY-MM-DD
- `service_duration` (required): Duration in minutes

**Response:**
```json
{
  "available_slots": [
    "2024-12-25T09:00:00Z",
    "2024-12-25T09:30:00Z",
    "2024-12-25T10:00:00Z"
  ]
}
```
**Business Logic:**
- Check business availability for the day
- Check for holidays
- Check existing appointments
- Consider service duration
- Return available time slots (e.g., every 30 minutes)

---

### 7. Favorites

#### 7.1 Add to Favorites
```
POST /api/v1/favorites
```
**Headers:** `Authorization: Bearer {access_token}` (customer only)
**Request Body:**
```json
{
  "business_id": "uuid"
}
```

#### 7.2 Remove from Favorites
```
DELETE /api/v1/favorites/:business_id
```
**Headers:** `Authorization: Bearer {access_token}` (customer only)

#### 7.3 Get Customer Favorites
```
GET /api/v1/favorites
```
**Headers:** `Authorization: Bearer {access_token}` (customer only)
**Query Parameters:**
- `page`, `limit`

---

### 8. Payments

#### 8.1 Add Payment Method
```
POST /api/v1/payment-methods
```
**Headers:** `Authorization: Bearer {access_token}` (customer only)
**Request Body:**
```json
{
  "payment_type": "card",
  "stripe_payment_method_id": "pm_xxx",
  "is_default": true
}
```
**Business Logic:**
- Integrate with Stripe to create payment method
- Store payment method reference
- If `is_default` is true, set other methods to false

#### 8.2 Get Payment Methods
```
GET /api/v1/payment-methods
```
**Headers:** `Authorization: Bearer {access_token}` (customer only)

#### 8.3 Delete Payment Method
```
DELETE /api/v1/payment-methods/:payment_method_id
```
**Headers:** `Authorization: Bearer {access_token}` (customer only)

#### 8.4 Process Payment
```
POST /api/v1/appointments/:appointment_id/payment
```
**Headers:** `Authorization: Bearer {access_token}` (customer only)
**Request Body:**
```json
{
  "payment_method_id": "uuid",
  "tip_amount": 10.00
}
```
**Business Logic:**
- Create Stripe Payment Intent
- Process payment
- Create transaction record
- Update appointment status if needed
- Send confirmation email

#### 8.5 Get Transaction History
```
GET /api/v1/transactions
```
**Headers:** `Authorization: Bearer {access_token}` (customer or business owner)
**Query Parameters:**
- `page`, `limit`
- `status` (optional): `pending`, `completed`, `failed`, `refunded`

---

### 9. Location & Addresses

#### 9.1 Add Customer Address
```
POST /api/v1/addresses
```
**Headers:** `Authorization: Bearer {access_token}` (customer only)
**Request Body:**
```json
{
  "address_label": "Home",
  "street_address": "123 Main St",
  "city": "New York",
  "state": "NY",
  "zip_code": "10001",
  "country": "USA",
  "latitude": 40.7128,
  "longitude": -74.0060,
  "is_default": true
}
```

#### 9.2 Get Customer Addresses
```
GET /api/v1/addresses
```
**Headers:** `Authorization: Bearer {access_token}` (customer only)

#### 9.3 Update Address
```
PATCH /api/v1/addresses/:address_id
```
**Headers:** `Authorization: Bearer {access_token}` (customer only)

#### 9.4 Delete Address
```
DELETE /api/v1/addresses/:address_id
```
**Headers:** `Authorization: Bearer {access_token}` (customer only)

#### 9.5 Geocode Address
```
POST /api/v1/geocode
```
**Request Body:**
```json
{
  "address": "123 Main St, New York, NY 10001"
}
```
**Response:**
```json
{
  "latitude": 40.7128,
  "longitude": -74.0060,
  "formatted_address": "123 Main St, New York, NY 10001, USA"
}
```

---

### 10. Notifications

#### 10.1 Get Notifications
```
GET /api/v1/notifications
```
**Headers:** `Authorization: Bearer {access_token}`
**Query Parameters:**
- `is_read` (optional): `true`, `false`
- `page`, `limit`

#### 10.2 Mark Notification as Read
```
PATCH /api/v1/notifications/:notification_id/read
```
**Headers:** `Authorization: Bearer {access_token}`

#### 10.3 Mark All Notifications as Read
```
PATCH /api/v1/notifications/read-all
```
**Headers:** `Authorization: Bearer {access_token}`

#### 10.4 Get Unread Count
```
GET /api/v1/notifications/unread-count
```
**Headers:** `Authorization: Bearer {access_token}`

---

### 11. Media & File Upload

#### 11.1 Request Presigned Upload URL
```
POST /api/v1/media/upload-url
```
**Headers:** `Authorization: Bearer {access_token}`
**Request Body:**
```json
{
  "file_type": "profile_image" | "service_main" | "service_gallery" | "business_gallery",
  "entity_type": "user" | "business" | "service",
  "entity_id": "uuid",
  "file_name": "photo.jpg",
  "content_type": "image/jpeg" | "image/png" | "image/webp",
  "file_size": 1024000
}
```
**Response:**
```json
{
  "upload_url": "https://s3.amazonaws.com/stylecity-media/...",
  "fields": {
    "key": "profiles/users/uuid/profile.jpg",
    "Content-Type": "image/jpeg",
    "x-amz-algorithm": "AWS4-HMAC-SHA256",
    // ... other S3 form fields
  },
  "file_key": "profiles/users/uuid/profile.jpg",
  "expires_in": 300
}
```
**Business Logic:**
- Validate file type and size (max 10MB)
- Generate unique file key based on entity type and ID
- Create presigned POST URL for S3 (5-minute expiration)
- Return upload URL and form fields

#### 11.2 Upload Image Directly to S3
**Frontend:** Upload directly to S3 using presigned URL
```javascript
// Frontend implementation
const formData = new FormData();
Object.entries(response.fields).forEach(([key, value]) => {
  formData.append(key, value);
});
formData.append('file', file);

const uploadResponse = await fetch(response.upload_url, {
  method: 'POST',
  body: formData
});
```

#### 11.3 Confirm Upload & Process Image
```
POST /api/v1/media/confirm-upload
```
**Headers:** `Authorization: Bearer {access_token}`
**Request Body:**
```json
{
  "file_key": "profiles/users/uuid/profile.jpg",
  "file_type": "profile_image",
  "entity_type": "user",
  "entity_id": "uuid"
}
```
**Backend Logic:**
1. Verify file exists in S3
2. Trigger Lambda function for image processing (or process synchronously)
3. Generate image variants (thumb, small, medium, large)
4. Store image URLs in database
5. Return final image URLs

**Response:**
```json
{
  "file_id": "uuid",
  "original_url": "https://cdn.stylecity.com/profiles/users/uuid/profile.jpg",
  "thumbnail_url": "https://cdn.stylecity.com/profiles/users/uuid/profile_thumb.webp",
  "small_url": "https://cdn.stylecity.com/profiles/users/uuid/profile_small.webp",
  "medium_url": "https://cdn.stylecity.com/profiles/users/uuid/profile_medium.webp",
  "large_url": "https://cdn.stylecity.com/profiles/users/uuid/profile_large.webp"
}
```

#### 11.4 Get Image URLs
```
GET /api/v1/media/:file_id
```
**Response:** Returns all image variant URLs

#### 11.5 Delete Image
```
DELETE /api/v1/media/:file_id
```
**Headers:** `Authorization: Bearer {access_token}`
**Backend Logic:**
1. Verify user owns the entity
2. Delete all image variants from S3 (original + all sizes)
3. Invalidate CDN cache
4. Update database records
5. Remove from media_files table

#### 11.6 Alternative: Direct Upload Endpoint (if presigned URLs not preferred)
```
POST /api/v1/media/upload
```
**Headers:** `Authorization: Bearer {access_token}`
**Content-Type:** `multipart/form-data`
**Form Data:**
- `file`: Image file
- `file_type`: `profile_image`, `service_main`, `service_gallery`, `business_gallery`
- `entity_type`: `user`, `business`, `service`
- `entity_id`: UUID

**Backend Logic:**
1. Receive file upload
2. Validate file (type, size)
3. Upload to S3
4. Trigger image processing
5. Store URLs in database
6. Return image URLs

**Note:** This approach requires backend to handle file upload, which may be slower for large files. Presigned URL approach (11.1-11.3) is recommended for better performance.

---

## Business Logic & Rules

### Appointment Booking
1. **Availability Check:**
   - Verify business is open on requested day
   - Check business availability hours
   - Check for holidays/unavailable dates
   - Verify no conflicting appointments
   - Ensure sufficient time between appointments (buffer time)

2. **Price Calculation:**
   - Sum all selected service prices
   - Apply any discounts/promotions
   - Add taxes if applicable

3. **Status Transitions:**
   - `upcoming` → `completed` (by business or auto after appointment time)
   - `upcoming` → `cancelled` (by customer or business)
   - Cannot transition from `completed` or `cancelled`

### Reviews
1. **Review Eligibility:**
   - Customer must have at least one completed appointment with the business
   - One review per appointment (optional but recommended)
   - Can edit review within 30 days

2. **Rating Calculation:**
   - Automatically update business `overall_rating` when review is created/updated/deleted
   - Use database trigger for real-time updates

### Distance Calculation
- Use Haversine formula or PostGIS for distance calculations
- Return distance in miles or kilometers
- Support radius-based searches

### Search & Filtering
- Full-text search on business names, descriptions
- Filter by service categories
- Filter by rating
- Sort by distance, rating, or number of reviews
- Pagination for all list endpoints

---

## Security Requirements

### Authentication & Authorization
- JWT tokens with secure secret keys
- Token expiration and refresh mechanism
- Role-based access control (customer vs business)
- Resource ownership validation (users can only access their own data)

### Data Validation
- Input validation on all endpoints
- SQL injection prevention (use parameterized queries)
- XSS prevention
- Rate limiting on authentication endpoints

### Payment Security
- PCI DSS compliance considerations
- Never store full credit card numbers
- Use Stripe for secure payment processing
- Validate payment amounts server-side

---

## Performance Requirements

### Response Times
- Authentication endpoints: < 200ms
- Search endpoints: < 500ms
- List endpoints: < 300ms
- Detail endpoints: < 200ms

### Caching Strategy
- Cache business ratings (Redis, 5-10 min TTL)
- Cache service categories (Redis, 1 hour TTL)
- Cache business availability (Redis, 15 min TTL)
- Cache search results (Redis, 5 min TTL)

### Database Optimization
- Index all foreign keys
- Index frequently queried columns (email, user_type, status, dates)
- Use database connection pooling
- Consider read replicas for heavy read operations

---

## Error Handling

### Standard Error Response Format
```json
{
  "error": {
    "code": "ERROR_CODE",
    "message": "Human-readable error message",
    "details": {} // Optional additional details
  }
}
```

### Common Error Codes
- `AUTH_REQUIRED`: Authentication required
- `AUTH_INVALID`: Invalid credentials
- `AUTH_EXPIRED`: Token expired
- `FORBIDDEN`: Insufficient permissions
- `NOT_FOUND`: Resource not found
- `VALIDATION_ERROR`: Input validation failed
- `CONFLICT`: Resource conflict (e.g., duplicate email)
- `PAYMENT_FAILED`: Payment processing failed
- `UNAVAILABLE`: Business/service unavailable
- `SERVER_ERROR`: Internal server error

---

## Webhooks & Events

### Payment Webhooks (Stripe)
- Handle payment success/failure events
- Update transaction status
- Send notifications

### Appointment Events
- Appointment created → Notify business
- Appointment cancelled → Notify both parties
- Appointment completed → Allow review

---

## Testing Requirements

### Unit Tests
- Business logic functions
- Data validation
- Utility functions

### Integration Tests
- API endpoint testing
- Database operations
- Third-party service integrations (mocked)

### E2E Tests
- Complete user flows (registration → booking → review)
- Payment processing flows

---

## Deployment Considerations

### Environment Variables
- **Database:**
  - `DATABASE_URL`: PostgreSQL connection string
  - `SUPABASE_URL`: Supabase project URL
  - `SUPABASE_ANON_KEY`: Supabase anonymous key (for client)
  - `SUPABASE_SERVICE_ROLE_KEY`: Supabase service role key (for backend)
- **Authentication:**
  - `JWT_SECRET`: JWT signing secret (if using custom JWT)
  - `JWT_EXPIRES_IN`: Token expiration time
- **Storage:**
  - `AWS_ACCESS_KEY_ID`: AWS access key
  - `AWS_SECRET_ACCESS_KEY`: AWS secret key
  - `AWS_S3_BUCKET_NAME`: S3 bucket name
  - `AWS_REGION`: AWS region
  - `CDN_DOMAIN`: CloudFront/CDN domain
- **Location Services:**
  - `GOOGLE_MAPS_API_KEY`: Google Maps Platform API key
  - `GOOGLE_MAPS_API_KEY_FRONTEND`: Frontend API key (with restrictions)
- **Payment:**
  - `STRIPE_SECRET_KEY`: Stripe secret key
  - `STRIPE_PUBLISHABLE_KEY`: Stripe publishable key
  - `STRIPE_WEBHOOK_SECRET`: Stripe webhook signing secret
- **Email/SMS:**
  - `SENDGRID_API_KEY`: SendGrid API key (or AWS SES, Mailgun)
  - `TWILIO_ACCOUNT_SID`: Twilio account SID (for SMS)
  - `TWILIO_AUTH_TOKEN`: Twilio auth token
- **Other:**
  - `REDIS_URL`: Redis connection string
  - `NODE_ENV`: Environment (development, production)
  - `API_BASE_URL`: Base URL for API
  - `FRONTEND_URL`: Frontend URL for CORS and redirects

### Monitoring & Logging
- Application logging (structured logs)
- Error tracking (Sentry, Rollbar)
- Performance monitoring (New Relic, DataDog)
- Database query monitoring

### Backup & Recovery
- Daily database backups
- S3 bucket versioning for media files
- Disaster recovery plan

---

## Future Enhancements

1. **Real-time Features:**
   - WebSocket support for live appointment updates
   - Real-time chat between customers and businesses

2. **Advanced Search:**
   - Elasticsearch integration for full-text search
   - Machine learning-based recommendations

3. **Analytics:**
   - Business analytics dashboard
   - Revenue tracking
   - Popular services tracking

4. **Marketing:**
   - Promotional codes/discounts
   - Referral program
   - Email marketing campaigns

5. **Multi-language Support:**
   - i18n for API responses
   - Localized content

---

## API Versioning

- Current version: `v1`
- Use URL versioning: `/api/v1/`
- Maintain backward compatibility when possible
- Deprecate old versions with sufficient notice

---

## Documentation

- API documentation using OpenAPI/Swagger
- Postman collection for testing
- Code comments and inline documentation
- Architecture decision records (ADRs)
