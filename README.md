# 🧠 StudyMate AI - Full Stack LLM Study Assistant

> AI-powered study companion that converts your study materials into notes, flashcards, and quizzes

## ✨ Features

- 📝 **AI Study Material Generation** - Generate notes, flashcards, and quizzes from any text
- 📁 **Multi-Format File Upload** - Upload PDF, PowerPoint, Word documents, or text files
- 🔐 **User Authentication** - Secure login and registration with JWT
- 💾 **Database Storage** - Save your study sessions, flashcards, and quiz results
- 🃏 **Interactive Flashcards** - Flip-card interface with save functionality
- 🎯 **MCQ Quizzes** - Multiple choice quizzes with instant feedback
- 📊 **Progress Tracking** - Dashboard with study statistics
- 🌓 **Dark/Light Mode** - Toggle between themes
- 📱 **Fully Responsive** - Works on desktop, tablet, and mobile

## 🚀 Quick Start

### Prerequisites
- Node.js (v16 or higher)
- MongoDB (local or Atlas)
- Google Gemini API key ([Get one free](https://aistudio.google.com/app/apikey))

### Installation

1. **Clone or navigate to the project**
```bash
cd "c:\Users\JANAN\OneDrive\Desktop\LLM project\LLM project\studymate-ai"
```

2. **Install dependencies**
```bash
npm install
```

3. **Create .env file**
```bash
copy .env.example .env
```

4. **Edit .env with your configuration**
```env
PORT=5000
NODE_ENV=development
MONGODB_URI=mongodb://localhost:27017/studymate-ai
JWT_SECRET=your-super-secret-key-change-this
JWT_EXPIRE=7d
GEMINI_API_KEY=your-gemini-api-key-here
FRONTEND_URL=http://localhost:3000
```

5. **Start the server**
```bash
npm run dev
```

6. **Open in browser**
Open `index.html` in your browser or use Live Server

## 📁 File Upload Support

Upload and extract text from multiple file formats:

| Format | Extensions | Description |
|--------|------------|-------------|
| Text | `.txt` | Plain text files |
| PDF | `.pdf` | PDF documents (text-based) |
| PowerPoint | `.ppt`, `.pptx` | Presentation slides |
| Word | `.doc`, `.docx` | Word documents |

**Features:**
- ✅ Reliable backend processing
- ✅ Up to 10MB file size
- ✅ Automatic file cleanup (no storage)
- ✅ Progress feedback

## 🎯 How to Use

1. **Register/Login**
   - Open `register.html` to create an account
   - Or open `login.html` if you already have one

2. **Upload or Paste Study Material**
   - Go to "Study Generator"
   - **Option A:** Paste text directly
   - **Option B:** Upload a file (PDF, PPTX, DOCX, TXT)

3. **Generate Study Materials**
   - Select what you want to generate:
     - Structured Notes
     - Flashcards
     - MCQ Quiz
     - Keywords
     - Short Answer Questions
     - Topic Explanations
   - Click "Generate Study Materials"

4. **Study!**
   - Review generated notes
   - Save flashcards for later
   - Take quizzes to test yourself
   - Track your progress on the dashboard

## 🛠️ Tech Stack

### Backend
- **Node.js** - Runtime environment
- **Express.js** - Web framework
- **MongoDB** - Database
- **Mongoose** - ODM
- **JWT** - Authentication
- **bcrypt** - Password hashing
- **pdf-parse** - PDF text extraction
- **officeparser** - PowerPoint/Word extraction
- **multer** - File upload handling

### Frontend
- **HTML5** - Structure
- **CSS3** - Styling
- **JavaScript (ES6+)** - Logic
- **Fetch API** - HTTP requests

### External APIs
- **Google Gemini AI** - Study material generation

## 📂 Project Structure

```
studymate-ai/
├── server/                   # Backend code
│   ├── config/              # Configuration files
│   │   └── db.js           # MongoDB connection
│   ├── controllers/         # Request handlers
│   │   ├── authController.js
│   │   ├── llmController.js
│   │   ├── fileController.js
│   │   ├── flashcardController.js
│   │   ├── quizController.js
│   │   └── studySessionController.js
│   ├── middleware/          # Custom middleware
│   │   ├── auth.js         # JWT verification
│   │   └── errorHandler.js # Error handling
│   ├── models/              # Database schemas
│   │   ├── User.js
│   │   ├── StudySession.js
│   │   ├── Flashcard.js
│   │   └── QuizResult.js
│   ├── routes/              # API routes
│   │   ├── auth.js
│   │   ├── llm.js
│   │   ├── files.js
│   │   ├── flashcards.js
│   │   ├── quizResults.js
│   │   └── studySessions.js
│   └── server.js            # Main server file
├── public/js/               # Frontend JavaScript
│   └── api.js              # API service layer
├── uploads/                 # Temporary file uploads (auto-deleted)
├── index.html               # Main dashboard
├── login.html               # Login page
├── register.html            # Registration page
├── test-api.html            # API testing dashboard
├── app.js                   # Frontend app logic
├── auth.js                  # Auth page logic
├── style.css                # Main styles
├── auth-style.css           # Auth page styles
├── package.json             # Dependencies
├── .env.example             # Environment template
├── .gitignore               # Git ignore rules
├── setup.bat                # Windows setup script
└── install-new-packages.bat # Package installation script
```

## 🔌 API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `GET /api/auth/me` - Get current user (protected)

### LLM Generation
- `POST /api/llm/generate` - Generate study materials (protected)

### File Upload
- `POST /api/files/upload` - Upload and extract text from file (protected)
- `GET /api/files/health` - Check file service status

### Study Sessions
- `POST /api/study-sessions` - Create study session (protected)
- `GET /api/study-sessions` - Get all sessions (protected)
- `GET /api/study-sessions/:id` - Get single session (protected)
- `DELETE /api/study-sessions/:id` - Delete session (protected)

### Flashcards
- `POST /api/flashcards` - Create flashcard (protected)
- `GET /api/flashcards` - Get all flashcards (protected)
- `DELETE /api/flashcards/:id` - Delete flashcard (protected)

### Quiz Results
- `POST /api/quiz-results` - Save quiz result (protected)
- `GET /api/quiz-results` - Get all results (protected)
- `GET /api/quiz-results/stats` - Get quiz statistics (protected)

## 🔒 Security Features

- ✅ JWT authentication
- ✅ Password hashing with bcrypt
- ✅ CORS protection
- ✅ Helmet security headers
- ✅ Rate limiting (100 requests per 15 minutes)
- ✅ Input validation
- ✅ File type validation
- ✅ File size limits
- ✅ No permanent file storage

## 🐛 Troubleshooting

### Server won't start
```bash
# Check Node.js version (should be v16+)
node --version

# Reinstall dependencies
rmdir /s /q node_modules
npm install
```

### MongoDB connection error
```bash
# Check if MongoDB is running
sc query MongoDB

# Start MongoDB
net start MongoDB

# Or use MongoDB Atlas (easier)
```

### File upload not working
- Make sure server is running
- Check that you're logged in
- Verify file format is supported (.txt, .pdf, .pptx, .docx)
- Check file size (max 10MB)

### "Module not found" error
```bash
npm install
```

## 📝 Scripts

```bash
# Development mode (with auto-reload)
npm run dev

# Production mode
npm start

# Install all dependencies
npm install
```

## 🧪 Testing

1. **Test API Health**
```
http://localhost:5000/api/health
```

2. **Test File Upload Service**
```
http://localhost:5000/api/files/health
```

3. **Test API Endpoints**
Open `test-api.html` in browser

## 🌟 Recent Updates (v2.0)

- ✅ Fixed `md.replace` error
- ✅ Added backend file upload processing
- ✅ Added PDF support (reliable extraction)
- ✅ Added PowerPoint support (.ppt, .pptx)
- ✅ Added Word document support (.doc, .docx)
- ✅ Improved error handling
- ✅ Enhanced security
- ✅ Better user feedback

## 📖 Learn More

- See `QUICK_START.md` for detailed setup instructions
- Check `.env.example` for configuration options
- Read inline code comments for implementation details

## 🤝 Contributing

This is a personal project, but feel free to:
1. Fork the repository
2. Create your feature branch
3. Commit your changes
4. Push to the branch
5. Open a pull request

## 📄 License

MIT License - feel free to use this project for learning and development

## 🙏 Acknowledgments

- Google Gemini AI for study material generation
- MongoDB for database
- Express.js for backend framework
- All open-source libraries used in this project

## 📞 Support

If you encounter issues:
1. Check this README first
2. Review error messages in browser console (F12)
3. Check server logs in terminal
4. Verify environment configuration (.env file)
5. Ensure MongoDB is running

---

**Version:** 2.0.0  
**Status:** ✅ Production Ready  
**Last Updated:** January 2025

Made with ❤️ using Node.js, Express, MongoDB, and Google Gemini AI
