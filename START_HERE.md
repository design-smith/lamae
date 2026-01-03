# How to Start StyleCity Frontend and Backend

## Prerequisites

- **Node.js 18+** installed
- **Flutter SDK** installed
- **Supabase project** created with database schema applied
- **Supabase credentials** (URL, Anon Key, Service Role Key)

---

## 🚀 Starting the Backend

### 1. Navigate to backend directory
```bash
cd backend
```

### 2. Install dependencies (first time only)
```bash
npm install
```

### 3. Create `.env` file
Create a `.env` file in the `backend` directory with your Supabase credentials:

```env
SUPABASE_URL=your_supabase_project_url
SUPABASE_ANON_KEY=your_supabase_anon_key
SUPABASE_SERVICE_ROLE_KEY=your_supabase_service_role_key
PORT=3000
FRONTEND_URL=http://localhost:3000
```

**Where to find Supabase credentials:**
- Go to your Supabase project dashboard
- Settings → API
- Copy the Project URL, anon/public key, and service_role key

### 4. Start the backend server

**Development mode (with auto-reload):**
```bash
npm run dev
```

**Production mode:**
```bash
npm start
```

The backend will start on **http://localhost:3000**

You should see:
```
Server running on port 3000
```

---

## 📱 Starting the Flutter Frontend

### 1. Navigate to Flutter app directory
```bash
cd "BeautyNest AI App"
```

### 2. Install dependencies (first time only)
```bash
flutter pub get
```

### 3. Configure API URL (if needed)

The default API URL is set to `http://localhost:3000/api/v1` in:
- `lib/services/api_service.dart`

**For different environments:**

- **Android Emulator**: Use `http://10.0.2.2:3000/api/v1` (already commented in code)
- **iOS Simulator**: Use `http://localhost:3000/api/v1` (default)
- **Physical Device**: Use your computer's IP address: `http://192.168.x.x:3000/api/v1`

To change it, edit `BeautyNest AI App/lib/services/api_service.dart`:
```dart
static const String baseUrl = 'http://YOUR_IP_HERE:3000/api/v1';
```

### 4. Start the Flutter app

**For Android:**
```bash
flutter run
```

**For iOS:**
```bash
flutter run
```

**For a specific device:**
```bash
flutter devices  # List available devices
flutter run -d <device-id>
```

---

## 🔧 Troubleshooting

### Backend Issues

**Port already in use:**
- Change `PORT` in `.env` to a different port (e.g., 3001)
- Update the `baseUrl` in Flutter app accordingly

**Cannot connect to Supabase:**
- Verify your `.env` file has correct credentials
- Check Supabase project is active
- Ensure database schema is applied

### Frontend Issues

**Cannot connect to backend:**
- Make sure backend is running first
- For Android emulator, use `http://10.0.2.2:3000/api/v1`
- For physical device, find your computer's IP:
  - Windows: `ipconfig` (look for IPv4 Address)
  - Mac/Linux: `ifconfig` or `ip addr`
- Update `baseUrl` in `api_service.dart`

**Network errors:**
- Check firewall settings
- Ensure both devices are on the same network (for physical device)
- Verify backend is accessible at the configured URL

---

## 📋 Quick Start Checklist

- [ ] Backend dependencies installed (`npm install` in `backend/`)
- [ ] `.env` file created with Supabase credentials
- [ ] Backend server running (`npm run dev`)
- [ ] Flutter dependencies installed (`flutter pub get`)
- [ ] API URL configured correctly for your device
- [ ] Flutter app running (`flutter run`)

---

## 🎯 Testing the Connection

1. Start the backend server
2. Start the Flutter app
3. Try to register a new account
4. Check backend terminal for API requests
5. If successful, you should see user creation logs

---

## 📝 Notes

- **Backend must be running** before the Flutter app can make API calls
- Keep both terminals open (one for backend, one for Flutter)
- Backend runs on port 3000 by default
- Flutter app connects to `http://localhost:3000/api/v1` by default


