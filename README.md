# NutriPulse — AI-Powered Personalized Nutrition and Smart Food Planning Platform

A full-stack Android & iOS mobile application built with **React Native (Expo)**, **FastAPI**, **PostgreSQL**, **SQLAlchemy**, **Alembic**, **Pandas/NumPy**, and **Google Gemini API** (with grounded deterministic backend calculations).

---

## Key Features

1. **Secure Authentication & User Isolation**: JWT-based registration, login, bcrypt password hashing, and strict per-user data isolation.
2. **Personalized Profile & Mifflin-St Jeor Calculator**: Computes BMR, TDEE, and goal-specific calorie/macro targets (6 fitness goals + subgoals) on the backend with safe calorie floors and medical disclaimers.
3. **Daily & 7-Day Diet Planner**: Generates 5-meal-slot plans (`breakfast`, `morning_snack`, `lunch`, `evening_snack`, `dinner`) respecting dietary type, allergies, intolerances, disliked foods, and budget.
4. **Manual Meal Tracking & Nutrition Analysis**: Search structured Indian (IFCT 2017) & USDA foods, add custom foods, enter exact serving grams, track daily consumed vs. remaining macros, and inspect 7-day trends. *(No photo/image calorie estimation is used.)*
5. **NutriSwap – Intelligent Food Replacement Engine**: Swap individual foods or complete meals based on 7 reasons (cost, protein, calories, allergies, unavailability) and 4 ranking modes including **Protein per Rupee (g/₹)**.
6. **Weekly Nutrition Intelligence**: Powered by **Pandas** and **NumPy** to calculate 7-day averages, consistency scores, breakfast/slot protein gaps, skipped meal patterns, spending trends, week-over-week comparisons, and honest missing-data disclosures.
7. **Central AI Nutrition Assistant**: Context-aware conversational assistant connected to real user profile, targets, meal logs, NutriSwap, Adaptive Planner, and Weekly Intelligence. Never invents nutritional figures and always requests confirmation before modifying an existing diet plan.
8. **Adaptive Diet Planning**: Detects missed/skipped meals or surplus intake and proposes safe meal adjustments requiring user approval.
9. **Budget Planner & Restaurant Discovery**: Manage daily/weekly/monthly INR budgets, inspect protein-per-rupee rankings, and discover nearby restaurants via GPS/coordinates using OpenStreetMap Overpass or Google Places (without fabricating menus/nutrition).
10. **Meal Scheduler & Notifications**: Customize meal timings and schedule daily local reminders using **Expo Notifications**.

---

## Project Structure

```text
SMART FOOD PLANNING/
├── .env.example                 # Environment variable template
├── docker-compose.yml           # PostgreSQL 16 service definition
├── README.md
├── docs/
│   ├── API.md                   # Complete REST API documentation
│   └── DATABASE_SETUP.md        # PostgreSQL & Alembic schema setup guide
├── backend/
│   ├── requirements.txt         # Python dependencies
│   ├── alembic.ini              # Alembic migration config
│   ├── alembic/versions/        # Database schema migrations
│   ├── tests/                   # Pytest integration tests
│   └── app/
│       ├── main.py              # FastAPI entrypoint & router registration
│       ├── core/                # Config & JWT/bcrypt security
│       ├── db/                  # SQLAlchemy Base & Session
│       ├── models/              # 14 relational SQLAlchemy models
│       ├── schemas/             # Pydantic validation schemas
│       ├── data/                # Structured IFCT/USDA Indian & fitness foods
│       ├── services/            # Calculator, Planner, NutriSwap, Weekly Intel, AI, Restaurants
│       └── api/v1/              # REST API endpoints
└── mobile/
    ├── package.json             # Expo React Native dependencies
    ├── app.json                 # Android & iOS Expo configuration
    ├── App.js                   # Navigation & Paper/Auth providers
    └── src/
        ├── api/client.js        # Axios client & Expo host auto-detection
        ├── context/AuthContext.js
        ├── theme/theme.js
        ├── utils/notifications.js
        ├── components/UI.js
        └── screens/             # All 16 mobile screens
```

---

## 1. Prerequisites

- **Python 3.11+** (tested with Python 3.14)
- **Node.js 18+** & **npm**
- **PostgreSQL 15/16** (local install or Docker Desktop)
- **Expo Go** app on Android/iOS, or Android Studio / Xcode Simulator

---

## 2. Configure Environment Variables

Copy `.env.example` to `.env` in the project root (and optionally `backend/.env`):

```bash
cp .env.example .env
```

Edit `.env` to set:
- `SECRET_KEY`: a strong random secret for JWT signing
- `DATABASE_URL`: PostgreSQL URL (`postgresql+psycopg://nutripulse:nutripulse_secret@localhost:5432/nutripulse_db`)
- `GEMINI_API_KEY`: *(optional)* Google Gemini API key for natural-language AI explanations
- `USDA_FDC_API_KEY`: *(optional)* USDA FoodData Central key
- `GOOGLE_PLACES_API_KEY`: *(optional)* Google Places key (falls back to OpenStreetMap Overpass API automatically)

> **Security**: API keys are loaded strictly on the backend and are never exposed in the mobile app.

---

## 3. Configure PostgreSQL & Run Migrations

See [docs/DATABASE_SETUP.md](docs/DATABASE_SETUP.md) for full instructions. Quick start with Docker:

```bash
docker compose up -d
```

Then run Alembic migrations from `backend/`:

```bash
cd backend
python -m venv .venv
# Windows: .venv\Scripts\activate  |  macOS/Linux: source .venv/bin/activate
pip install -r requirements.txt
alembic upgrade head
```

---

## 4. Start the FastAPI Backend

From `backend/` with the virtual environment active:

```bash
uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload
```

- Health check: `http://localhost:8000/health`
- Interactive Swagger API docs: `http://localhost:8000/docs`

---

## 5. Install & Run the Expo Mobile Application

From `mobile/`:

```bash
cd mobile
npm install
npx expo start
```

### Running on Android (Expo Go or Emulator)
1. Ensure your FastAPI backend is running on port `8000` (`--host 0.0.0.0`).
2. **Physical Android/iOS device (Expo Go)**: Scan the QR code shown in the terminal with Expo Go. NutriPulse auto-detects your PC's LAN IP from Expo's `hostUri`. If your firewall blocks port 8000, allow inbound TCP port `8000` or tap **Configure Backend URL** on the Login screen and enter `http://<YOUR_PC_LAN_IP>:8000/api/v1`.
3. **Android Studio Emulator**: Press `a` in the Expo CLI (`10.0.2.2:8000` is automatically used).
4. **iOS Simulator (macOS)**: Press `i` in the Expo CLI (`127.0.0.1:8000` is automatically used).

---

## 6. Building for Android (APK/AAB) and iOS (IPA)

Install EAS CLI and configure production builds:

```bash
npm install -g eas-cli
cd mobile
eas login
eas build:configure
# Android APK / Play Store AAB
eas build --platform android --profile preview
# iOS IPA (requires Apple Developer account)
eas build --platform ios --profile preview
```

---

## 7. Running Backend Tests

```bash
cd backend
pytest -v
```
