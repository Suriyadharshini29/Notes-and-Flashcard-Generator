# Quick Start Guide - StudyMate AI

Get your full-stack LLM application running in 5 minutes!

## ⚡ Quick Installation

### 1. Install Dependencies (1 minute)

```bash
cd studymate-ai
npm install
```

### 2. Setup Environment (2 minutes)

Create `.env` file in root directory:

```env
PORT=5000
NODE_ENV=development
MONGODB_URI=mongodb://localhost:27017/studymate-ai
JWT_SECRET=my-super-secret-key-12345
JWT_EXPIRE=7d
GEMINI_API_KEY=AIzaSyCLpQCHsa-E4Bj2o6POHH4EWVMFN69x-YE
FRONTEND_URL=http://localhost:3000
RATE_LIMIT_MAX=100
RATE_LIMIT_WINDOW_MS=900000
```

### 3. Start MongoDB (1 minute)

**Option A: Local MongoDB**
```bash
# Windows
net start MongoDB

# Mac
brew services start mongodb-community

# Linux
sudo systemctl start mongod
```

**Option B: MongoDB Atlas (Cloud - Recommended)**
1. Go to https://www.mongodb.com/cloud/atlas
2. Create free account & cluster
3. Get connection string
4. Replace MONGODB_URI in `.env`

### 4. Start Backend Server (30 seconds)

```bash
npm run dev
```

You should see:
```
✅ MongoDB Connected: localhost
🚀 Server running in development mode on port 5000
📡 API available at http://localhost:5000/api
```

### 5. Open Frontend (30 seconds)

**Option A: Direct File Open**
- Open `register.html` in your browser
- Or open `login.html` if you have an account

**Option B: Live Server (Recommended)**
- Install "Live Server" VS Code extension
- Right-click `register.html` → "Open with Live Server"

## 🎯 First Use

1. **Register**: Open `register.html` and create an account
2. **Login**: You'll be auto-redirected to dashboard
3. **Generate**: Go to Study Generator, paste some text
4. **Enjoy**: Review generated flashcards, notes, quizzes!

## ✅ Verify Installation

### Test Backend API:
```bash
# Health check
curl http://localhost:5000/api/health

# Should return: {"success":true,"message":"Server is running"}
```

### Test Frontend:
1. Open browser console (F12)
2. Check for errors
3. Try registering a user

## 🔧 Common Issues & Fixes

### Issue: "MongoDB connection failed"
**Fix**: 
```bash
# Check if MongoDB is running
# Windows:
sc query MongoDB

# Mac/Linux:
systemctl status mongod
```

### Issue: "Port 5000 already in use"
**Fix**: Change PORT in `.env` to 5001 or kill the process:
```bash
# Windows:
netstat -ano | findstr :5000
taskkill /PID <PID> /F

# Mac/Linux:
lsof -ti:5000 | xargs kill -9
```

### Issue: "Cannot read .env file"
**Fix**: Make sure `.env` exists in root directory (same level as `package.json`)

### Issue: "Gemini API error"
**Fix**: Get a new API key at https://aistudio.google.com/app/apikey

## 📚 What's Working

✅ Backend API server
✅ MongoDB database connection
✅ User authentication (register/login)
✅ JWT token generation
✅ LLM API integration (Gemini)
✅ All CRUD operations
✅ Frontend login/register pages
✅ Existing study generator frontend

## 🚧 What Needs Integration

The backend is complete, but `app.js` still uses localStorage. To fully integrate:

1. Replace localStorage calls with API calls
2. Add authentication check to `index.html`
3. Update API base URL if needed

See `README.md` for detailed integration steps.

## 🎉 You're Ready!

Your full-stack StudyMate AI application is now running!

- Backend: http://localhost:5000
- Frontend: Open HTML files in browser
- MongoDB: Connected and ready

## 📖 Next Steps

1. Read `README.md` for detailed documentation
2. Explore API endpoints in Postman
3. Customize the features as needed
4. Deploy to production when ready

## 💡 Pro Tips

1. **Use MongoDB Atlas** for easier setup (no local install needed)
2. **Install Postman** to test API endpoints
3. **Use VS Code Live Server** for better frontend development
4. **Check browser console** for any JavaScript errors
5. **Monitor backend logs** for API issues

## 🆘 Need Help?

- Check `README.md` for full documentation
- Review error messages in terminal
- Check browser console for frontend errors
- Verify `.env` file configuration

---

Happy Studying with AI! 🚀📚
