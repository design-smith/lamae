import express from 'express';
import { supabaseAdmin } from '../config/supabase.js';

const router = express.Router();

/**
 * GET /api/v1/services/categories
 * Get all service categories
 */
router.get('/categories', async (req, res) => {
  try {
    const { data: categories, error: categoriesError } = await supabaseAdmin
      .from('service_categories')
      .select('*')
      .order('display_order', { ascending: true });

    if (categoriesError) {
      console.error('Error fetching categories:', categoriesError);
      return res.status(500).json({
        error: {
          code: 'DATABASE_ERROR',
          message: 'Failed to fetch service categories.'
        }
      });
    }

    res.json({
      categories: categories || [],
      count: categories?.length || 0
    });
  } catch (error) {
    console.error('Error in GET /services/categories:', error);
    res.status(500).json({
      error: {
        code: 'SERVER_ERROR',
        message: 'An unexpected error occurred.'
      }
    });
  }
});

export default router;

