USE OrganLink;
INSERT INTO Donor
(donor_id, name, age, gender, blood_group, organs_eligible, medical_history, consent_status, donor_status, date_of_registration)
VALUES
(1, 'Rahul Sharma', 28, 'Male', 'A+', 'Kidney, Liver', 'No major issues', 'Yes', 'Alive', '2025-01-12'),
(2, 'Priya Verma', 35, 'Female', 'O-', 'Heart, Kidney', 'Diabetes', 'Yes', 'Alive', '2025-02-08'),
(3, 'Amit Singh', 45, 'Male', 'B+', 'Liver', 'Hypertension', 'Yes', 'Deceased', '2025-03-14'),
(4, 'Neha Gupta', 30, 'Female', 'AB+', 'Kidney', 'Healthy', 'Yes', 'Alive', '2025-04-10'),
(5, 'Arjun Reddy', 40, 'Male', 'O+', 'Heart, Liver', 'Asthma', 'No', 'Alive', '2025-05-20');

INSERT INTO Recipient VALUES
(1, 'Suresh Kumar', 50, 'Male', 'A+', 'Kidney', 'High', 1, '9876543210', 'Kidney failure', '2025-02-01', 1),
(2, 'Anita Das', 38, 'Female', 'O-', 'Heart', 'Medium', 2, '9123456780', 'Heart issues', '2025-03-12', 2),
(3, 'Rajiv Mehta', 60, 'Male', 'B+', 'Liver', 'High', 1, '9988776655', 'Liver cirrhosis', '2025-04-15', 1),
(4, 'Pooja Nair', 25, 'Female', 'AB+', 'Kidney', 'Low', 3, '8877665544', 'Healthy otherwise', '2025-05-10', 3),
(5, 'Vikram Joshi', 42, 'Male', 'O+', 'Heart', 'High', 2, '7766554433', 'Cardiac arrest history', '2025-06-08', 2);

INSERT INTO Organ VALUES
(1, 1, 'Kidney', 'Available', '2025-03-01', '12 hours'),
(2, 2, 'Heart', 'Reserved', '2025-04-01', '6 hours'),
(3, 3, 'Liver', 'Transplanted', '2025-04-15', '0 hours'),
(4, 4, 'Kidney', 'Available', '2025-05-10', '18 hours'),
(5, 5, 'Liver', 'Available', '2025-06-05', '10 hours');

INSERT INTO Hospital VALUES
(1, 'AIIMS Delhi', 'New Delhi', '011-26588500', 'info@aiims.in', 'Verified', 1),
(2, 'Apollo Hospitals', 'Chennai', '044-28293333', 'contact@apollo.in', 'Verified', 2),
(3, 'Fortis Hospital', 'Mumbai', '022-67676767', 'support@fortis.in', 'Pending', 3),
(4, 'CMC Vellore', 'Vellore', '0416-2281000', 'info@cmc.in', 'Verified', 1),
(5, 'Narayana Health', 'Bangalore', '080-71234567', 'help@nh.in', 'Verified', 2);

INSERT INTO Admin VALUES
(1, 'Ravi Kumar', 'System Admin', 'ravi@admin.com', 'pass123', 1),
(2, 'Sneha Iyer', 'Hospital Admin', 'sneha@apollo.com', 'apollo456', 2),
(3, 'Mohit Jain', 'Legal Officer', 'mohit@fortis.com', 'legal789', 3),
(4, 'Anjali Rao', 'Hospital Admin', 'anjali@cmc.com', 'cmc2025', 4),
(5, 'Arun Patel', 'System Admin', 'arun@system.com', 'root321', 5);

INSERT INTO Match_Log VALUES
(1, 1, 1, 1, '2025-03-05', 8, 'Completed', 'System'),
(2, 2, 2, 2, '2025-04-03', 6, 'Pending', 'Admin'),
(3, 3, 3, 3, '2025-04-18', 9, 'Accepted', 'System'),
(4, 4, 4, 4, '2025-05-15', 4, 'Pending', 'Hospital'),
(5, 5, 5, 5, '2025-06-10', 10, 'Completed', 'System');