create database hospital_management_system;
use hospital_management_system;
create table department (
dept_id int auto_increment primary key,
dept_name varchar(50),
phone varchar(20),
location varchar(50)
);
insert into department (dept_name, phone, location)
values
('Cardiology', '044-1001', 'Block A, Floor 1'),
('Neurology', '044-1002', 'Block B, Floor 2'),
('Orthopedics', '044-1003', 'Block A, Floor 3'),
('Pediatrics', '044-1004', 'Block C, Floor 1'),
('General OPD', '044-1005', 'Block C, Floor 2');
create table doctors (
doct_id int auto_increment primary key,
first_name varchar(30),
last_name varchar(30),
specialization varchar(50),
dept_id int,
phone varchar(15),
email varchar(100),
salary decimal(10,2),
join_date date,
foreign key (dept_id) references department(dept_id)
);
insert into doctors (first_name, last_name, specialization, dept_id, phone, email, salary, join_date)
values
('Arjun', 'Sharma', 'Cardiac Surgeon', 1, '9876541001', 'arjun@hospital.com', 120000, '2018-06-01'),
('Meena', 'Iyer', 'Cardiologist', 1, '9876541002', 'meena@hospital.com', 110000, '2020-03-10'),
('Priya', 'Nair', 'Neurologist', 2, '9876541003', 'priya@hospital.com', 108000, '2019-03-15'),
('Rajesh', 'Kumar', 'Neurosurgeon', 2, '9876541004', 'rajesh@hospital.com', 125000, '2021-01-09'),
('Ram', 'Kumar', 'Orthopedic Surgeon', 3, '9876541005', 'ram@hospital.com', 100000, '2020-04-15'),
('Sneha', 'Iyer', 'Pediatrician', 4, '9876541006', 'sneha@hospital.com', 124000, '2017-03-16'),
('Karthick', 'Reddy', 'General Physician', 5, '9876541007', 'karthick@hospital.com', 150000, '2015-01-23'),
('Hari', 'Kumar', 'General Physician', 5, '9876541008', 'hari@hospital.com', 155000, '2017-05-25');
create table patient (
patient_id int auto_increment primary key,
first_name varchar(30),
last_name varchar(30),
date_of_birth date,
gender enum('Male','Female','Other'),
blood_group varchar(5),
phone varchar(15),
address varchar(50)
);
insert into patient (first_name, last_name, date_of_birth, gender, blood_group, phone, address)
values
('Arun', 'Kumar', '1985-04-12', 'Male', 'O+', '9876541101', 'Chennai'),
('Priya', 'Nair', '1990-07-23', 'Female', 'A+', '9876541102', 'Coimbatore'),
('Suresh', 'Raj', '1978-11-05', 'Male', 'B+', '9876541103', 'Madurai'),
('Deepa', 'Iyer', '1995-01-30', 'Female', 'AB-', '9876541104', 'Trichy'),
('Murugan', 'Selvam', '1970-09-18', 'Male', 'O-', '9876541105', 'Salem'),
('Kavitha', 'Menon', '1988-03-09', 'Female', 'A-', '9876541106', 'Vellore'),
('Rajesh', 'Singh', '1982-08-14', 'Male', 'B-', '9876541107', 'Chennai'),
('Anitha', 'Das', '1993-12-25', 'Female', 'AB+', '9876541108', 'Madurai'),
('Vijay', 'Pillai', '1975-06-30', 'Male', 'O+', '9876541109', 'Trichy'),
('Lakshmi', 'Reddy', '1998-02-14', 'Female', 'B+', '9876541110', 'Chennai'),
('Karthik', 'Rajan', '1980-07-19', 'Male', 'O+', '9876541111', 'Chennai'),
('Meena', 'Pillai', '1992-09-22', 'Female', 'A+', '9876541112', 'Vellore'),
('Bala', 'Krishnan', '1976-03-14', 'Male', 'B+', '9876541113', 'Madurai'),
('Saranya', 'Kumar', '1997-11-30', 'Female', 'O-', '9876541114', 'Trichy'),
('Ganesh', 'Murugan', '1983-05-17', 'Male', 'AB+', '9876541115', 'Salem'),
('Revathi', 'Nair', '1991-08-28', 'Female', 'A-', '9876541116', 'Chennai'),
('Senthil', 'Kumar', '1979-12-10', 'Male', 'B-', '9876541117', 'Coimbatore'),
('Divya', 'Raj', '1994-04-05', 'Female', 'O+', '9876541118', 'Chennai'),
('Manoj', 'Das', '1987-10-22', 'Male', 'AB-', '9876541119', 'Madurai'),
('Nisha', 'Iyer', '1996-06-18', 'Female', 'B+', '9876541120', 'Trichy'),
('Arjun', 'Sharma', '1986-02-14', 'Male', 'O+', '9876541121', 'Chennai'),
('Pooja', 'Menon', '1993-08-19', 'Female', 'A+', '9876541122', 'Trichy'),
('Ravi', 'Verma', '1981-04-25', 'Male', 'B+', '9876541123', 'Madurai'),
('Swetha', 'Pillai', '1998-12-12', 'Female', 'AB+', '9876541124', 'Chennai'),
('Dinesh', 'Raj', '1977-07-07', 'Male', 'O-', '9876541125', 'Salem'),
('Rekha', 'Kumar', '1989-10-15', 'Female', 'A-', '9876541126', 'Vellore'),
('Praveen', 'Nair', '1984-01-20', 'Male', 'B-', '9876541127', 'Chennai'),
('Usha', 'Reddy', '1995-05-30', 'Female', 'O+', '9876541128', 'Coimbatore'),
('Sunil', 'Das', '1972-09-08', 'Male', 'AB-', '9876541129', 'Trichy'),
('Geetha', 'Iyer', '1990-03-22', 'Female', 'B+', '9876541130', 'Chennai'),
('Mohan', 'Krishnan', '1985-11-14', 'Male', 'O+', '9876541131', 'Madurai'),
('Padma', 'Singh', '1992-06-28', 'Female', 'A+', '9876541132', 'Chennai'),
('Vikram', 'Murugan', '1978-08-05', 'Male', 'B+', '9876541133', 'Trichy'),
('Shalini', 'Nair', '1996-02-18', 'Female', 'O-', '9876541134', 'Vellore'),
('Harish', 'Kumar', '1983-12-25', 'Male', 'AB+', '9876541135', 'Chennai'),
('Brindha', 'Raj', '1991-04-12', 'Female', 'A-', '9876541136', 'Madurai'),
('Naveen', 'Pillai', '1980-09-19', 'Male', 'B-', '9876541137', 'Trichy'),
('Keerthi', 'Das', '1994-07-22', 'Female', 'O+', '9876541138', 'Chennai'),
('Surya', 'Iyer', '1976-03-30', 'Male', 'AB-', '9876541139', 'Salem'),
('Lavanya', 'Kumar', '1997-11-05', 'Female', 'B+', '9876541140', 'Chennai'),
('Rohit', 'Sharma', '1988-05-10', 'Male', 'O+', '9876541141', 'Chennai'),
('Ananya', 'Nair', '1995-09-15', 'Female', 'A+', '9876541142', 'Trichy'),
('Kiran', 'Kumar', '1982-02-28', 'Male', 'B+', '9876541143', 'Madurai'),
('Sruthi', 'Iyer', '1999-07-19', 'Female', 'AB-', '9876541144', 'Chennai'),
('Prakash', 'Raj', '1975-11-22', 'Male', 'O-', '9876541145', 'Vellore'),
('Nithya', 'Pillai', '1993-04-08', 'Female', 'A-', '9876541146', 'Coimbatore'),
('Ashwin', 'Das', '1986-08-14', 'Male', 'B-', '9876541147', 'Trichy'),
('Dharani', 'Reddy', '1991-12-30', 'Female', 'AB+', '9876541148', 'Chennai'),
('Selvam', 'Murugan', '1978-06-25', 'Male', 'O+', '9876541149', 'Madurai'),
('Preethi', 'Menon', '1997-03-12', 'Female', 'B+', '9876541150', 'Chennai');
create table nurses (
nurse_id int auto_increment primary key,
first_name varchar(30),
last_name varchar(30),
dept_id int,
phone varchar(15),
shift enum('Morning','Evening','Night'),
salary decimal(10,2),
foreign key (dept_id) references department(dept_id)
);
insert into nurses (first_name, last_name, dept_id, phone, shift, salary)
values
('Latha', 'Devi', 1, '9600001111', 'Morning', 45000),
('Rekha', 'Sundaram', 2, '9600002222', 'Evening', 43000),
('Geetha', 'Raman', 3, '9600003333', 'Night', 44000),
('Pooja', 'Venkat', 4, '9600004444', 'Morning', 42000),
('Anitha', 'Kumar', 5, '9600005555', 'Evening', 41000),
('Kavitha', 'Raj', 1, '9600006666', 'Night', 43000),
('Sunitha', 'Devi', 2, '9600007777', 'Morning', 44000),
('Priya', 'Menon', 3, '9600008888', 'Evening', 42000),
('Divya', 'Nair', 4, '9600009999', 'Night', 43000),
('Meena', 'Iyer', 5, '9600010000', 'Morning', 41000),
('Saranya', 'Kumar', 1, '9600011111', 'Evening', 45000),
('Nithya', 'Raj', 2, '9600012222', 'Night', 42000),
('Revathi', 'Pillai', 3, '9600013333', 'Morning', 44000),
('Shalini', 'Reddy', 4, '9600014444', 'Evening', 43000),
('Bharathi', 'Krishnan', 5, '9600015555', 'Night', 41000);

create table rooms (
room_id int auto_increment primary key,
room_number varchar(10),
room_type enum('General','Semi-Private','Private','ICU'),
dept_id int,
capacity int,
is_available boolean default true,
daily_charge decimal(8,2),
foreign key (dept_id) references department(dept_id)
);
insert into rooms (room_number, room_type, dept_id, capacity, is_available, daily_charge)
values
('R101', 'General', 1, 4, true, 800),
('R102', 'Semi-Private', 1, 2, true, 1500),
('R103', 'Private', 2, 1, true, 3000),
('R104', 'ICU', 2, 1, false, 6000),
('R105', 'General', 3, 4, true, 800),
('R106', 'Semi-Private', 3, 2, true, 1500),
('R107', 'Private', 4, 1, true, 3000),
('R108', 'ICU', 4, 1, false, 6000),
('R109', 'General', 5, 4, true, 800),
('R110', 'Private', 5, 1, true, 3000);
create table appointments (
appointment_id int auto_increment primary key,
patient_id int,
dept_id int,
appointment_date date,
reason varchar(100),
status enum('Scheduled','Completed','Cancelled') default 'Scheduled',
foreign key (patient_id) references patient(patient_id),
foreign key (dept_id) references department(dept_id)
);
insert into appointments (patient_id, dept_id, appointment_date, reason, status)
values
(1, 1, '2024-01-05', 'Mild chest discomfort', 'Completed'),
(2, 2, '2024-01-18', 'Frequent headaches', 'Completed'),
(3, 3, '2024-02-10', 'Mild knee pain', 'Completed'),
(4, 4, '2024-02-25', 'Mild fever in child', 'Completed'),
(5, 5, '2024-03-08', 'Mild stomach ache', 'Completed'),
(6, 1, '2024-03-20', 'Routine heart checkup', 'Completed'),
(7, 2, '2024-04-05', 'Slight dizziness', 'Completed'),
(8, 3, '2024-04-18', 'Shoulder stiffness', 'Completed'),
(9, 5, '2024-05-12', 'Cold and cough', 'Completed'),
(10, 4, '2024-05-28', 'Routine child checkup', 'Completed'),
(11, 1, '2024-06-10', 'Palpitations', 'Completed'),
(12, 2, '2024-06-25', 'Tingling in hands', 'Completed'),
(13, 3, '2024-07-08', 'Hip discomfort', 'Completed'),
(14, 5, '2024-07-22', 'Sore throat', 'Completed'),
(15, 4, '2024-08-05', 'Routine child checkup', 'Completed'),
(21, 1, '2025-01-10', 'Mild breathlessness', 'Completed'),
(22, 2, '2025-01-28', 'Mild headache', 'Completed'),
(23, 3, '2025-02-15', 'Knee stiffness', 'Completed'),
(24, 4, '2025-02-28', 'Child loss of appetite', 'Completed'),
(25, 5, '2025-03-10', 'Body weakness', 'Completed'),
(26, 1, '2025-03-25', 'Routine heart checkup', 'Completed'),
(27, 2, '2025-04-08', 'Mild dizziness', 'Completed'),
(28, 3, '2025-04-22', 'Back discomfort', 'Completed'),
(29, 5, '2025-05-15', 'Mild stomach pain', 'Completed'),
(30, 4, '2025-05-28', 'Routine child checkup', 'Completed'),
(31, 1, '2025-06-10', 'Routine heart checkup', 'Completed'),
(33, 2, '2025-07-08', 'Blurred vision', 'Completed'),
(35, 1, '2025-08-10', 'Shortness of breath', 'Completed'),
(37, 1, '2025-09-15', 'Chest pain on walking', 'Completed'),
(40, 3, '2025-11-12', 'Leg pain', 'Completed'),
(41, 1, '2026-01-08', 'Chest tightness', 'Completed'),
(42, 2, '2026-01-22', 'Frequent dizziness', 'Completed'),
(43, 3, '2026-02-10', 'Knee pain', 'Completed'),
(44, 5, '2026-02-25', 'Sore throat', 'Completed'),
(45, 4, '2026-03-05', 'Child fever', 'Completed'),
(48, 4, '2026-04-15', 'Child cough and cold', 'Completed'),
(49, 1, '2026-04-25', 'Routine heart checkup', 'Scheduled'),
(50, 2, '2026-04-28', 'Routine brain checkup', 'Scheduled');
create table admissions (
admission_id int auto_increment primary key,
patient_id int,
room_id int,
dept_id int,
admit_date date,
discharge_date date,
diagnosis text,
admission_type enum('Normal','Emergency') default 'Normal',
status enum('Admitted','Discharged') default 'Admitted',
foreign key (patient_id) references patient(patient_id),
foreign key (room_id) references rooms(room_id),
foreign key (dept_id) references department(dept_id)
);
insert into admissions (patient_id, room_id, dept_id, admit_date, discharge_date, diagnosis, admission_type, status)
values
(1, 1, 1, '2024-01-06', '2024-01-13', 'Heart blockage', 'Normal', 'Discharged'),
(3, 5, 3, '2024-02-11', '2024-02-18', 'ACL tear surgery', 'Normal', 'Discharged'),
(7, 3, 2, '2024-04-06', '2024-04-13', 'Severe migraine', 'Normal', 'Discharged'),
(11, 2, 1, '2024-06-11', '2024-06-20', 'Heart blockage', 'Normal', 'Discharged'),
(16, 4, 2, '2024-08-20', '2024-08-31', 'Brain stroke', 'Emergency', 'Discharged'),
(19, 9, 5, '2024-10-16', '2024-10-23', 'Gastritis', 'Emergency', 'Discharged'),
(21, 1, 1, '2025-01-11', '2025-01-20', 'Cardiac arrest', 'Normal', 'Discharged'),
(23, 5, 3, '2025-02-16', '2025-02-25', 'Spine injury', 'Normal', 'Discharged'),
(29, 9, 5, '2025-05-16', '2025-05-23', 'Stomach ulcer', 'Emergency', 'Discharged'),
(33, 3, 2, '2025-07-09', '2025-07-20', 'Brain tumor', 'Normal', 'Discharged'),
(37, 2, 1, '2025-09-16', '2025-09-28', 'Heart valve issue', 'Normal', 'Discharged'),
(20, 6, 3, '2025-11-10', '2025-11-18', 'Knee ligament tear', 'Emergency', 'Discharged'),
(41, 1, 1, '2026-01-09', '2026-01-18', 'Heart blockage', 'Normal', 'Discharged'),
(43, 6, 3, '2026-02-11', '2026-02-20', 'ACL surgery', 'Normal', 'Discharged'),
(46, 4, 2, '2026-03-15', '2026-03-25', 'Brain hemorrhage', 'Emergency', 'Discharged'),
(47, 4, 2, '2026-04-02', null, 'Brain stroke', 'Emergency', 'Admitted'),
(49, 8, 4, '2026-04-16', null, 'Child pneumonia', 'Emergency', 'Admitted');

create table medications (
medication_id int auto_increment primary key,
med_name varchar(100),
category varchar(50),
manufacturer varchar(100),
unit_price decimal(8,2),
stock_qty int,
expiry_date date
);
insert into medications (med_name, category, manufacturer, unit_price, stock_qty, expiry_date)
values
('Aspirin 75mg', 'Antiplatelet', 'Sun Pharma', 5.00, 500, '2027-06-01'),
('Atorvastatin 10mg', 'Statin', 'Cipla', 20.00, 300, '2027-08-01'),
('Paracetamol 500mg', 'Analgesic', 'Dr Reddys', 2.50, 1000, '2027-12-01'),
('Ibuprofen 400mg', 'NSAID', 'Ranbaxy', 8.00, 400, '2027-05-01'),
('Amoxicillin 250mg', 'Antibiotic', 'Cipla', 15.00, 300, '2027-03-01'),
('Omeprazole 20mg', 'Antacid', 'Dr Reddys', 12.00, 350, '2027-09-01'),
('Amlodipine 5mg', 'Antihypertensive', 'Cipla', 18.00, 200, '2027-10-01'),
('Clopidogrel 75mg', 'Antiplatelet', 'Sun Pharma', 25.00, 150, '2027-04-01'),
('Diclofenac 50mg', 'NSAID', 'Ranbaxy', 9.00, 300, '2027-11-01'),
('Azithromycin 500mg', 'Antibiotic', 'Sun Pharma', 22.00, 250, '2027-07-01');
create table prescriptions (
prescription_id int auto_increment primary key,
appointment_id int,
medication_id int,
dosage varchar(50),
frequency varchar(50),
duration_days int,
foreign key (appointment_id) references appointments(appointment_id),
foreign key (medication_id) references medications(medication_id)
);
insert into prescriptions (appointment_id, medication_id, dosage, frequency, duration_days)
values
(1, 1, '75mg', 'Once daily', 30),
(1, 2, '10mg', 'Once daily', 90),
(2, 3, '500mg', 'Twice daily', 5),
(3, 4, '400mg', 'Thrice daily', 7),
(4, 3, '500mg', 'Twice daily', 3),
(5, 6, '20mg', 'Once daily', 14),
(6, 7, '5mg', 'Once daily', 30),
(7, 3, '500mg', 'Once daily', 5),
(8, 9, '50mg', 'Twice daily', 7),
(9, 5, '250mg', 'Thrice daily', 7),
(11, 8, '75mg', 'Once daily', 60),
(12, 3, '500mg', 'Twice daily', 5),
(13, 4, '400mg', 'Twice daily', 7),
(14, 10, '500mg', 'Once daily', 5),
(16, 1, '75mg', 'Once daily', 30),
(17, 6, '20mg', 'Once daily', 14),
(18, 3, '500mg', 'Twice daily', 5),
(21, 1, '75mg', 'Once daily', 30),
(22, 3, '500mg', 'Twice daily', 5),
(23, 9, '50mg', 'Twice daily', 7);
create table lab_tests (
test_id int auto_increment primary key,
patient_id int,
dept_id int,
test_name varchar(100),
test_date date,
result text,
status enum('Pending','Completed','Cancelled') default 'Pending',
cost decimal(8,2),
foreign key (patient_id) references patient(patient_id),
foreign key (dept_id) references department(dept_id)
);
insert into lab_tests (patient_id, dept_id, test_name, test_date, result, status, cost)
values
(1, 1, 'ECG', '2024-01-06', 'ST depression found', 'Completed', 500.00),
(1, 1, 'Lipid profile', '2024-01-07', 'LDL high 180', 'Completed', 800.00),
(3, 3, 'Xray knee', '2024-02-11', 'ACL tear confirmed', 'Completed', 600.00),
(7, 2, 'CT scan brain', '2024-04-06', 'Inflammation found', 'Completed', 2500.00),
(11, 1, 'ECG', '2024-06-11', 'Irregular heartbeat', 'Completed', 500.00),
(11, 1, 'Echo', '2024-06-12', 'Weak heart muscle found', 'Completed', 1500.00),
(16, 2, 'MRI brain', '2024-08-20', 'Blood clot found', 'Completed', 3500.00),
(19, 5, 'Blood CBC', '2024-10-16', 'WBC slightly high', 'Completed', 400.00),
(21, 1, 'ECG', '2025-01-11', 'Cardiac arrest signs', 'Completed', 500.00),
(23, 3, 'MRI spine', '2025-02-16', 'Disc bulge found', 'Completed', 3500.00),
(29, 5, 'Endoscopy', '2025-05-16', 'Stomach ulcer confirmed', 'Completed', 2000.00),
(33, 2, 'MRI brain', '2025-07-09', 'Tumor found right lobe', 'Completed', 3500.00),
(37, 1, 'Echo', '2025-09-16', 'Valve leakage found', 'Completed', 1500.00),
(20, 3, 'Xray knee', '2025-11-10', 'Ligament tear confirmed', 'Completed', 600.00),
(41, 1, 'ECG', '2026-01-09', 'ST depression found', 'Completed', 500.00),
(43, 3, 'Xray knee', '2026-02-11', 'ACL tear confirmed', 'Completed', 600.00),
(46, 2, 'CT scan brain', '2026-03-15', 'Hemorrhage confirmed', 'Completed', 2500.00),
(47, 2, 'MRI brain', '2026-04-02', null, 'Pending', 3500.00),
(49, 4, 'Blood CBC', '2026-04-16', null, 'Pending', 400.00);
create table bills (
bill_id int auto_increment primary key,
patient_id int,
admission_id int,
bill_date date,
room_charge decimal(10,2) default 0,
doctor_charge decimal(10,2) default 0,
medicine_charge decimal(10,2) default 0,
lab_charge decimal(10,2) default 0,
total_amount decimal(10,2),
paid_amount decimal(10,2) default 0,
payment_status enum('Paid','Unpaid','Partial') default 'Unpaid',
foreign key (patient_id) references patient(patient_id),
foreign key (admission_id) references admissions(admission_id)
);
insert into bills (patient_id, admission_id, bill_date, room_charge, doctor_charge, medicine_charge, lab_charge, total_amount, paid_amount, payment_status)
values
(1, 1, '2024-01-13', 5600, 2000, 1500, 1300, 10400, 10400, 'Paid'),
(3, 2, '2024-02-18', 5600, 2000, 1000, 600, 9200, 9200, 'Paid'),
(7, 3, '2024-04-13', 21000, 2000, 1200, 2500, 26700, 26700, 'Paid'),
(11, 4, '2024-06-20', 13500, 2000, 1500, 2000, 19000, 19000, 'Paid'),
(16, 5, '2024-08-31', 66000, 3000, 2000, 3500, 74500, 74500, 'Paid'),
(19, 6, '2024-10-23', 5600, 2000, 800, 400, 8800, 8800, 'Paid'),
(21, 7, '2025-01-20', 5600, 2000, 1800, 500, 9900, 9900, 'Paid'),
(23, 8, '2025-02-25', 5600, 2000, 1500, 3500, 12600, 12600, 'Paid'),
(29, 9, '2025-05-23', 5600, 2000, 1000, 2000, 10600, 10600, 'Paid'),
(33, 10, '2025-07-20', 33000, 3000, 2000, 3500, 41500, 41500, 'Paid'),
(37, 11, '2025-09-28', 18000, 3000, 2000, 1500, 24500, 24500, 'Paid'),
(20, 12, '2025-11-18', 9600, 2000, 1000, 600, 13200, 13200, 'Paid'),
(41, 13, '2026-01-18', 5600, 2000, 1500, 500, 9600, 5000, 'Partial'),
(43, 14, '2026-02-20', 13500, 2000, 1200, 600, 17300, 4000, 'Partial'),
(46, 15, '2026-03-25', 30000, 3000, 2000, 2500, 37500, 10000, 'Partial'),
(47, 16, '2026-04-30', 16800, 3000, 2000, 3500, 25300, 0, 'Unpaid'),
(49, 17, '2026-04-30', 8400, 2000, 1000, 400, 11800, 0, 'Unpaid');
create table staff (
staff_id int auto_increment primary key,
first_name varchar(30),
last_name varchar(30),
job_title varchar(50),
dept_id int,
phone varchar(15),
salary decimal(10,2),
hire_date date,
foreign key (dept_id) references department(dept_id)
);
insert into staff (first_name, last_name, job_title, dept_id, phone, salary, hire_date)
values
('Ramesh', 'Kumar', 'Receptionist', 1, '9700001111', 25000, '2020-01-10'),
('Sathya', 'Priya', 'Lab Technician', 2, '9700002222', 32000, '2019-06-15'),
('Bala', 'Murugan', 'Pharmacist', 3, '9700003333', 35000, '2021-03-01'),
('Vijay', 'Anand', 'HR Manager', 5, '9700004444', 55000, '2018-08-20'),
('Nirmala', 'Devi', 'Housekeeping', 4, '9700005555', 18000, '2022-01-05'),
('Prakash', 'Raj', 'Security Guard', 1, '9700006666', 20000, '2021-07-10'),
('Meena', 'Sundaram', 'Lab Technician', 1, '9700007777', 32000, '2020-09-15'),
('Suresh', 'Pillai', 'Receptionist', 2, '9700008888', 25000, '2022-05-20'),
('Kavitha', 'Nair', 'Pharmacist', 4, '9700009999', 35000, '2019-11-01'),
('Arjun', 'Das', 'IT Support', 5, '9700010000', 40000, '2023-02-14');
create table salary (
salary_id int auto_increment primary key,
employee_id int,
employee_type enum('Doctor','Nurse','Staff'),
basic_pay decimal(10,2),
allowance decimal(10,2),
deduction decimal(10,2),
bonus decimal(10,2),
net_salary decimal(10,2),
salary_month int,
salary_year int,
payment_date date,
payment_status enum('Paid','Pending')
);
insert into salary (employee_id, employee_type, basic_pay, allowance, deduction, bonus, net_salary, salary_month, salary_year, payment_date, payment_status)
values
(1, 'Doctor', 120000, 10000, 5000, 5000, 130000, 1, 2026, '2026-01-31', 'Paid'),
(2, 'Doctor', 110000, 10000, 5000, 0, 115000, 1, 2026, '2026-01-31', 'Paid'),
(3, 'Doctor', 108000, 8000, 4000, 0, 112000, 1, 2026, '2026-01-31', 'Paid'),
(4, 'Doctor', 125000, 10000, 5000, 5000, 135000, 1, 2026, '2026-01-31', 'Paid'),
(5, 'Doctor', 100000, 8000, 4000, 0, 104000, 1, 2026, '2026-01-31', 'Paid'),
(6, 'Doctor', 124000, 10000, 5000, 0, 129000, 1, 2026, '2026-01-31', 'Paid'),
(7, 'Doctor', 150000, 12000, 6000, 5000, 161000, 1, 2026, '2026-01-31', 'Paid'),
(8, 'Doctor', 155000, 12000, 6000, 5000, 166000, 1, 2026, '2026-01-31', 'Paid'),
(1, 'Nurse', 45000, 3000, 1000, 0, 47000, 1, 2026, '2026-01-31', 'Paid'),
(2, 'Nurse', 43000, 3000, 1000, 0, 45000, 1, 2026, '2026-01-31', 'Paid'),
(3, 'Nurse', 44000, 3000, 1000, 0, 46000, 1, 2026, '2026-01-31', 'Paid'),
(1, 'Staff', 25000, 2000, 500, 0, 26500, 1, 2026, '2026-01-31', 'Paid'),
(2, 'Staff', 32000, 2000, 500, 1000, 34500, 1, 2026, '2026-01-31', 'Paid'),
(3, 'Staff', 35000, 2000, 500, 0, 36500, 1, 2026, '2026-01-31', 'Paid'),
(4, 'Staff', 55000, 5000, 2000, 5000, 63000, 1, 2026, '2026-01-31', 'Paid'),
(1, 'Doctor', 120000, 10000, 5000, 0, 125000, 2, 2026, '2026-02-28', 'Paid'),
(2, 'Doctor', 110000, 10000, 5000, 0, 115000, 2, 2026, '2026-02-28', 'Paid'),
(3, 'Doctor', 108000, 8000, 4000, 0, 112000, 2, 2026, '2026-02-28', 'Paid'),
(1, 'Doctor', 120000, 10000, 5000, 0, 125000, 3, 2026, '2026-03-31', 'Paid'),
(2, 'Doctor', 110000, 10000, 5000, 0, 115000, 3, 2026, '2026-03-31', 'Paid'),
(3, 'Doctor', 108000, 8000, 4000, 5000, 117000, 3, 2026, '2026-03-31', 'Paid'),
(1, 'Nurse', 45000, 3000, 1000, 0, 47000, 3, 2026, '2026-03-31', 'Paid'),
(1, 'Doctor', 120000, 10000, 5000, 0, 125000, 4, 2026, null, 'Pending'),
(2, 'Doctor', 110000, 10000, 5000, 0, 115000, 4, 2026, null, 'Pending'),
(3, 'Doctor', 108000, 8000, 4000, 0, 112000, 4, 2026, null, 'Pending'),
(1, 'Nurse', 45000, 3000, 1000, 0, 47000, 4, 2026, null, 'Pending'),
(1, 'Staff', 25000, 2000, 500, 0, 26500, 4, 2026, null, 'Pending');
-- ddl commond question
alter table  patient add column email varchar(50);
select * from patient;
alter table appointments modify  reason varchar(100);
alter table patient rename column address to city;
alter table doctors add column experience_years int;
alter table doctors drop experience_years;
truncate table salary;
select * from salary;
describe bills;
show tables;
--dml--  
insert into patient (first_name, last_name, date_of_birth, gender, blood_group, phone, city)
values('Suresh', 'Raj', '1978-11-05', 'Male', 'B+', '9876541103', 'Madurai');
insert into doctors(first_name,last_name, specialization,dept_id,phone, email, salary, join_date)
values ('Meena', 'nair','cardiologist', '1', '9001122334', 'meena@gmail.com', 75000, '2024-06-15');
update patient set phone='9655381271' where patient_id=1;
update doctors set salary=salary * 1.10 where dept_id=1;
delete medicine where stock =0;
update bills set payment_status='paid' where bill_id=1;
update rooms set is_available=1 where room_number='R104';
use hospital_management_system;
show tables;
select * from medications;
select * from patient;
select first_name,last_name,blood_group from patient;
select * from doctors;
select first_name,doct_id from doctors where dept_id=1;
select first_name from patient where  gender='female';
select * from rooms;
select room_number from rooms where is_available=1;
select  *  from patient; 
select appointment_id,patient_id from appointments where status='completed';
select first_name from patient where first_name like 'a%';
select * from medications;
select * from bills;
select bill_id,total_amount from bills where total_amount between 5000 and 20000;
select first_name,doct_id,salary from doctors where salary between 100000 and 130000;
select first_name,patient_id from patient where blood_group in('O+','A+','B');
delete from medications where stock_qty=0;
select * from appointments;
select appointment_id,status from appointments where status in('scheduled','completed');
select * from admissions;
select admission_id,patient_id ,discharge_date from admissions where discharge_date is null;
show tables;
select * from lab_tests;
select test_id,patient_id,result from lab_tests where result is not null;
select salary,doct_id from doctors order by salary desc;
select date_of_birth from patient order by date_of_birth;
select * from patient;
select * from appointments;
select appointment_date from appointments order by appointment_date desc limit 5;
select patient_id, first_name,city from patient where city='chennai';
select * from nurses;
select nurse_id,first_name from nurses where shift='morning';
select blood_group,count(patient_id)as total from patient group by blood_group;
select doct_id,first_name,salary from doctors order by salary desc limit 3;
select appointment_date from appointments where appointment_date between;
select salary from doctors where salary >(select avg(salary) as totalavg from doctors);
select max(salary) from doctors where salary < (select max(salary) from doctors);
select p.patient_id,a.appointment_date from patient p 
left join appointments a on p.patient_id=a.patient_id
where a.appointment_id is null;
select * from  patient;
-- aggregate function
select count(patient_id) as totalcount from patient;
select count(doct_id)as totalcount from doctors;
select avg(salary)as total from doctors;
select* from rooms; 
select avg(daily_charge)as total from rooms;
select max(salary)as maximum from doctors;
select min(salary)as minimum from doctors;
select * from bills;
select max(paid_amount)as max from bills;
select * from lab_tests;
select min(cost)as min from lab_tests;
--  group by having
select dept_id,count(doct_id)as totalcount from doctors group by dept_id;
select status,count(appointment_id)as total from appointments group by status;
select gender,count(patient_id)as total from patient group by gender;
select * from admissions;
show tables;
select status ,count(admission_id) from admissions group by status;
select * from patient;
select shift,count(nurse_id)as total from nurses group by shift;
select payment_status,sum(total_amount) as total from bills group by payment_status;
select dept_id,avg(salary)as total from doctors group by dept_id;
select * from lab_tests;
select patient_id,sum(cost) from lab_tests group by patient_id;
select room_type ,count(room_number)as total from rooms group by room_type;
select dept_id ,avg(salary)as total from doctors group by dept_id having avg(salary)>110000;
select blood_group ,count(patient_id) from patient group by blood_group having count(patient_id)>5;
select dept_id ,count(doct_id)as total from doctors group by dept_id having count(doct_id)>2;
select p.patient_id,count(a.appointment_id)as total from patient p
inner join appointments a on a.patient_id=p.patient_id 
group by p.patient_id having count(a.appointment_id) >1;
select * from patient;
select  * from lab_tests;
select * from appointments;
select dept_id ,sum(cost) from lab_tests group by dept_id having sum(cost)> 5000;
select room_type ,avg(daily_charge) from rooms group by room_type having avg(daily_charge)> 1000;
select admit_date,count(admission_id) from admissions group by admit_date having count(admission_id) >2;
select * from admissions;
select doct_id ,count(prescription_id) from prescription group by doct_id having count(prescription_id)>1;
select * from admissions;
select * from  appointments;
select * from prescriptions;
select * from patient;
select * from appointments;
use hospital_management_system;
--  join query--
select p.first_name, p.last_name, p.patient_id, a.appointment_date
from patient p
inner join appointments a on a.patient_id = p.patient_id;
select d.first_name, d.last_name, dt.dept_name
from doctors d
inner join department dt on dt.dept_id = d.dept_id;
select p.first_name, p.patient_id, a.appointment_id
from patient p
left join appointments a on a.patient_id = p.patient_id
where a.appointment_id is null;
select d.dept_name, count(a.appointment_id) as total_appointments
from department d
inner join appointments a on a.dept_id = d.dept_id
group by d.dept_name;
select p.first_name, m.med_name, pr.dosage, pr.frequency
from patient p
inner join appointments a on a.patient_id = p.patient_id
inner join prescriptions pr on pr.appointment_id = a.appointment_id
inner join medications m on m.medication_id = pr.medication_id;
select a.first_name as doctor_1, b.first_name as doctor_2, a.dept_id
from doctors a
inner join doctors b on a.dept_id = b.dept_id
where a.doct_id < b.doct_id;
-- sub query--
select first_name, salary from doctors
where salary > (select avg(salary) from doctors);
select first_name, patient_id from patient
where patient_id in (select patient_id from admissions);
select dept_name from department where dept_id in (select dept_id from nurses
    group by dept_id having count(nurse_id) > 2);
    -- union and union all
select first_name, 'Doctor' as role from doctors union
select first_name, 'Nurse' as role from nurses;
select first_name, 'Morning Nurse' as category from nurses where shift = 'Morning'
union all
select first_name, 'Cardiology Doctor' as category from doctors
where dept_id = 1;
create view doctor_department as
select d.doct_id,d.first_name,d.last_name,d.specialization,d.salary,dt.dept_name from doctors d
inner join department dt on dt.dept_id = d.dept_id;
select * from doctor_department;
delimiter $$
create procedure get_patient_details(in p_id int)
begin
    select
        p.first_name, p.last_name,
        p.gender, p.blood_group, p.city,
        a.appointment_date, a.status as appointment_status,
        ad.diagnosis,
        b.total_amount, b.payment_status
    from patient p
    left join appointments a  on a.patient_id  = p.patient_id
    left join admissions ad   on ad.patient_id = p.patient_id
    left join bills b         on b.patient_id  = p.patient_id
    where p.patient_id = p_id;
end $$
delimiter ;
call get_patient_details(1);
select first_name,last_name salary,
row_number() over (order by salary desc) as row_num from doctors;
select first_name, salary,rank() over (order by salary desc) as salary_rank from doctors;
select first_name, salary,
dense_rank() over (order by salary desc) as salary_rank
from doctors;
select first_name, salary,rank() over (order by salary desc) as rank_value,
dense_rank() over (order by salary desc) as dense_rank_value
from doctors;
select p.first_name, b.total_amount,sum(b.total_amount) over (order by b.bill_id) as running_total
from bills b
inner join patient p on p.patient_id = b.patient_id;
select first_name, salary,lag(salary) over (order by salary desc) as previous_salary
from doctors;
select first_name, salary,lead(salary) over (order by salary desc) as next_salary
from doctors;
delimiter $$
create trigger check_doctor_salary
before update on doctors
for each row
begin
if new.salary < old.salary then
signal sqlstate '45000'
set message_text = 'Invalid : Doctor salary cannot be decreased';
end if;
end $$
delimiter ;
update doctors set salary = 50000 where doct_id = 1;
update doctors set salary = 130000 where doct_id = 1;




  






 