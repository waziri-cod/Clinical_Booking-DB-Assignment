
🏥 Clinical Booking System

A powerful, secure, and scalable healthcare management system built with MySQL and FastAPI to streamline patient care, doctor appointments, billing, and medical records.

✨ **Why This Project Matters**

Healthcare clinics often face challenges like:

- Long waiting times due to manual appointment booking.
- Lost or inconsistent patient records.
- Difficulty in tracking billing, prescriptions, and insurance claims.
- No centralized system connecting patients, doctors, staff, and services.

⚡ The Clinical Booking System solves these problems by offering a digital, relational database-powered solution that is reliable, extendable, and ready for real-world use.

🚀 **Features at a Glance**

👨‍⚕️ Patient & Doctor Management – securely store medical profiles.

📅 Appointment Scheduling – avoid double-bookings with time-slot validation.

💳 Billing & Insurance – generate invoices, manage payments, track insurance.

💊 Prescriptions & Medicines – streamline pharmacy integration.

🏥 Medical Records – centralized history of diagnoses, allergies, and treatments.

🔌 REST API (FastAPI) – easy integration with mobile apps, web dashboards, or external systems.

📊 Scalable MySQL Database – optimized with constraints, relationships, and indexing.

🏗 **Tech Stack**

- Backend Framework: FastAPI 🚀
- Database: MySQL
- ORM: SQLAlchemy
- Data Validation: Pydantic
- Server: Uvicorn

⚙️ **Installation & Setup**

1️⃣ Clone the Repository
```sh
git clone https://github.com/your-username/clinical-booking-system.git
cd clinical-booking-system
```

2️⃣ Import the Database
```sh
mysql -u root -p --port=3308 < clinical_booking_extended.sql
```

Confirm database is loaded:
```sql
USE clinical_booking;
SHOW TABLES;
```

3️⃣ Install API Dependencies
```sh
pip install -r requirements.txt
```

(requirements.txt will include FastAPI, SQLAlchemy, mysql-connector-python, etc.)

4️⃣ Run the FastAPI Server
```sh
uvicorn main:app --reload
```

API Docs → http://127.0.0.1:8000/docs

ReDoc Docs → http://127.0.0.1:8000/redoc

📌 **Example API Usage**

➕ Create a Patient

POST /patients/

```
{
  "first_name": "Waziri",
  "last_name": "Shaban",
  "date_of_birth": "1998-03-12",
  "gender": "Male",
  "phone": "+255700123456",
  "email": "waziri@example.com",
  "address": "Dar es Salaam"
}
```

➕ Book an Appointment

POST /appointments/

```
{
  "patient_id": 1,
  "doctor_id": 1,
  "appointment_datetime": "2025-10-01T09:00:00",
  "status": "Scheduled",
  "notes": "General checkup"
}
```

🎯 **Why You’ll Love This Project**

🔒 Security: Enforced with constraints (Primary Keys, Foreign Keys, Unique, Not Null).

🧩 Modular: Easy to extend (add staff roles, lab results, pharmacy stock, etc.).

⚡ Fast: Powered by FastAPI & MySQL for high performance.

📱 Integration Ready: Can connect to web dashboards, mobile apps, or hospital systems.

🌍 Real-World Impact: Helps reduce errors, improve patient experience, and modernize healthcare operations.

👨‍💻 **Author**

Waziri Shaban Waziri
📍 University of Dar es Salaam
Passionate about databases, ethics in AI, and digital health solutions.