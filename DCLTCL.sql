START TRANSACTION;
use OrganLink;
INSERT INTO Donor (donor_id, name, age, gender, blood_group)
VALUES ('D102', 'John Does', 29, 'Male', 'A+');

UPDATE Hospital SET registration_status = 'Approved'
WHERE hospital_id = 'H001';

COMMIT;

START TRANSACTION;
DELETE FROM Recipient WHERE recipient_id = 'R100';
ROLLBACK;

GRANT SELECT, INSERT, UPDATE ON organlink_db.Donor TO 'root'@'localhost';