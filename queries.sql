
-- 1. Show all doctors with their departments
SELECT d.doctor_name, d.specialization, dp.dept_name
FROM Doctor d
JOIN Department dp ON d.dept_id = dp.dept_id;

-- 2. List all appointments with doctor & patient names
SELECT a.appointment_id, a.appointment_date, d.doctor_name, p.patient_name, a.status
FROM Appointment a
JOIN Doctor d ON a.doctor_id = d.doctor_id
JOIN Patient p ON a.patient_id = p.patient_id;

-- 3. Find total billing amount for each patient
SELECT p.patient_name, SUM(b.amount) AS total_spent
FROM Billing b
JOIN Appointment a ON b.appointment_id = a.appointment_id
JOIN Patient p ON a.patient_id = p.patient_id
GROUP BY p.patient_name;

-- 4. Get appointments scheduled for a specific doctor
SELECT a.appointment_id, p.patient_name, a.appointment_date, a.status
FROM Appointment a
JOIN Patient p ON a.patient_id = p.patient_id
WHERE a.doctor_id = 2;

-- 5. Show all unpaid bills
SELECT b.bill_id, p.patient_name, b.amount, b.payment_status
FROM Billing b
JOIN Appointment a ON b.appointment_id = a.appointment_id
JOIN Patient p ON a.patient_id = p.patient_id
WHERE b.payment_status = 'Pending';




