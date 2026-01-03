import { body, validationResult } from 'express-validator';

/**
 * Middleware to handle validation errors
 */
export const handleValidationErrors = (req, res, next) => {
  const errors = validationResult(req);
  if (!errors.isEmpty()) {
    console.error('❌ Validation errors:', errors.array());
    const errorMessages = errors.array().map(err => err.msg).join(', ');
    return res.status(400).json({
      error: {
        code: 'VALIDATION_ERROR',
        message: errorMessages || 'Validation failed',
        details: errors.array()
      }
    });
  }
  next();
};

/**
 * Validation rules for user registration
 */
export const validateRegister = [
  body('email')
    .isEmail()
    .withMessage('Please provide a valid email address')
    .normalizeEmail(),
  body('password')
    .isLength({ min: 6 })
    .withMessage('Password must be at least 6 characters long'),
  body('first_name')
    .trim()
    .notEmpty()
    .withMessage('First name is required')
    .isLength({ max: 100 })
    .withMessage('First name must be less than 100 characters'),
  body('last_name')
    .trim()
    .notEmpty()
    .withMessage('Last name is required')
    .isLength({ max: 100 })
    .withMessage('Last name must be less than 100 characters'),
  body('phone')
    .optional({ nullable: true, checkFalsy: true })
    .trim()
    .isLength({ min: 6, max: 20 })
    .withMessage('Phone number must be between 6 and 20 characters'),
  body('user_type')
    .optional()
    .custom((value) => {
      // Allow 'customer', 'business', or comma-separated like 'customer,business'
      if (typeof value === 'string') {
        const types = value.split(',').map(t => t.trim());
        const validTypes = ['customer', 'business'];
        return types.every(t => validTypes.includes(t));
      }
      return false;
    })
    .withMessage('User type must be "customer", "business", or "customer,business"'),
  handleValidationErrors
];

/**
 * Validation rules for login
 */
export const validateLogin = [
  body('email')
    .isEmail()
    .withMessage('Please provide a valid email address')
    .normalizeEmail(),
  body('password')
    .notEmpty()
    .withMessage('Password is required'),
  handleValidationErrors
];

/**
 * Validation rules for password reset request
 */
export const validatePasswordResetRequest = [
  body('email')
    .isEmail()
    .withMessage('Please provide a valid email address')
    .normalizeEmail(),
  handleValidationErrors
];

/**
 * Validation rules for password reset confirm
 */
export const validatePasswordResetConfirm = [
  body('token')
    .notEmpty()
    .withMessage('Reset token is required'),
  body('new_password')
    .isLength({ min: 8 })
    .withMessage('Password must be at least 8 characters long')
    .matches(/^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)/)
    .withMessage('Password must contain at least one uppercase letter, one lowercase letter, and one number'),
  handleValidationErrors
];

/**
 * Validation rules for phone OTP request
 */
export const validatePhoneOtpRequest = [
  body('phone')
    .isMobilePhone()
    .withMessage('Please provide a valid phone number'),
  handleValidationErrors
];

/**
 * Validation rules for phone OTP verify
 */
export const validatePhoneOtpVerify = [
  body('phone')
    .isMobilePhone()
    .withMessage('Please provide a valid phone number'),
  body('token')
    .notEmpty()
    .withMessage('OTP token is required')
    .isLength({ min: 6, max: 6 })
    .withMessage('OTP token must be 6 digits'),
  handleValidationErrors
];

/**
 * Validation rules for user profile update
 */
export const validateProfileUpdate = [
  body('first_name')
    .optional()
    .trim()
    .isLength({ max: 100 })
    .withMessage('First name must be less than 100 characters'),
  body('last_name')
    .optional()
    .trim()
    .isLength({ max: 100 })
    .withMessage('Last name must be less than 100 characters'),
  body('phone')
    .optional({ nullable: true, checkFalsy: true })
    .trim()
    .isLength({ min: 6, max: 20 })
    .withMessage('Phone number must be between 6 and 20 characters'),
  body('profile_image_url')
    .optional()
    .isURL()
    .withMessage('Profile image URL must be a valid URL'),
  body('user_type')
    .optional()
    .isIn(['customer', 'business'])
    .withMessage('User type must be either "customer" or "business"'),
  handleValidationErrors
];



