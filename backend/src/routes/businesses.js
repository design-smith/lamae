import express from 'express';
import { supabaseAdmin } from '../config/supabase.js';
import { authenticate } from '../middleware/auth.js';

const router = express.Router();

/**
 * GET /api/v1/businesses
 * Get all active businesses (for customer home page)
 * Query params: 
 *   - limit (optional): number of results
 *   - offset (optional): pagination offset
 *   - latitude, longitude (optional): for distance calculation
 */
router.get('/', async (req, res) => {
  try {
    const { limit = 20, offset = 0, latitude, longitude } = req.query;

    // Get all active businesses with their details
    let query = supabaseAdmin
      .from('business_details_view')
      .select('*')
      .eq('is_active', true)
      .order('overall_rating', { ascending: false, nullsFirst: false })
      .order('total_reviews', { ascending: false })
      .range(parseInt(offset), parseInt(offset) + parseInt(limit) - 1);

    const { data: businesses, error: businessesError } = await query;

    if (businessesError) {
      console.error('Error fetching businesses:', businessesError);
      return res.status(500).json({
        error: {
          code: 'DATABASE_ERROR',
          message: 'Failed to fetch businesses.'
        }
      });
    }

    res.json({
      businesses: businesses || [],
      count: businesses?.length || 0
    });
  } catch (error) {
    console.error('Error in GET /businesses:', error);
    res.status(500).json({
      error: {
        code: 'SERVER_ERROR',
        message: 'An unexpected error occurred.'
      }
    });
  }
});

/**
 * POST /api/v1/businesses
 * Create a new business profile for the authenticated user
 */
router.post('/', authenticate, async (req, res) => {
  try {
    const userId = req.userId;
    const { 
      business_name, 
      address, 
      city,
      state,
      zip_code,
      phone, 
      description,
      latitude,
      longitude,
      services,
      availability
    } = req.body;

    // Validate required fields
    if (!business_name || !address) {
      return res.status(400).json({
        error: {
          code: 'VALIDATION_ERROR',
          message: 'Business name and address are required.'
        }
      });
    }

    // Check if user already has a business
    const { data: existingBusiness } = await supabaseAdmin
      .from('businesses')
      .select('id')
      .eq('user_id', userId)
      .single();

    if (existingBusiness) {
      return res.status(409).json({
        error: {
          code: 'BUSINESS_EXISTS',
          message: 'You already have a business profile.'
        }
      });
    }

    // Create the business
    const { data: business, error: businessError } = await supabaseAdmin
      .from('businesses')
      .insert({
        user_id: userId,
        business_name,
        address,
        city: city || null,
        state: state || null,
        zip_code: zip_code || null,
        phone: phone || null,
        description: description || null,
        latitude: latitude || null,
        longitude: longitude || null,
        is_active: true
      })
      .select()
      .single();

    if (businessError) {
      console.error('Error creating business:', businessError);
      return res.status(500).json({
        error: {
          code: 'DATABASE_ERROR',
          message: 'Failed to create business profile.'
        }
      });
    }

    // If services are provided, create them
    if (services && Array.isArray(services) && services.length > 0) {
      const servicesToInsert = services.map((service, index) => ({
        business_id: business.id,
        name: service.name,
        description: service.description || null,
        duration_minutes: service.duration_minutes || 60,
        price: service.price || 0,
        category_id: service.category_id || null,
        display_order: index,
        is_active: true
      }));

      const { error: servicesError } = await supabaseAdmin
        .from('services')
        .insert(servicesToInsert);

      if (servicesError) {
        console.error('Error creating services:', servicesError);
        // Don't fail the whole request, just log it
      }
    }

    // If availability is provided, create it
    if (availability && Array.isArray(availability) && availability.length > 0) {
      const dayMap = {
        'Sunday': 0, 'Monday': 1, 'Tuesday': 2, 'Wednesday': 3,
        'Thursday': 4, 'Friday': 5, 'Saturday': 6
      };

      const availabilityToInsert = availability
        .filter(a => a.isAvailable && a.startTime && a.endTime)
        .map(a => ({
          business_id: business.id,
          day_of_week: dayMap[a.day] ?? 0,
          start_time: a.startTime,
          end_time: a.endTime,
          is_available: true
        }));

      if (availabilityToInsert.length > 0) {
        const { error: availabilityError } = await supabaseAdmin
          .from('business_availability')
          .insert(availabilityToInsert);

        if (availabilityError) {
          console.error('Error creating availability:', availabilityError);
          // Don't fail the whole request, just log it
        }
      }
    }

    console.log('✅ Business created successfully:', business.id);

    res.status(201).json({
      business,
      message: 'Business profile created successfully.'
    });
  } catch (error) {
    console.error('Error in POST /businesses:', error);
    res.status(500).json({
      error: {
        code: 'SERVER_ERROR',
        message: 'An unexpected error occurred.'
      }
    });
  }
});

/**
 * GET /api/v1/businesses/me
 * Get current business profile details
 */
router.get('/me', authenticate, async (req, res) => {
  try {
    const userId = req.userId;

    // Get business details from business_details_view
    const { data: business, error: businessError } = await supabaseAdmin
      .from('business_details_view')
      .select('*')
      .eq('user_id', userId)
      .single();

    if (businessError || !business) {
      return res.status(404).json({
        error: {
          code: 'BUSINESS_NOT_FOUND',
          message: 'Business profile not found. Please complete your business setup.'
        }
      });
    }

    res.json(business);
  } catch (error) {
    console.error('Error in GET /businesses/me:', error);
    res.status(500).json({
      error: {
        code: 'SERVER_ERROR',
        message: 'An unexpected error occurred.'
      }
    });
  }
});

/**
 * GET /api/v1/businesses/me/services
 * Get all services for the current business
 */
router.get('/me/services', authenticate, async (req, res) => {
  try {
    const userId = req.userId;

    // Get the business ID for this user
    const { data: business, error: businessError } = await supabaseAdmin
      .from('businesses')
      .select('id')
      .eq('user_id', userId)
      .single();

    if (businessError || !business) {
      return res.status(404).json({
        error: {
          code: 'BUSINESS_NOT_FOUND',
          message: 'Business profile not found.'
        }
      });
    }

    // Get services for this business
    const { data: services, error: servicesError } = await supabaseAdmin
      .from('service_details_view')
      .select('*')
      .eq('business_id', business.id)
      .eq('is_active', true)
      .order('display_order', { ascending: true });

    if (servicesError) {
      console.error('Error fetching services:', servicesError);
      return res.status(500).json({
        error: {
          code: 'DATABASE_ERROR',
          message: 'Failed to fetch services.'
        }
      });
    }

    res.json({
      services: services || [],
      count: services?.length || 0
    });
  } catch (error) {
    console.error('Error in GET /businesses/me/services:', error);
    res.status(500).json({
      error: {
        code: 'SERVER_ERROR',
        message: 'An unexpected error occurred.'
      }
    });
  }
});

/**
 * GET /api/v1/businesses/me/reviews
 * Get all reviews for the current business
 */
router.get('/me/reviews', authenticate, async (req, res) => {
  try {
    const userId = req.userId;

    // Get the business ID for this user
    const { data: business, error: businessError } = await supabaseAdmin
      .from('businesses')
      .select('id')
      .eq('user_id', userId)
      .single();

    if (businessError || !business) {
      return res.status(404).json({
        error: {
          code: 'BUSINESS_NOT_FOUND',
          message: 'Business profile not found.'
        }
      });
    }

    // Get reviews for this business with customer details
    const { data: reviews, error: reviewsError } = await supabaseAdmin
      .from('reviews')
      .select(`
        *,
        customer:users!reviews_customer_id_fkey (
          id,
          first_name,
          last_name,
          profile_image_url
        )
      `)
      .eq('business_id', business.id)
      .eq('is_visible', true)
      .order('created_at', { ascending: false });

    if (reviewsError) {
      console.error('Error fetching reviews:', reviewsError);
      return res.status(500).json({
        error: {
          code: 'DATABASE_ERROR',
          message: 'Failed to fetch reviews.'
        }
      });
    }

    res.json({
      reviews: reviews || [],
      count: reviews?.length || 0
    });
  } catch (error) {
    console.error('Error in GET /businesses/me/reviews:', error);
    res.status(500).json({
      error: {
        code: 'SERVER_ERROR',
        message: 'An unexpected error occurred.'
      }
    });
  }
});

/**
 * GET /api/v1/businesses/me/availability
 * Get availability schedule for the current business
 */
router.get('/me/availability', authenticate, async (req, res) => {
  try {
    const userId = req.userId;

    // Get the business ID for this user
    const { data: business, error: businessError } = await supabaseAdmin
      .from('businesses')
      .select('id')
      .eq('user_id', userId)
      .single();

    if (businessError || !business) {
      return res.status(404).json({
        error: {
          code: 'BUSINESS_NOT_FOUND',
          message: 'Business profile not found.'
        }
      });
    }

    // Get availability for this business
    const { data: availability, error: availabilityError } = await supabaseAdmin
      .from('business_availability')
      .select('*')
      .eq('business_id', business.id)
      .order('day_of_week', { ascending: true });

    if (availabilityError) {
      console.error('Error fetching availability:', availabilityError);
      return res.status(500).json({
        error: {
          code: 'DATABASE_ERROR',
          message: 'Failed to fetch availability.'
        }
      });
    }

    // Map day_of_week to day names
    const dayNames = ['Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'];
    const formattedAvailability = (availability || []).map(item => ({
      ...item,
      day: dayNames[item.day_of_week],
    }));

    res.json({
      availability: formattedAvailability,
      count: formattedAvailability.length
    });
  } catch (error) {
    console.error('Error in GET /businesses/me/availability:', error);
    res.status(500).json({
      error: {
        code: 'SERVER_ERROR',
        message: 'An unexpected error occurred.'
      }
    });
  }
});

export default router;
