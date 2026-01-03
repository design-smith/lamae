import express from 'express';
import { supabaseAdmin } from '../config/supabase.js';
import { authenticate } from '../middleware/auth.js';
import { validateProfileUpdate } from '../middleware/validation.js';

const router = express.Router();

/**
 * GET /api/v1/users/me
 * Get current user profile
 */
router.get('/me', authenticate, async (req, res) => {
  try {
    const userId = req.userId;

    const { data: userData, error } = await supabaseAdmin
      .from('users')
      .select('id, email, first_name, last_name, phone, profile_image_url, user_type, is_verified, is_active, created_at, updated_at')
      .eq('id', userId)
      .single();

    if (error || !userData) {
      return res.status(404).json({
        error: {
          code: 'NOT_FOUND',
          message: 'User profile not found.'
        }
      });
    }

    // Get email and phone verification status from Supabase Auth
    const { data: authUser } = await supabaseAdmin.auth.admin.getUserById(userId);

    res.json({
      ...userData,
      email_verified: authUser?.user?.email_confirmed_at !== null,
      phone_verified: authUser?.user?.phone_confirmed_at !== null
    });
  } catch (error) {
    console.error('Get user profile error:', error);
    res.status(500).json({
      error: {
        code: 'SERVER_ERROR',
        message: 'Failed to retrieve user profile.'
      }
    });
  }
});

/**
 * PATCH /api/v1/users/me
 * Update current user profile
 */
router.patch('/me', authenticate, validateProfileUpdate, async (req, res) => {
  try {
    const userId = req.userId;
    const { first_name, last_name, phone, profile_image_url, user_type } = req.body;

    // Build update object with only provided fields
    const updateData = {};
    if (first_name !== undefined) updateData.first_name = first_name;
    if (last_name !== undefined) updateData.last_name = last_name;
    if (phone !== undefined) updateData.phone = phone;
    if (profile_image_url !== undefined) updateData.profile_image_url = profile_image_url;
    if (user_type !== undefined) updateData.user_type = user_type;

    // Update user in database
    const { data: userData, error } = await supabaseAdmin
      .from('users')
      .update(updateData)
      .eq('id', userId)
      .select('id, email, first_name, last_name, phone, profile_image_url, user_type, is_verified, is_active, created_at, updated_at')
      .single();

    if (error) {
      return res.status(400).json({
        error: {
          code: 'UPDATE_FAILED',
          message: error.message || 'Failed to update user profile.'
        }
      });
    }

    // If phone is being updated, update in Supabase Auth as well
    if (phone !== undefined) {
      await supabaseAdmin.auth.admin.updateUserById(userId, {
        phone: phone
      });
    }

    res.json({
      ...userData,
      message: 'Profile updated successfully.'
    });
  } catch (error) {
    console.error('Update user profile error:', error);
    res.status(500).json({
      error: {
        code: 'SERVER_ERROR',
        message: 'Failed to update user profile.'
      }
    });
  }
});

export default router;



