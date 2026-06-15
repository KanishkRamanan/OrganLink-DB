drop database organlink;
create database OrganLink;
use OrganLink;
CREATE TABLE Admin (
    admin_id VARCHAR(20) PRIMARY KEY,
    name VARCHAR(50),
    role VARCHAR(20),
    email VARCHAR(50),
    password VARCHAR(30),
    assigned_hospital_id VARCHAR(20)
);

CREATE TABLE Hospital (
    hospital_id VARCHAR(20) PRIMARY KEY,
    hospital_name VARCHAR(50),
    address VARCHAR(100),
    contact_number VARCHAR(15),
    email VARCHAR(50),
    registration_status VARCHAR(10),
    authorized_admin_id VARCHAR(20),
    FOREIGN KEY (authorized_admin_id) REFERENCES Admin(admin_id)
);

CREATE TABLE Donor (
    donor_id VARCHAR(20) PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    blood_group VARCHAR(5),
    organs_eligible VARCHAR(100),
    medical_history TEXT,
    consent_status VARCHAR(3),
    donor_status VARCHAR(10),
    date_of_registration DATE,
    hospital_id VARCHAR(20),
    admin_id VARCHAR(20),
    FOREIGN KEY (hospital_id) REFERENCES Hospital(hospital_id),
    FOREIGN KEY (admin_id) REFERENCES Admin(admin_id)
);

CREATE TABLE Recipient (
    recipient_id VARCHAR(20) PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    blood_group VARCHAR(5),
    required_organ VARCHAR(30),
    medical_urgency_level VARCHAR(10),
    hospital_id VARCHAR(20),
    contact_info VARCHAR(50),
    medical_history TEXT,
    registration_date DATE,
    admin_id VARCHAR(20),
    FOREIGN KEY (hospital_id) REFERENCES Hospital(hospital_id),
    FOREIGN KEY (admin_id) REFERENCES Admin(admin_id)
);

CREATE TABLE Organ (
    organ_id VARCHAR(20) PRIMARY KEY,
    donor_id VARCHAR(20),
    organ_type VARCHAR(30),
    availability_status VARCHAR(20),
    date_of_availability DATE,
    preservation_time_remaining VARCHAR(20),
    FOREIGN KEY (donor_id) REFERENCES Donor(donor_id)
);

CREATE TABLE Match_Log (
    match_id VARCHAR(20) PRIMARY KEY,
    donor_id VARCHAR(20),
    recipient_id VARCHAR(20),
    organ_id VARCHAR(20),
    match_date DATE,
    urgency_score INT,
    status VARCHAR(20),
    matched_by VARCHAR(20),
    FOREIGN KEY (donor_id) REFERENCES Donor(donor_id),
    FOREIGN KEY (recipient_id) REFERENCES Recipient(recipient_id),
    FOREIGN KEY (organ_id) REFERENCES Organ(organ_id)
); 

ALTER TABLE Admin
MODIFY name VARCHAR(100) NOT NULL;

ALTER TABLE Admin
ADD CONSTRAINT unique_admin_email UNIQUE (email);

ALTER TABLE Hospital
MODIFY hospital_name VARCHAR(100) NOT NULL;

ALTER TABLE Hospital
MODIFY address VARCHAR(200) NOT NULL;

ALTER TABLE Hospital
ADD CONSTRAINT unique_hospital_name UNIQUE (hospital_name);

ALTER TABLE Donor
MODIFY Name VARCHAR(100) NOT NULL;

ALTER TABLE Donor
ADD CONSTRAINT chk_donor_age CHECK (age >= 18);

ALTER TABLE Donor
ADD CONSTRAINT chk_donor_blood CHECK (blood_group IN ('A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-'));

ALTER TABLE Recipient
MODIFY Name VARCHAR(100) NOT NULL;

ALTER TABLE Recipient
ADD CONSTRAINT chk_recipient_age CHECK (age >= 0);

ALTER TABLE Recipient
ADD CONSTRAINT chk_recipient_blood CHECK (blood_group IN ('A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-'));

ALTER TABLE Recipient
MODIFY medical_urgency_level VARCHAR(20) DEFAULT 'Medium';