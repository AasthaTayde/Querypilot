# QueryPilot 🚀

### AI-Assisted Natural Language SQL Query System for IT Companies

QueryPilot is an AI-powered application that allows employees and managers of IT companies to interact with organizational databases using natural language instead of writing SQL queries manually.

Users can ask questions in plain English, and QueryPilot uses Google Gemini to generate SQL queries, validates them for safety, executes permitted queries against a MySQL database, and presents the results.

---

## ✨ Key Features

- **Natural Language to SQL:** Convert plain-English questions into SQL queries using Google Gemini.
- **Dynamic Database Schema Discovery:** Retrieve database tables, columns, and relationships.
- **SQL Validation:** Validate generated queries using SQLGlot before execution.
- **Read-Only Query Execution:** Restrict query execution to permitted SELECT statements.
- **Query Results:** Retrieve and display results from the MySQL database.
- **Interactive Frontend:** React-based user interface for submitting questions and viewing responses.
- **REST API:** FastAPI backend for communication between the frontend, AI service, and database.

---

## 🏗️ Project Architecture

```text
QueryPilot/
│
├── backend/
│   ├── main.py
│   ├── database.py
│   ├── llm_service.py
│   ├── schema_service.py
│   ├── schemas.py
│   ├── sql_validator.py
│   ├── requirements.txt
│   ├── .env.example
│   └── tests/
│
├── frontend/
│   ├── src/
│   │   ├── App.jsx
│   │   ├── main.jsx
│   │   └── style.css
│   ├── package.json
│   ├── package-lock.json
│   └── .env.example
│
├── database/
│   ├── 01_create_database.sql
│   ├── 02_create_tables.sql
│   ├── 03_insert_sample_data.sql
│   └── README.md
│
├── README.md
└── START-HERE.txt
```

---

## 🛠️ Technology Stack

| Component | Technologies |
|---|---|
| Frontend | React, JavaScript, CSS |
| Backend | Python, FastAPI |
| Database | MySQL, SQLAlchemy, PyMySQL |
| AI Integration | Google Gemini API, Google GenAI SDK |
| SQL Validation | SQLGlot |
| API Testing | Swagger UI |
| Unit Testing | Pytest |
| Frontend Build Tool | Vite |
| Version Control | Git and GitHub |

---

## ⚙️ Installation and Setup

### Prerequisites

Install the following before running QueryPilot:

- Python
- Node.js and npm
- MySQL Server
- Git
- Google Gemini API key

### 1. Clone the Repository

```bash
git clone https://github.com/AasthaTayde/Querypilot.git
cd Querypilot
```

### 2. Set Up the MySQL Database

Execute the SQL scripts in the following order:

1. `database/01_create_database.sql`
2. `database/02_create_tables.sql`
3. `database/03_insert_sample_data.sql`

This creates the database, required tables, and sample records.

### 3. Configure the Backend

Navigate to the backend directory:

```powershell
cd backend
```

Create and activate a virtual environment:

```powershell
python -m venv venv
.\venv\Scripts\Activate.ps1
```

Install dependencies:

```powershell
pip install -r requirements.txt
```

Create your environment configuration file:

```powershell
Copy-Item .env.example .env
```

Update the `.env` file with your own MySQL connection details and Gemini API key.

**Never commit your `.env` file or expose API credentials.**

Start the backend server:

```powershell
uvicorn main:app --reload
```

Backend URL:

`http://127.0.0.1:8000`

API documentation:

`http://127.0.0.1:8000/docs`

### 4. Configure the Frontend

Open another terminal and navigate to the frontend directory:

```powershell
cd frontend
```

Install dependencies:

```powershell
npm install
```

Create the frontend environment file if required by the provided template:

```powershell
Copy-Item .env.example .env
```

Start the frontend:

```powershell
npm run dev
```

Open the local development URL displayed by Vite, typically:

`http://localhost:5173`

---

## 🔐 Security Approach

QueryPilot follows a safety-first approach to SQL execution.

- AI-generated SQL is validated before execution.
- Only permitted read-only SELECT queries should be executed.
- SQLGlot is used for SQL parsing and validation.
- Database credentials and API keys are stored in environment variables.
- A dedicated MySQL user with SELECT-only privileges is recommended as the primary database security boundary.

---

## 🧪 Testing

Run backend tests from the backend directory:

```powershell
python -m pytest -q
```

The test suite includes SQL validation tests.

---

## 📌 Current Project Status

**Development Status: Work in Progress**

The initial application setup has been completed.

| Component | Status |
|---|---|
| Project structure | Completed |
| MySQL database integration | Implemented |
| FastAPI backend | Implemented |
| Database schema discovery | Implemented |
| Gemini AI integration | Implemented |
| SQL validation | Implemented |
| React frontend | Implemented |
| Initial backend tests | Passed |
| Comprehensive application testing | Ongoing |

Features will be marked fully complete after appropriate testing and verification.

---

## 🔮 Future Enhancements

- Improved natural-language clarification handling.
- More comprehensive SQL safety tests.
- Query history and saved queries.
- Role-based access control.
- Improved error handling and AI query correction.
- Enhanced result visualization and analytics.
- Deployment and production configuration.

---

## 👩‍💻 Author

**Aastha Tayde**

GitHub: [@AasthaTayde](https://github.com/AasthaTayde)

---

## 📄 License

This project is currently under development. Licensing details will be added later.
