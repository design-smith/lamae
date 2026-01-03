import express from 'express';
import { supabaseAdmin } from '../config/supabase.js';
import { authenticate } from '../middleware/auth.js';

const router = express.Router();

/**
 * GET /api/v1/businesses/me/appointments
 * Get all appointments for the current business user
 * Query params: status (optional) - filter by status: 'upcoming', 'completed', 'cancelled'
 */
router.get('/businesses/me/appointments', authenticate, async (req, res) => {
  try {
    const userId = req.userId;
    const { status } = req.query;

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
          message: 'Business profile not found. Please complete your business setup.'
        }
      });
    }

    // Build query for appointments
    let query = supabaseAdmin
      .from('appointment_details_view')
      .select('*')
      .eq('business_id', business.id)
      .order('appointment_date_time', { ascending: true });

    // Filter by status if provided
    if (status) {
      query = query.eq('status', status);
    } else {
      // Default to upcoming appointments
      query = query.eq('status', 'upcoming');
    }

    const { data: appointments, error: appointmentsError } = await query;

    if (appointmentsError) {
      console.error('Error fetching appointments:', appointmentsError);
      return res.status(500).json({
        error: {
          code: 'DATABASE_ERROR',
          message: 'Failed to fetch appointments.'
        }
      });
    }

    res.json({
      appointments: appointments || [],
      count: appointments?.length || 0
    });
  } catch (error) {
    console.error('Error in GET /businesses/me/appointments:', error);
    res.status(500).json({
      error: {
        code: 'SERVER_ERROR',
        message: 'An unexpected error occurred.'
      }
    });
  }
});

/**
 * GET /api/v1/appointments/me
 * Get all appointments for the current customer user
 * Query params: status (optional) - filter by status: 'upcoming', 'completed', 'cancelled'
 */
router.get('/appointments/me', authenticate, async (req, res) => {
  try {
    const userId = req.userId;
    const { status } = req.query;

    // Build query for appointments
    let query = supabaseAdmin
      .from('appointment_details_view')
      .select('*')
      .eq('customer_id', userId)
      .order('appointment_date_time', { ascending: true });

    // Filter by status if provided
    if (status) {
      query = query.eq('status', status);
    } else {
      // Default to upcoming appointments
      query = query.eq('status', 'upcoming');
    }

    const { data: appointments, error: appointmentsError } = await query;

    if (appointmentsError) {
      console.error('Error fetching appointments:', appointmentsError);
      return res.status(500).json({
        error: {
          code: 'DATABASE_ERROR',
          message: 'Failed to fetch appointments.'
        }
      });
    }

    res.json({
      appointments: appointments || [],
      count: appointments?.length || 0
    });
  } catch (error) {
    console.error('Error in GET /appointments/me:', error);
    res.status(500).json({
      error: {
        code: 'SERVER_ERROR',
        message: 'An unexpected error occurred.'
      }
    });
  }
});

export default router;

