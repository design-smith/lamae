# StyleCity Backend API

Backend API for StyleCity - A marketplace for beauty and wellness services.

## Tech Stack

- **Runtime**: Node.js
- **Framework**: Express.js
- **Authentication**: Supabase Auth
- **Database**: PostgreSQL (via Supabase)
- **Validation**: express-validator

## Setup

### Prerequisites

- Node.js 18+ installed
- Supabase project created
- Environment variables configured

### Installation

1. Install dependencies:
```bash
npm install
```

2. Copy environment variables:
```bash
cp .env.example .env
```

3. Update `.env` with your Supabase credentials:
```env
SUPABASE_URL=your_supabase_project_url
SUPABASE_ANON_KEY=your_supabase_anon_key
SUPABASE_SERVICE_ROLE_KEY=your_supabase_service_role_key
FRONTEND_URL=http://localhost:3000
```

### Running the Server

**Development mode (with auto-reload):**
```bash
npm run dev
```

**Production mode:**
```bash
npm start
```

The server will start on `http://localhost:3000` by default.

## API Endpoints

### Authentication

- `POST /api/v1/auth/register` - Register new user
- `POST /api/v1/auth/login` - Login user
- `POST /api/v1/auth/refresh` - Refresh access token
- `POST /api/v1/auth/logout` - Logout user
- `POST /api/v1/auth/password-reset/request` - Request password reset
- `POST /api/v1/auth/password-reset/confirm` - Confirm password reset
- `POST /api/v1/auth/phone/request-otp` - Request phone OTP
- `POST /api/v1/auth/phone/verify-otp` - Verify phone OTP
- `POST /api/v1/auth/verify-email` - Verify email

### Users

- `GET /api/v1/users/me` - Get current user profile
- `PATCH /api/v1/users/me` - Update current user profile

## Authentication Flow

1. **Registration**: User registers with email/password → Supabase creates auth user → Backend creates user record in `users` table
2. **Login**: User logs in → Supabase validates credentials → Returns JWT tokens
3. **Protected Routes**: Include `Authorization: Bearer <token>` header
4. **Token Refresh**: Use refresh token to get new access token

## Database Setup

Ensure your Supabase database has the `users` table as defined in `DATABASE_SCHEMA.md`.

## Environment Variables

See `.env.example` for all required environment variables.

## Project Structure

```
backend/
├── src/
│   ├── config/
│   │   └── supabase.js       # Supabase client configuration
│   ├── middleware/
│   │   ├── auth.js           # Authentication middleware
│   │   ├── validation.js    # Request validation
│   │   ├── errorHandler.js   # Error handling
│   │   └── rateLimiter.js    # Rate limiting
│   ├── routes/
│   │   ├── auth.js          # Authentication routes
│   │   └── users.js         # User management routes
│   └── server.js            # Main server file
├── .env.example             # Environment variables template
├── package.json             # Dependencies
└── README.md               # This file
```

## Security Features

- JWT token authentication via Supabase
- Rate limiting on authentication endpoints
- Input validation with express-validator
- Helmet.js for security headers
- CORS configuration
- Role-based access control (RBAC)

## Error Handling

All errors follow a consistent format:
```json
{
  "error": {
    "code": "ERROR_CODE",
    "message": "Human-readable error message"
  }
}
```

## Development

- Use `npm run dev` for development with auto-reload
- Check logs for debugging
- Use Postman or similar tool to test endpoints

## Next Steps

- [ ] Add business management routes
- [ ] Add services routes
- [ ] Add appointments routes
- [ ] Add reviews routes
- [ ] Add file upload functionality
- [ ] Add search functionality
- [ ] Add location services integration



