import express from 'express';
import { supabaseAdmin, supabase } from '../config/supabase.js';
import { authenticate } from '../middleware/auth.js';
import {
  validateRegister,
  validateLogin,
  validatePasswordResetRequest,
  validatePasswordResetConfirm,
  validatePhoneOtpRequest,
  validatePhoneOtpVerify
} from '../middleware/validation.js';

const router = express.Router();

/**
 * POST /api/v1/auth/register
 * Register a new user
 * Replicates the simple flow from StyleCityApp: create auth user, then create database record
 */
router.post('/register', validateRegister, async (req, res) => {
  try {
    const { email, password, first_name, last_name, phone, user_type } = req.body;
    
    const normalizedEmail = email.trim().toLowerCase();

    // Step 1: Create user in Supabase Auth (like old code: supabase.auth.signUp)
    // Set email_confirm: true to allow immediate sign-in (matches old system behavior)
    // Default to 'customer' if no user_type provided (all users are customers by default)
    const finalUserType = user_type || 'customer';
    
    const { data: authData, error: authError } = await supabaseAdmin.auth.admin.createUser({
      email: normalizedEmail,
      password,
      phone: phone || undefined,
      email_confirm: true, // Allow immediate login without email confirmation
      user_metadata: {
        first_name,
        last_name,
        user_type: finalUserType
      }
    });

    if (authError) {
      // If email already exists in Auth, return error
      if (authError.code === 'email_exists' || authError.status === 422 || authError.message?.includes('already registered')) {
        return res.status(409).json({
          error: {
            code: 'EMAIL_EXISTS',
            message: 'An account with this email already exists. Please use the login page.'
          }
        });
      }

      // Handle other auth errors
      return res.status(400).json({
        error: {
          code: authError.code || 'REGISTRATION_FAILED',
          message: authError.message || 'Registration failed. Please try again.'
        }
      });
    }

    if (!authData.user) {
      return res.status(400).json({
        error: {
          code: 'REGISTRATION_FAILED',
          message: 'Failed to create user account.'
        }
      });
    }

    // Step 2: Create user profile in database (like old code: supabase.from('users').insert)
    // finalUserType already defined above
    const { data: userProfile, error: profileError } = await supabaseAdmin
      .from('users')
      .insert({
        id: authData.user.id,
        email: authData.user.email,
        first_name,
        last_name,
        phone: phone || null,
        user_type: finalUserType,
        is_verified: false
      })
      .select()
      .single();

    if (profileError) {
      // If duplicate key error, user already exists in database - fetch and return it
      if (profileError.code === '23505') {
        const { data: existingUser } = await supabaseAdmin
          .from('users')
          .select('id, email, first_name, last_name, phone, user_type, is_verified, created_at')
          .eq('id', authData.user.id)
          .single();

        if (existingUser) {
          // Try to sign in to get session token
          const { data: signInData } = await supabase.auth.signInWithPassword({
            email: normalizedEmail,
            password
          });

          const response = {
            user: {
              id: existingUser.id,
              email: existingUser.email,
              first_name: existingUser.first_name,
              last_name: existingUser.last_name,
              phone: existingUser.phone,
              user_type: existingUser.user_type,
              is_verified: existingUser.is_verified,
              created_at: existingUser.created_at
            }
          };

          // Add session if sign-in succeeded
          if (signInData && signInData.session) {
            response.session = {
              access_token: signInData.session.access_token,
              refresh_token: signInData.session.refresh_token,
              expires_at: signInData.session.expires_at,
              expires_in: signInData.session.expires_in
            };
          }

          return res.status(200).json(response);
        }
      }

      // Other database errors
      return res.status(500).json({
        error: {
          code: 'DATABASE_ERROR',
          message: profileError.message || 'Failed to create user profile. Please try again.'
        }
      });
    }

    // Step 3: Sign in the user to get a session token (frontend needs this for authenticated requests)
    console.log('🔐 Attempting to sign in user after registration:', normalizedEmail);
    const { data: signInData, error: signInError } = await supabase.auth.signInWithPassword({
      email: normalizedEmail,
      password
    });

    if (signInError) {
      console.error('❌ Sign-in error after registration:', signInError);
    }

    const user = {
      id: userProfile.id,
      email: userProfile.email,
      first_name: userProfile.first_name,
      last_name: userProfile.last_name,
      phone: userProfile.phone,
      user_type: userProfile.user_type,
      is_verified: userProfile.is_verified,
      created_at: userProfile.created_at
    };

    // If sign-in succeeds, return user with session token
    if (signInData && signInData.session) {
      console.log('✅ Sign-in successful, returning session token');
      return res.status(201).json({
        user,
        session: {
          access_token: signInData.session.access_token,
          refresh_token: signInData.session.refresh_token,
          expires_at: signInData.session.expires_at,
          expires_in: signInData.session.expires_in
        },
        message: 'Registration successful. You have been automatically logged in.'
      });
    }

    // If sign-in fails, this shouldn't happen with email_confirm: true, but handle it anyway
    console.error('⚠️ Sign-in failed after registration - this should not happen with email_confirm: true');
    console.error('   Error:', signInError);
    
    // Still return user data, but frontend will need to handle login separately
    return res.status(201).json({
      user,
      message: 'Registration successful. Please log in to continue.'
    });
  } catch (error) {
    console.error('Registration error:', error);
    res.status(500).json({
      error: {
        code: 'SERVER_ERROR',
        message: 'An unexpected error occurred. Please try again later.'
      }
    });
  }
});

/**
 * POST /api/v1/auth/login
 * Login user with email and password
 */
router.post('/login', validateLogin, async (req, res) => {
  try {
    const { email, password } = req.body;
    const normalizedEmail = email.trim().toLowerCase();

    console.log('🔐 Login attempt for:', normalizedEmail);

    // Sign in with Supabase Auth using public client (anon key)
    // signInWithPassword requires the public client, not the admin client
    const { data: signInData, error: signInError } = await supabase.auth.signInWithPassword({
      email: normalizedEmail,
      password
    });

    if (signInError) {
      console.error('❌ Supabase Auth Error:', signInError.message, '| Status:', signInError.status, '| Code:', signInError.code);
      console.error('   Full error object:', JSON.stringify(signInError, null, 2));
    }

    if (signInError || !signInData || !signInData.session) {
      return res.status(401).json({
        error: {
          code: 'INVALID_CREDENTIALS',
          message: 'Invalid email or password.'
        }
      });
    }
    
    console.log('✅ Login successful for:', normalizedEmail);

    // Get user from database
    const { data: userData, error: userError } = await supabaseAdmin
      .from('users')
      .select('id, email, first_name, last_name, phone, user_type, is_verified, created_at')
      .eq('id', signInData.user.id)
      .single();

    if (userError || !userData) {
      return res.status(404).json({
        error: {
          code: 'USER_NOT_FOUND',
          message: 'User profile not found. Please contact support.'
        }
      });
    }

    res.json({
      user: userData,
      session: {
        access_token: signInData.session.access_token,
        refresh_token: signInData.session.refresh_token,
        expires_at: signInData.session.expires_at,
        expires_in: signInData.session.expires_in
      }
    });
  } catch (error) {
    console.error('Login error:', error);
    res.status(500).json({
      error: {
        code: 'SERVER_ERROR',
        message: 'An unexpected error occurred during login. Please try again later.'
      }
    });
  }
});

/**
 * POST /api/v1/auth/refresh
 * Refresh access token using refresh token
 */
router.post('/refresh', async (req, res) => {
  try {
    const { refresh_token } = req.body;

    if (!refresh_token) {
      return res.status(400).json({
        error: {
          code: 'VALIDATION_ERROR',
          message: 'Refresh token is required.'
        }
      });
    }

    const { data: sessionData, error: sessionError } = await supabaseAdmin.auth.refreshSession({
      refresh_token
    });

    if (sessionError) {
      return res.status(401).json({
        error: {
          code: 'AUTH_EXPIRED',
          message: 'Refresh token is invalid or expired.'
        }
      });
    }

    res.json({
      session: {
        access_token: sessionData.session.access_token,
        refresh_token: sessionData.session.refresh_token,
        expires_at: sessionData.session.expires_at,
        expires_in: sessionData.session.expires_in
      }
    });
  } catch (error) {
    console.error('Token refresh error:', error);
    res.status(500).json({
      error: {
        code: 'SERVER_ERROR',
        message: 'Failed to refresh token.'
      }
    });
  }
});

/**
 * POST /api/v1/auth/logout
 * Logout user and invalidate session
 */
router.post('/logout', authenticate, async (req, res) => {
  try {
    const token = req.headers.authorization.substring(7);
    const { error } = await supabaseAdmin.auth.signOut(token);

    if (error) {
      return res.status(400).json({
        error: {
          code: 'LOGOUT_FAILED',
          message: error.message || 'Logout failed.'
        }
      });
    }

    res.json({ message: 'Logged out successfully.' });
  } catch (error) {
    console.error('Logout error:', error);
    res.status(500).json({
      error: {
        code: 'SERVER_ERROR',
        message: 'Logout failed.'
      }
    });
  }
});

export default router;
