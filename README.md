
#  Hospital Management System 

A simple MySQL-only database project for managing doctors, patients, appointments, and billing in a hospital.

---

##  Features
- Clean & normalized database structure (up to 3NF)
- Includes realistic sample data
- Includes useful queries for data analysis


---

##  Database Structure
Tables:
- `Department` — Hospital departments  
- `Doctor` — Doctor details  
- `Patient` — Patient records  
- `Appointment` — Appointment scheduling  
- `Billing` — Payment and billing details  

---

##  Example Queries
```sql
-- Show all doctors with their departments
SELECT d.doctor_name, dp.dept_name FROM Doctor d
JOIN Department dp ON d.dept_id = dp.dept_id;

-- Find total billing per patient
SELECT p.patient_name, SUM(b.amount)
FROM Billing b
JOIN Appointment a ON b.appointment_id = a.appointment_id
JOIN Patient p ON a.patient_id = p.patient_id
GROUP BY p.patient_name;
