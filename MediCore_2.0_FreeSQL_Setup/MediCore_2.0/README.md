# MediCore 2.0

MediCore is a four-role hospital management web application. This rebuild keeps the supplied frontend layout and uses Flask + Oracle Database.

## Stack
- Frontend: HTML, CSS, vanilla JavaScript (existing MediCore UI retained)
- Backend: Python Flask REST API
- Database: Oracle Database via `python-oracledb` (Thin mode)
- Authentication: JWT + Werkzeug password hashing

## Project layout

```text
MediCore_2.0/
├── frontend/                 # Admin, Doctor, Pharmacy and Instrument pages
├── backend/
│   ├── app.py                # Flask routes and business logic
│   ├── config.py             # Environment configuration
│   ├── database.py           # Oracle connection pool and transaction helpers
│   ├── seed_demo.py          # Demo role accounts
│   ├── settings.json
│   ├── .env.example
│   └── requirements.txt
├── database/
│   └── schema.sql             # Oracle DDL: 29 tables + indexes
└── tests/
```

## 1. Oracle database setup

1. Create or select an Oracle schema/user that the application can use.
2. Open `database/schema.sql` in Oracle SQL Developer or your Oracle SQL worksheet.
3. Run the script while connected as that schema owner. It creates the 29 tables and indexes; it does not drop existing tables or data.
4. The schema uses Oracle identity columns and therefore targets Oracle Database 12c or newer.

The application expects the schema objects to be created in the same user/schema used in the backend connection settings.

## 2. Configure the Oracle connection

1. In FreeSQL, open your worksheet and select **Connect to the Database** to view **Schema Connection Details**. Copy the schema username, hostname, port and service name. If you do not know the schema password, use FreeSQL's password regeneration option and save the new value securely; this changes the schema password.
2. Copy `backend/.env.example` to `backend/.env`.
3. Fill in `ORACLE_USER`, `ORACLE_PASSWORD`, and `ORACLE_DSN` (TCPS host:port/service).
4. Set a strong `SECRET_KEY`.

`ORACLE_DSN` is a DSN, not a browser URL. Typical local XE format is `localhost:1521/XEPDB1`. For FreeSQL, open **Connect to the Database → Schema Connection Details** and copy the hostname, port, service name and schema username. FreeSQL currently documents a TCPS DSN in the form `tcps://db.freesql.com:2484/<service_name>`; use the exact values displayed for your schema. Do not commit or share `.env`.

## 3. Install and run

Use Python 3.11+ (3.12 recommended):

```bash
cd MediCore_2.0
python -m venv .venv
```

Windows PowerShell:

```powershell
.venv\Scripts\Activate.ps1
pip install -r backend/requirements.txt
python backend/seed_demo.py
python -m backend.app
```

Open `http://127.0.0.1:5000`.

If you run the seed script from the project root, it is designed to be invoked as `python backend/seed_demo.py`; if your Python environment does not resolve the package imports, run it from the backend directory using `python seed_demo.py`.

## 4. Demo accounts

The seed script creates these demo accounts if they do not exist:

| Role | Username | Initial password |
|---|---|---|
| Admin | `admin` | `admin123` |
| Doctor | `doctor1` | `doctor123` |
| Doctor | `doctor2` | `doctor123` |
| Doctor | `doctor3` | `doctor123` |
| Pharmacy | `pharmacyhead` | `pharma123` |
| Instrument | `instrumenthead` | `instrument123` |

Change these passwords before using the application with real data. These are classroom/demo credentials only.

## 5. Verify connection

After starting Flask, open `http://127.0.0.1:5000/api/health`. A successful response confirms the Flask API can execute a simple query against Oracle.

## Important notes

- Never send Oracle passwords, wallet files, JWT secrets, or `.env` contents in chat or source archives.
- The SQL schema must be installed before starting the app.
- This package preserves the supplied UI. The stock-in/out and instrument issue/return screens have been switched to their transactional backend endpoints so the browser no longer edits inventory quantities directly.
- A live end-to-end verification still requires your Oracle database to be reachable with your own credentials. The project source can be prepared locally, but I cannot verify your private Oracle instance from this environment.
