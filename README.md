# NexHire - AI Powered Job Finder Application

## Project Overview
NexHire is a modern AI Job Finder platform that combines features of LinkedIn, Indeed, Glassdoor, and AI Career Coach applications.

## Tech Stack
- **Frontend**: Flutter (Material 3, Riverpod)
- **Backend**: Node.js, Express.js
- **Database**: MongoDB Atlas, Redis
- **Cloud**: Cloudinary, Firebase
- **AI**: OpenAI / Google Gemini

---

## 1. Flutter Folder Structure
```text
lib/
├── config/             # App configuration, themes, constants
│   ├── constants/
│   ├── theme/
│   └── routes/
├── models/             # Data models (JSON serialization)
├── providers/          # Riverpod state management
├── repositories/       # Data fetching logic (API calls)
├── services/           # External services (Firebase, AI, Storage)
├── screens/            # UI Screens
│   ├── auth/
│   ├── jobs/
│   ├── profile/
│   ├── ai_features/
│   └── companies/
├── widgets/            # Reusable UI components
├── utils/              # Helper functions, validators
└── main.dart           # Entry point
```

---

## 2. Backend Folder Structure (Node.js)
```text
backend/
├── src/
│   ├── controllers/    # Business logic
│   ├── models/         # MongoDB Schemas
│   ├── routes/         # API Route definitions
│   ├── middlewares/    # Auth, Validation, Error Handling
│   ├── services/       # AI Integration, Cloudinary, Email
│   ├── config/         # DB connection, Env variables
│   └── utils/          # Helper functions
├── tests/              # Unit & Integration tests
├── .env                # Environment variables
├── server.js           # Server entry point
└── package.json
```

---

## 3. MongoDB Schemas Architecture

### User Schema
- `name`: String
- `email`: String (Unique)
- `password`: String (Hashed)
- `role`: Enum ['user', 'admin', 'company']
- `profile`: Object (bio, skills, experience, education)
- `resumeUrl`: String
- `isVerified`: Boolean

### Job Schema
- `title`: String
- `companyId`: ObjectId (Ref: Company)
- `description`: String
- `requirements`: Array<String>
- `salaryRange`: String
- `location`: String
- `type`: Enum ['Full-time', 'Part-time', 'Remote', 'Contract']
- `postedAt`: Date

### Branding Schema
- `appName`: String
- `logoUrl`: String
- `primaryColor`: String
- `secondaryColor`: String
- `splashImageUrl`: String

---

## 4. AI Integration Flow
1. **User Uploads Resume**: Flutter sends file to Node.js.
2. **Backend**: Uploads to Cloudinary, extracts text.
3. **AI Processing**: Text sent to OpenAI/Gemini with specific prompts.
4. **Response**: JSON response with analysis (score, improvements) sent back to Flutter.

---

## 5. Deployment Architecture
- **Frontend**: Play Store / App Store / Web Hosting
- **Backend**: Dockerized container on AWS/Heroku/DigitalOcean
- **Database**: MongoDB Atlas (Managed Service)
- **CI/CD**: GitHub Actions for automated testing and deployment
