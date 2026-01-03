import { supabaseAdmin } from '../config/supabase.js';

/**
 * Middleware to verify JWT token from Supabase
 * Extracts user information and attaches to request
 */
export const authenticate = async (req, res, next) => {
  try {
    const authHeader = req.headers.authorization;

    if (!authHeader || !authHeader.startsWith('Bearer ')) {
      return res.status(401).json({
        error: {
          code: 'AUTH_REQUIRED',
          message: 'Authentication required. Please provide a valid token.'
        }
      });
    }

    const token = authHeader.substring(7); // Remove 'Bearer ' prefix

    // Verify token with Supabase
    const { data: { user }, error } = await supabaseAdmin.auth.getUser(token);

    if (error || !user) {
      return res.status(401).json({
        error: {
          code: 'AUTH_INVALID',
          message: 'Invalid or expired token.'
        }
      });
    }

    // Attach user to request
    req.user = user;
    req.userId = user.id;

    next();
  } catch (error) {
    console.error('Authentication error:', error);
    return res.status(500).json({
      error: {
        code: 'SERVER_ERROR',
        message: 'Authentication failed due to server error.'
      }
    });
  }
};

/**
 * Middleware to check if user has specific role
 * @param {string[]} allowedRoles - Array of allowed roles (e.g., ['customer', 'business'])
 */
export const requireRole = (allowedRoles) => {
  return async (req, res, next) => {
    try {
      if (!req.user) {
        return res.status(401).json({
          error: {
            code: 'AUTH_REQUIRED',
            message: 'Authentication required.'
          }
        });
      }

      // Get user metadata to check user_type
      const { data: userData, error } = await supabaseAdmin
        .from('users')
        .select('user_type')
        .eq('id', req.user.id)
        .single();

      if (error || !userData) {
        return res.status(403).json({
          error: {
            code: 'FORBIDDEN',
            message: 'Unable to verify user role.'
          }
        });
      }

      const userType = userData.user_type;

      if (!allowedRoles.includes(userType)) {
        return res.status(403).json({
          error: {
            code: 'FORBIDDEN',
            message: `Access denied. Required role: ${allowedRoles.join(' or ')}.`
          }
        });
      }

      req.userType = userType;
      next();
    } catch (error) {
      console.error('Role check error:', error);
      return res.status(500).json({
        error: {
          code: 'SERVER_ERROR',
          message: 'Role verification failed.'
        }
      });
    }
  };
};

/**
 * Middleware to check if user is customer
 */
export const requireCustomer = requireRole(['customer']);

/**
 * Middleware to check if user is business
 */
export const requireBusiness = requireRole(['business']);

/**
 * Middleware to check resource ownership
 * Verifies that the user owns the resource they're trying to access
 */
export const requireOwnership = (resourceIdParam = 'id', resourceTable, userIdColumn = 'user_id') => {
  return async (req, res, next) => {
    try {
      const resourceId = req.params[resourceIdParam];
      const userId = req.userId;

      const { data, error } = await supabaseAdmin
        .from(resourceTable)
        .select(userIdColumn)
        .eq('id', resourceId)
        .single();

      if (error || !data) {
        return res.status(404).json({
          error: {
            code: 'NOT_FOUND',
            message: 'Resource not found.'
          }
        });
      }

      if (data[userIdColumn] !== userId) {
        return res.status(403).json({
          error: {
            code: 'FORBIDDEN',
            message: 'You do not have permission to access this resource.'
          }
        });
      }

      next();
    } catch (error) {
      console.error('Ownership check error:', error);
      return res.status(500).json({
        error: {
          code: 'SERVER_ERROR',
          message: 'Ownership verification failed.'
        }
      });
    }
  };
};



