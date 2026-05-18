create database er_wise_db;

use er_wise_db;

create table patient(
patientID int primary key auto_increment,
FirstName varchar(20),
LastName varchar(20),
DataOfBirth datetime,
Gender enum('male', 'female'),
ContactInfo char(10)
);
drop table patient;
desc patient;
create table doctor(
DoctorID int primary key auto_increment,
FirstName varchar(20),
LastName varchar(20),
Speciality varchar(30),
Phone char(10),
Email varchar(50)
);

create table MedicalRecord(
RecordID  int primary key auto_increment,
patientID int,
Diagonosis varchar(100),
Treatment varchar(200),
RecordDate datetime,
Notes varchar(60)
);

alter table MedicalRecord add constraint fkPatient_to_MedicalReport
foreign key (patientID) references patient(patientID) on delete cascade;

create table Billing(
BillingID int primary key auto_increment,
PatientID int, 
Amount decimal(10,2),
BillingDate datetime,
status enum('paid', 'unpaid', 'pending')
);
 alter table Billing add constraint fkPatient_to_Billing foreign key (PatientID) 
references Patient(PatientID) ;
alter table Billing drop constraint fkPatient_to_Billing;
create table Prescription(
PrecriptionID int primary key auto_increment,
PatientID int,
DoctorID int,
Medication varchar(30),
Dosage varchar(40),
StartDate datetime,
EndDate datetime
);
 alter table Prescription add constraint fkPatient_to_Prescription foreign key (PatientID) 
references Patient(PatientID) ;
alter table Prescription add constraint fkDoctor_to_Prescription foreign key (DoctorID) 
references Doctor(DoctorID) ;

create table appointment (
    appointmentid int primary key auto_increment,
    patientid int,
    doctorid int,
    appointmentdate datetime,
    reason varchar(60),
    status enum('Scheduled','Completed','Cancelled')
);
alter table appointment add constraint fkPatient_to_appointment foreign key (PatientID) 
references Patient(PatientID) ;
alter table appointment add constraint fkDoctor_to_appointment foreign key (DoctorID) 
references Doctor(DoctorID) ;
desc appointment;
alter table appointment modify column status enum('Scheduled','Completed','Cancelled');
desc prescription;

insert into doctor (firstname, lastname, speciality, phone, email)
values ('raman', 'khatiwada', 'cardiology', '9812311222', 'khatiwada@hospital.com');

insert into patient (firstname, lastname, dataofbirth, gender, contactinfo)
values ('ram', 'sharma', '1990-05-10', 'male', '9811223344');
insert into billing (patientid, amount, billingdate, status)
values (last_insert_id(), 5000, now(), 'pending');

insert into patient (patientID, firstname, lastname, dataofbirth, gender, contactinfo)
values (101,'ram', 'sharma', '1990-05-10', 'male', '9811223344');

insert into medicalrecord (patientid, diagonosis, treatment, recorddate, notes)
values (101, 'Hypertension', 'Medication', now(), 'Follow-up required');

insert into doctor (firstname, lastname, speciality, phone, email)
values 
('raman', 'khatiwada', 'cardiology', '9812311222', 'khatiwada@hospital.com'),
('meera', 'adhikari', 'neurology', '9812333444', 'meera@hospital.com');

insert into appointment (patientid, doctorid, appointmentdate, reason, status)
values 
(101, 1, '2026-05-08 10:00:00', 'Routine Checkup', 'Scheduled'),
(101, 2, '2026-05-09 14:30:00', 'Blood Pressure Follow-up', 'Scheduled'),
(101, 1, '2026-05-10 09:00:00', 'Cardiology Consultation', 'Scheduled');
update appointment set status = 'Completed' 
where patientid = 101 and status = 'Scheduled';

update doctor set email = 'ramankhatiwada@hospital.com'
where doctorid = 1;
insert into prescription (patientid, doctorid, medication, dosage, startdate, enddate)
values 
(101, 1, 'Amlodipine', '5mg once daily', '2026-05-01', '2026-05-15'),
(1, 2, 'Losartan', '50mg once daily', '2026-05-01', '2026-05-20'),
(1, 1, 'Metformin', '500mg twice daily', '2026-05-02', '2026-05-30'),
(1, 2, 'Atorvastatin', '10mg once daily', '2026-05-03', '2026-05-25'),
(101, 1, 'Hydrochlorothiazide', '25mg once daily', '2026-05-04', '2026-05-10');

update prescription
set enddate = date_add(enddate, interval 30 day)
where precriptionid = 5;

delete from appointment
where status = 'Cancelled';

alter table patient
add column bloodgroup varchar(5);

alter table patient
change column contactinfo phone varchar(15);

alter table billing
modify column amount decimal(10,2) not null default 0;
desc billing;

select concat(p.firstname, ' ', p.lastname) as patient_name, 
concat(d.firstname, ' ', d.lastname) as doctor_name, a.appointmentdate
from appointment a
join patient p on a.patientid = p.patientid
join doctor d on a.doctorid = d.doctorid;

select concat(p.firstname, ' ', p.lastname) as patient_name,
b.amount
from patient p
left join billing b on p.patientid = b.patientid;

select pr.precriptionid,concat(p.firstname, ' ', p.lastname) as patient_name,
concat(d.firstname, ' ', d.lastname) as doctor_name,
pr.medication, pr.dosage, pr.startdate, pr.enddate
from prescription pr
join patient p on pr.patientid = p.patientid
join doctor d on pr.doctorid = d.doctorid;

select patientid, firstname, lastname, dataofbirth from patient
where dataofbirth between '1980-01-01' and '2000-12-31';

select doctorid, firstname, lastname, speciality, phone, email from doctor
where speciality in ('cardiology', 'neurology');

alter table patient rename column phone to Contractinfo;

insert into patient (firstname, lastname, dataofbirth, gender, contactinfo) values
('ram', 'sharma', '1990-05-10', 'male', '9811111111'),
('sita', 'rai', '1985-03-22', 'female', '9811111112'),
('hari', 'thapa', '1999-11-15', 'male', '9811111113'),
('meera', 'adhikari', '1992-07-08', 'female', '9811111114'),
('arjun', 'lama', '1988-01-19', 'male', '9811111115'),
('anjali', 'joshi', '1995-09-25', 'female', '9811111116'),
('sanjay', 'kc', '1983-12-12', 'male', '9811111117'),
('priya', 'koirala', '1997-04-30', 'female', '9811111118'),
('nabin', 'shrestha', '1989-06-14', 'male', '9811111119'),
('rekha', 'gautam', '1991-08-05', 'female', '9811111120');

insert into doctor (firstname, lastname, speciality, phone, email) values
('raman', 'khatiwada', 'cardiology', '9811223344', 'raman@hospital.com'),
('meera', 'adhikari', 'neurology', '9811223345', 'meera@hospital.com'),
('suresh', 'lama', 'orthopedics', '9811223346', 'suresh@hospital.com'),
('anjali', 'joshi', 'pediatrics', '9811223347', 'anjali@hospital.com'),
('deepak', 'giri', 'radiology', '9811223348', 'deepak@hospital.com'),
('sanjay', 'kc', 'dermatology', '9811223349', 'sanjay@hospital.com'),
('priya', 'koirala', 'gynecology', '9811223350', 'priya@hospital.com'),
('nabin', 'shrestha', 'psychiatry', '9811223351', 'nabin@hospital.com'),
('rekha', 'gautam', 'oncology', '9811223352', 'rekha@hospital.com'),
('hari', 'thapa', 'general medicine', '9811223353', 'hari@hospital.com');

insert into billing (patientid, amount, billingdate, status) values
(1, 5000.00, '2026-05-01', 'pending'),
(2, 3000.00, '2026-05-02', 'paid'),
(3, 7000.00, '2026-05-03', 'unpaid'),
(4, 2500.00, '2026-05-04', 'paid'),
(5, 8000.00, '2026-05-05', 'pending'),
(6, 1500.00, '2026-05-06', 'paid'),
(7, 4000.00, '2026-05-07', 'unpaid'),
(8, 6000.00, '2026-05-08', 'pending'),
(9, 9000.00, '2026-05-09', 'paid'),
(10, 2000.00, '2026-05-10', 'unpaid');

insert into prescription (patientid, doctorid, medication, dosage, startdate, enddate) values
(1, 1, 'amlodipine', '5mg daily', '2026-05-01', '2026-05-15'),
(2, 2, 'sumatriptan', '50mg as needed', '2026-05-02', '2026-05-12'),
(3, 3, 'ibuprofen', '400mg twice daily', '2026-05-03', '2026-05-13'),
(4, 4, 'salbutamol', '2 puffs daily', '2026-05-04', '2026-05-14'),
(5, 5, 'metformin', '500mg twice daily', '2026-05-05', '2026-05-20'),
(6, 6, 'oseltamivir', '75mg twice daily', '2026-05-06', '2026-05-16'),
(7, 7, 'hydrocortisone cream', 'apply twice daily', '2026-05-07', '2026-05-17'),
(8, 8, 'sertraline', '50mg daily', '2026-05-08', '2026-05-18'),
(9, 9, 'tamoxifen', '20mg daily', '2026-05-09', '2026-05-19'),
(10, 10, 'paracetamol', '500mg every 6 hours', '2026-05-10', '2026-05-15');

insert into appointment (patientid, doctorid, appointmentdate, reason, status) values
(1, 1, '2026-05-11 10:00:00', 'routine checkup', 'scheduled'),
(2, 2, '2026-05-11 11:00:00', 'headache follow-up', 'scheduled'),
(3, 3, '2026-05-11 12:00:00', 'fracture review', 'completed'),
(4, 4, '2026-05-11 13:00:00', 'asthma monitoring', 'scheduled'),
(5, 5, '2026-05-11 14:00:00', 'diabetes consultation', 'scheduled'),
(6, 6, '2026-05-11 15:00:00', 'flu symptoms', 'cancelled'),
(7, 7, '2026-05-11 16:00:00', 'skin rash check', 'scheduled'),
(8, 8, '2026-05-11 17:00:00', 'anxiety counseling', 'scheduled'),
(9, 9, '2026-05-11 18:00:00', 'cancer screening', 'scheduled'),
(10, 10, '2026-05 -11 19:00:00', 'fever check', 'completed');

-- concat_ws 
select p.patientid, concat(p.firstname, ' ', p.lastname) as patient_name, sum(b.amount) as total_amount
from patient p
left join billing b on p.patientid = b.patientid
group by p.patientid, p.firstname, p.lastname;

select concat_ws(' ', d.FirstName, d.LastName) as doctor_name, count(*) as total_employment_for_doctor
from appointment a 
left join doctor d on d.doctorid = a.doctorid
group by doctor_name;

select max(amount) as max_amount, min(amount) as min_amount from billing;

select concat_ws(' ', d.FirstName, d.LastName) as doctor_name, count(*) as Prescription_number
from Prescription p 
left join doctor d on d.doctorid = p.doctorid
group by doctor_name
having Prescription_number >=2;

select concat_ws(' ', p.FirstName, .LastName) as full_name, concat_ws(' ', d.FirstName, d.LastName) as full_name
from appointments a
left join patient p on p.patientid = a.patientid
left join doctor d on d.patientid = a.patientid ;

select concat_ws(' ', p.firstname, p.lastname) as patient_full_name,
concat_ws(' ', d.firstname, d.lastname) as doctor_full_name,
a.appointmentdate,
a.reason,
a.status
from appointment a
left join patient p on p.patientid = a.patientid
left join doctor d on d.doctorid = a.doctorid;

select pre.medication, concat_ws(' ', p.firstname, p.lastname) as patient_full_name,
concat_ws(' ', d.firstname, d.lastname) as doctor_full_name
from Prescription pre
left join patient p on p.patientid = pre.patientid
left join doctor d on d.doctorid = pre.doctorid;

select concat_ws(' ', p.firstname, p.lastname) as patient_full_name,
b.BillingID, b.Amount, b.BillingDate, b.status
from patient p
left join Billing b on p.patientid = b.PatientID;

select concat_ws(' ', d.firstname, d.lastname) as doctor_full_name,
a.appointmentdate, a.reason, a.status
from doctor d
join appointment a on a.doctorid = d.doctorid;

select  concat_ws(' ', p.firstname, p.lastname) as patient_full_name,
sum(b.amount) as total_amount
from patient p
left join billing b on p.patientid = b.patientid
group by p.patientid, p.firstname, p.lastname;

select appointmentdate, reason, status, p.gender, p.ContactInfo
from appointment a
join patient p on a.patientid = p.patientid;

select a.appointmentid, concat_ws(' ', p.firstname, p.lastname) as patient_full_name,
concat_ws(' ', d.firstname, d.lastname) as doctor_full_name, 
a.appointmentdate, a.reason, a.status
from appointment a 
left join patient p on p.patientid = a.patientid
left join doctor d on d.doctorid = a.doctorid
where a.status = 'Scheduled' and a.appointmentdate > '2026-01-01';

select * from patient where firstname like "a%";

select * from billing where amount between 500 and 2000;

select * from prescription where medication in ('Paracetamol', 'Ibuprofen','Amoxicillin');

select * from medicalrecord where treatment = "surgery" or notes is not null;

alter table patient
add column bloodgroup varchar(5);

alter table doctor modify column Phone varchar(20);

select * from patient;
select * from doctor;
select * from MedicalRecord;
select * from Billing;
select * from Prescription;
select * from appointment;

drop database er_wise_db;