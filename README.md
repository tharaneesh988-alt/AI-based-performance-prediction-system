# Student Performance Prediction System (EduPredict AI)

A complete, modern, full-stack college academic analytics platform powered by **React.js + Tailwind CSS**, **Python Flask**, **MySQL / MariaDB**, **Scikit-learn**, and **Recharts**.

It predicts student exam marks, GPA, performance tier (`High` / `Average` / `Low`), and academic risk (`Low Risk` / `Medium Risk` / `High Risk`) using genuinely trained Machine Learning models, while providing role-based dashboards for **Administrators**, **Faculty**, and **Students**, complete CRUD operations, visual analytics, and **PDF / Excel** report exports.

---

## Key Features & Modules

1. **Landing Page** — Modern hero section, platform features, workflow overview, stakeholder portals, login/register links, and footer.
2. **Authentication & RBAC** — Admin, Faculty, and Student login; public Student/Faculty registration; PBKDF2-SHA256 password hashing; token-based Forgot/Reset password workflow; secure logout; protected routes; automatic role-based redirect.
3. **Admin Dashboard** — Total students, faculty, departments, average marks, attendance statistics, high performers, at-risk students, department-wise bar chart, risk donut, monthly attendance trend, top/at-risk student tables.
4. **Student Management (CRUD)** — Add, view academic history modal, update, delete, live search, and filter by department, year, semester, and risk level. Saving student metrics automatically refreshes their ML prediction.
5. **Faculty Dashboard** — Assigned student roster, early intervention alerts, quick metric updates, subject-wise marks logging, monthly attendance logging, and academic history viewer.
6. **Student Dashboard** — Personal profile, attendance %, internal marks, assignment scores, previous GPA, ML predicted marks/GPA/category/risk, personalized improvement suggestions, attendance trend chart, benchmark vs. department average, marks & assignments tables, and personal PDF/Excel download.
7. **Machine Learning Prediction Lab** — Trains and compares **Random Forest**, **Decision Tree**, and **Logistic Regression** (+ companion regression models: Random Forest Regressor, Decision Tree Regressor, Ridge Regression) on 6 academic indicators. Displays real evaluation metrics (Accuracy, Precision, Recall, F1-Score, 5-fold CV, MAE, R², feature importances), class probability bars, personalized suggestions, batch re-prediction, and MySQL prediction history.
8. **Analytics** — Department-wise performance, semester-wise progression, attendance vs. predicted marks scatter plot, risk distribution donut, study hours impact chart, monthly attendance threshold trend, and side-by-side student comparison tool.
9. **Report Generation** — Download styled **PDF** (`ReportLab`) and **Excel (.xlsx)** (`OpenPyXL`) reports for any individual student or department-wide cohort.
10. **MySQL Database** — 8 relational tables (`departments`, `users`, `faculty`, `students`, `attendance`, `marks`, `assignments`, `predictions`) with foreign keys and indexes.

---

## Demo Login Credentials

| Role | Email | Password |
|------|-------|----------|
| **Administrator** | `admin@spps.edu` | `Admin@123` |
| **Faculty** | `ananya.sharma@spps.edu` | `Faculty@123` |
| **Student** | `student@spps.edu` | `Student@123` |

*(Additional seeded faculty: `vikram.patel@spps.edu`, `ramesh.krishnan@spps.edu`, `neha.kapoor@spps.edu` — all use `Faculty@123`. First 12 students also have accounts with `Student@123`.)*

---

## Project Structure

```
├── database/
│   └── schema.sql                 # MySQL / MariaDB schema (8 tables)
├── backend/
│   ├── app.py                     # Flask application & API health check
│   ├── config.py                  # Environment configuration
│   ├── db.py                      # PyMySQL helper & schema loader
│   ├── auth.py                    # Password hashing, JWT & RBAC decorators
│   ├── seed_db.py                 # Realistic college data + genuine ML seeding
│   ├── requirements.txt
│   ├── .env.example
│   ├── ml/
│   │   ├── train_model.py         # Real Scikit-learn training & evaluation
│   │   ├── predictor.py           # Runtime inference & suggestion generator
│   │   └── artifacts/             # Saved .joblib models, metrics.json, CSV
│   ├── routes/                    # Auth, Admin, Students, Faculty, ML, Analytics, Reports
│   └── services/
│       └── report_service.py      # ReportLab PDF & OpenPyXL Excel builders
├── frontend/
│   ├── package.json
│   ├── vite.config.js             # Dev proxy /api -> http://127.0.0.1:5000
│   └── src/
│       ├── pages/                 # All 11 application pages
│       ├── components/            # Layout, StatCard, Modal, RiskBadge, etc.
│       ├── context/               # AuthContext, ToastContext
│       └── services/api.js        # Fetch API wrapper with JWT & file downloads
├── start_db.bat                   # Starts local MariaDB server
├── start_backend.bat              # Starts Flask backend API
├── start_frontend.bat             # Starts React Vite dev server
└── start_all.bat                  # Launches all three services together
```

---

## Quick Start (This PC — Pre-installed!)

Double-click **`start_all.bat`** in the project folder, or start each service individually:

1. **`start_db.bat`** — MariaDB (MySQL-compatible) on `127.0.0.1:3306`
2. **`start_backend.bat`** — Flask API on `http://127.0.0.1:5000`
3. **`start_frontend.bat`** — React + Vite UI on `http://localhost:5173`

Open **http://localhost:5173** in your browser.

---

## Manual Setup Instructions (Any Machine)

### Prerequisites
- Python 3.11+
- Node.js 20+
- MySQL 8.0+ or MariaDB 10.6+

### 1. Configure Backend & Database
```bash
cd backend
cp .env.example .env
# Edit .env with your MySQL host, port, user, and password

python -m venv .venv
.venv\Scripts\activate      # Windows
# source .venv/bin/activate # macOS/Linux

pip install -r requirements.txt
```

### 2. Train Machine Learning Models
```bash
cd backend
python ml/train_model.py
# Or train on your own CSV dataset:
# python ml/train_model.py --csv path/to/your_data.csv
```
This trains Random Forest, Decision Tree, and Logistic Regression classifiers plus matching marks/GPA regressors, saving artifacts and evaluation metrics to `backend/ml/artifacts/`.

### 3. Initialize MySQL Schema & Seed Realistic Data
Make sure MySQL / MariaDB is running, then run:
```bash
cd backend
python seed_db.py
```
This creates `student_performance_db`, builds all 8 tables from `database/schema.sql`, seeds 6 departments, 12 faculty, 120 students, 600 attendance logs, 600 subject marks, 360 assignments, and runs the trained Random Forest model to store 120 genuine ML predictions.

### 4. Start Flask Backend
```bash
cd backend
python app.py
```
Verify at `http://127.0.0.1:5000/api/health`.

### 5. Install & Start React Frontend
```bash
cd frontend
npm install
npm run dev
```
Open `http://localhost:5173`.
