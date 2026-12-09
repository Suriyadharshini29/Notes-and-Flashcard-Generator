# 🎓 StudyMate AI - Complete User Guide

## 🚀 Quick Start (3 Easy Steps)

### Step 1: Start the Backend Server

**Option A: Use the batch file**
```
Double-click: START_SERVER.bat
```

**Option B: Manual command**
```cmd
cd "C:\Users\JANAN\OneDrive\Desktop\LLM project\LLM project\studymate-ai"
npm run dev
```

✅ You should see: `Server running in development mode on port 5000`

---

### Step 2: Open the Login Page

**Option A: Use the batch file (Easiest!)**
```
Double-click: OPEN_LOGIN.bat
```

**Option B: Use complete launcher**
```
Double-click: LAUNCH_APP.bat
```
This will start both backend AND open login page automatically!

**Option C: Manual**
```
Double-click: login.html
```
Or in browser address bar:
```
file:///C:/Users/JANAN/OneDrive/Desktop/LLM%20project/LLM%20project/studymate-ai/login.html
```

---

### Step 3: Register or Login

#### For First Time Users (Register):
1. On login page, click "**Sign up for free**" at the bottom
2. Fill in the registration form:
   - Full Name
   - Email Address
   - Password (min 8 characters)
   - Confirm Password
   - Accept Terms & Conditions
3. Click "**Create Account**"
4. ✅ Success message: "Account created successfully! Please login."
5. 🔄 Automatically redirected to login page after 1.5 seconds

#### For Existing Users (Login):
1. Enter your email and password
2. Optional: Check "Remember me"
3. Click "**Sign In**"
4. ✅ Success message: "Login successful! Welcome back!"
5. 🔄 Automatically redirected to dashboard after 1.5 seconds

---

## 📋 Application Flow

```
register.html (New User)
    ↓
    [Create Account]
    ↓
login.html
    ↓
    [Sign In]
    ↓
index.html (Dashboard)
    ↓
    [Use App Features]
```

---

## 🎯 Available Features (After Login)

### 1. **Generate Study Materials**
- Upload files (PDF, PPT, DOCX) or paste text
- Select what to generate:
  - 📝 Notes
  - 🃏 Flashcards
  - ❓ Multiple Choice Questions (MCQ)
  - 🔑 Keywords
  - 📚 Short Answers
  - 💡 Topic Explanations
- Click "Generate Study Materials"
- AI generates content instantly using Gemini API

### 2. **Flashcards**
- View auto-generated flashcards
- Flip cards to see answers
- Save flashcards to decks
- Review saved flashcards anytime

### 3. **Quizzes**
- Take generated MCQ quizzes
- Get instant feedback
- Track your score
- Review correct answers

### 4. **Study Sessions**
- Track study time
- Save progress
- Review past sessions

---

## 🔧 Batch Files Quick Reference

| File | Purpose |
|------|---------|
| `LAUNCH_APP.bat` | 🚀 **One-click launch** - Starts everything |
| `START_SERVER.bat` | 🔧 Start backend server only |
| `OPEN_LOGIN.bat` | 📱 Open login page only |
| `RESTART_SERVER.bat` | 🔄 Restart backend server |

---

## 🎨 Page Descriptions

### **login.html**
Beautiful split-screen login page with:
- Email and password fields
- Remember me checkbox
- Forgot password link
- Social login buttons (UI only)
- Dark/Light theme toggle
- Link to registration page

### **register.html**
Stunning registration page with:
- Full name field
- Email field
- Password field with strength indicator
- Confirm password field
- Terms & Conditions checkbox
- Social signup buttons (UI only)
- Dark/Light theme toggle
- Link back to login page

### **index.html**
Main dashboard with:
- File upload or text input
- Content generation options
- Generated notes display
- Flashcards viewer
- Quiz interface
- Study session tracker

---

## 🐛 Troubleshooting

### Login/Register Page Not Showing?

**Issue**: Blank page or not loading

**Solutions**:
1. Make sure you're opening the HTML file from the correct location:
   ```
   C:\Users\JANAN\OneDrive\Desktop\LLM project\LLM project\studymate-ai\login.html
   ```

2. Check if `auth-style.css` is in the same folder

3. Try opening in a different browser (Chrome, Firefox, Edge)

4. Right-click `login.html` → Open with → Choose your browser

5. Check browser console for errors (F12 → Console tab)

---

### "Cannot Login" Error?

**Issue**: Login fails after clicking Sign In

**Solution**:
1. Make sure backend server is running (`npm run dev`)
2. Check server is on port 5000
3. Open browser console (F12) and check for errors
4. Clear browser cache and try again

---

### Backend API Errors?

**Issue**: "API error" or "Failed to generate"

**Solutions**:
1. Check if server is running: Visit `http://localhost:5000/api/health`
2. Verify `.env` file has correct Gemini API key
3. Check MongoDB is running
4. Restart the backend server

---

## ✅ Success Indicators

### Backend Running:
```
🚀 Server running in development mode on port 5000
📡 API available at http://localhost:5000/api
✅ MongoDB connected successfully
```

### Frontend Working:
- Beautiful login/register page with animations
- Theme toggle works (sun/moon icon)
- Password strength indicator on register page
- Form inputs respond to typing

### Full System Working:
- Can register new account
- Redirects to login after registration
- Can log in with credentials
- Redirects to dashboard after login
- Can generate study materials
- Flashcards and quizzes display correctly

---

## 🎓 Test Account (For Demo)

You can create a test account:
```
Email: test@example.com
Password: Test123456
```

Or use the registration page to create your own account!

---

## 📞 Quick Commands Reference

```cmd
# Navigate to project
cd "C:\Users\JANAN\OneDrive\Desktop\LLM project\LLM project\studymate-ai"

# Start backend
npm run dev

# Open login (in new terminal)
start login.html

# Check if server is running
curl http://localhost:5000/api/health

# Install dependencies (if needed)
npm install

# Kill Node processes (if stuck)
taskkill /F /IM node.exe
```

---

## 🎉 You're All Set!

Just double-click **`LAUNCH_APP.bat`** and you're ready to go!

Your StudyMate AI application is ready to use with:
- ✅ Beautiful authentication pages
- ✅ Backend API integration
- ✅ Gemini AI support
- ✅ File upload support (PDF, PPT, DOCX)
- ✅ Complete study materials generation
- ✅ Flashcards and quiz system

Happy studying! 📚✨
