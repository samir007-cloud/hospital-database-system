drop database case_study2;

create database case_study2;
use case_study2;


CREATE TABLE Physician (
EmployeeID int PRIMARY KEY auto_increment ,
pName varchar(50) NOT NULL,
Positions varchar (50) not NULL,
SSN INT NOT NULL
); 
select * from physician;  

INSERT INTO Physician VALUES(1,'John Dorian','Staff Internist',111111111),  
(2,'Elliot Reid','Attending Physician',222222222),  
(3,'Christopher Turk','Surgical Attending Physician',333333333),  
(4,'Percival Cox','Senior Attending Physician',444444444),  
(5,'Bob Kelso','Head Chief of Medicine',555555555),  
(6,'Todd Quinlan','Surgical Attending Physician',666666666),  
(7,'John Wen','Surgical Attending Physician',777777777),  
(8,'Keith Dudemeister','MD Resident',888888888),  
(9,'Molly Clock','Attending Psychiatrist',999999999);

CREATE TABLE Department (
DepartmentID int primary key auto_increment, 
dName varchar (50) NOT NULL, 
Head int,  
constraint foreign key(Head) references physician(EmployeeID)
);  




select * from department;
INSERT INTO Department(dName,Head) VALUES('General Medicine',4),
('Surgery',7),  
('Psychiatry',9); 

 





CREATE TABLE Affiliated_With (
Physician int,
foreign key (physician) REFERENCES  Physician(EmployeeID), 
Department int,  
foreign key (department) REFERENCES  Department(DepartmentID),  
PrimaryAffiliation BOOLEAN NOT NULL
);

select *from Affiliated_with;



INSERT INTO Affiliated_with VALUES(1,1,true),  
(2,1,false),  
(3,1,true),  
(3,2,false),  
(4,1,true),  
(5,1,false),  
(6,2,true),  
(7,1,true),  
(7,2,true),  
(8,1,false),  
(9,3,false);

drop table procedures;

CREATE TABLE Procedures (  
pCode int PRIMARY key auto_increment, 
 prName varchar (30),  
Cost bigint 
); 
select * from procedures;
alter table procedures auto_increment= 101100;

INSERT INTO Procedures (prname,cost) VALUES('Reverse Rhinopodoplasty',15000); 

INSERT INTO Procedures (prname,cost) VALUES('Obtuse Pyloric Recombobulation',37500);  
INSERT INTO Procedures (prname,cost) VALUES('Folded Demiophtalmectomy',45000);
INSERT INTO Procedures (prname,cost) VALUES('Complete Walletectomy',100000);
INSERT INTO Procedures (prname,cost) VALUES('Obfuscated Dermogastrotomy',48990);  
INSERT INTO Procedures (prname,cost) VALUES('Reversible Pancreomyoplasty',56000);  
INSERT INTO Procedures (prname,cost) VALUES('Follicular Demiectomy',25000);  

CREATE TABLE Trained_In ( 
Physician int,  
Treatment int,    
CertificationDate DATETIME,  
CertificationExpires DATETIME,
foreign key (treatment) REFERENCES Procedures(pCode),
primary key (physician,treatment)
);

drop table trained_in;

alter table trained_in add constraint foreign key(physician) references Physician(employeeID);

INSERT INTO Trained_In VALUES(3,1,'2008-01-01','2008-12-31'); 
INSERT INTO Trained_In VALUES(3,2,'2008-01-01','2008-12-31');  
INSERT INTO Trained_In VALUES(3,5,'2008-01-01','2008-12-31');  
INSERT INTO Trained_In VALUES(3,6,'2008-01-01','2008-12-31');  
INSERT INTO Trained_In VALUES(3,7,'2008-01-01','2008-12-31');  
INSERT INTO Trained_In VALUES(6,2,'2008-01-01','2008-12-31');  
INSERT INTO Trained_In VALUES(6,5,'2007-01-01','2007-12-31');  
INSERT INTO Trained_In VALUES(6,6,'2008-01-01','2008-12-31');  
INSERT INTO Trained_In VALUES(7,1,'2008-01-01','2008-12-31');  
INSERT INTO Trained_In VALUES(7,2,'2008-01-01','2008-12-31');
INSERT INTO Trained_In VALUES(7,3,'2008-01-01','2008-12-31');  
INSERT INTO Trained_In VALUES(7,4,'2008-01-01','2008-12-31');  
INSERT INTO Trained_In VALUES(7,5,'2008-01-01','2008-12-31');  
INSERT INTO Trained_In VALUES(7,6,'2008-01-01','2008-12-31');  
INSERT INTO Trained_In VALUES(7,7,'2008-01-01','2008-12-31');

CREATE TABLE Patient ( 
SSN int PRIMARY key,
paNames varchar (50) NOT NULL,
Address varchar (100) NOT NULL,  
Phone varchar (13) unique key ,  
InsuranceID int unique key auto_increment,
PCP INTEGER NOT NULL,  
foreign key (pcp) REFERENCES Physician(employeeID)  
); 


select * from patient;
INSERT INTO Patient VALUES(100000001,'John Smith','42 Foobar Lane','555-0256',68476213,1),  
(100000002,'Grace Ritchie','37 Snafu Drive','555-0512',36546321,2),  
(100000003,'Random J. Patient','101 Omgbbq Street','555-1204',65465421,2),  
(100000004,'Dennis Doe','1100 Foobaz Avenue','555-2048',68421879,3);  

CREATE TABLE Nurse (  
EmployeeID INTEGER PRIMARY KEY NOT NULL,  
Name varchar(50) NOT NULL,  
Position varchar (50) NOT NULL,  
Registered BOOLEAN NOT NULL,  
SSN INTEGER NOT NULL  
);  
select * from nurse;
INSERT INTO Nurse VALUES(101,'Carla Espinosa','Head Nurse',1,111111110);  
INSERT INTO Nurse VALUES(102,'Laverne Roberts','Nurse',1,222222220);  
INSERT INTO Nurse VALUES(103,'Paul Flowers','Nurse',0,333333330);  

CREATE TABLE Appointment (  
AppointmentID int PRIMARY KEY NOT NULL,  
Patient INTEGER NOT NULL,
PrepNurse INTEGER,  
Physician INTEGER NOT NULL,
foreign key (patient) REFERENCES Patient(ssn), 
foreign key (prepnurse) REFERENCES Nurse(EmployeeID),  
foreign key (physician) REFERENCES Physician(EmployeeID),  
aStart DATETIME NOT NULL,
aEnd DATETIME NOT NULL,  
ExaminationRoom varchar(50) NOT NULL  
);
select * from appointment;
INSERT INTO Appointment VALUES(13216584,100000001,101,1,'2008-04-24 10:00','2008-04-24 11:00','A');  
INSERT INTO Appointment VALUES(26548913,100000002,101,2,'2008-04-24 10:00','2008-04-24 11:00','B');  
INSERT INTO Appointment VALUES(36549879,100000001,102,1,'2008-04-25 10:00','2008-04-25 11:00','A');  
INSERT INTO Appointment VALUES(46846589,100000004,103,4,'2008-04-25 10:00','2008-04-25 11:00','B');  
INSERT INTO Appointment VALUES(59871321,100000004,NULL,4,'2008-04-26 10:00','2008-04-26 11:00','C');  
INSERT INTO Appointment VALUES(69879231,100000003,103,2,'2008-04-26 11:00','2008-04-26 12:00','C'); 
INSERT INTO Appointment VALUES(76983231,100000001,NULL,3,'2008-04-26 12:00','2008-04-26 13:00','C');  
INSERT INTO Appointment VALUES(86213939,100000004,102,9,'2008-04-27 10:00','2008-04-21 11:00','A');
INSERT INTO Appointment VALUES  (93216548,100000002,101,2,'2008-04-27 10:00','2008-04-27 11:00','B');  

CREATE TABLE Medication ( 
mCode int PRIMARY KEY NOT NULL, 
mName varchar (50) NOT NULL,  
Brand varchar (50)NOT NULL,  
mDescription varchar(50) NOT NULL  
);  
select * from medication;
INSERT INTO Medication VALUES(1,'Procrastin-X','X','N/A');  
INSERT INTO Medication VALUES(2,'Thesisin','Foo Labs','N/A');  
INSERT INTO Medication VALUES(3,'Awakin','Bar Laboratories','N/A');  
INSERT INTO Medication VALUES(4,'Crescavitin','Baz Industries','N/A'); 
INSERT INTO Medication VALUES(5,'Melioraurin','Snafu Pharmaceuticals','N/A');  

CREATE TABLE Prescribes (  
Physician int,
Patient int,
Medication int,
pDate DATETIME,
Appointment INTEGER,
foreign key (physician) REFERENCES  Physician(EmployeeID),
foreign key (Patient) REFERENCES Patient(SSN),
foreign key (Medication) REFERENCES Medication(mCode),  
foreign key (appointment) REFERENCES Appointment(AppointmentID),  
Dose varchar (50) NOT NULL,  
PRIMARY KEY(Physician, Patient, Medication,pDate)  
); 
select * from prescribes;
INSERT INTO Prescribes VALUES(1,100000001,1,'2008-04-24 10:47',13216584,'5'); 
INSERT INTO Prescribes VALUES(9,100000004,2,'2008-04-27 10:53',86213939,'10');  
INSERT INTO Prescribes VALUES(9,100000004,2,'2008-04-30 16:53',NULL,'5');  
 

CREATE TABLE Blocks (  
Floor INTEGER NOT NULL, 
bCode INTEGER NOT NULL,  
PRIMARY KEY(Floor, bCode)  
);


select * from blocks;
INSERT INTO Blocks VALUES(1,1);  
INSERT INTO Blocks VALUES(1,2);  
INSERT INTO Blocks VALUES(1,3);  
INSERT INTO Blocks VALUES(2,1);  
INSERT INTO Blocks VALUES(2,2);  
INSERT INTO Blocks VALUES(2,3);  
INSERT INTO Blocks VALUES(3,1);  
INSERT INTO Blocks VALUES(3,2);  
INSERT INTO Blocks VALUES(3,3);  
INSERT INTO Blocks VALUES(4,1);  
INSERT INTO Blocks VALUES(4,3);

CREATE TABLE Room ( 
rNumber int NOT NULL,
rType varchar(50) NOT NULL,
BlockFloor INTEGER NOT NULL, 
BlockCode INTEGER NOT NULL,  
Unavailable BOOLEAN NOT NULL
);  

select * from room;

alter table room add constraint foreign key(blockfloor) references Blocks(floor);

INSERT INTO Room VALUES(101,'Single',1,1,0),  
(102,'Single',1,1,0),  
(103,'Single',1,1,0),  
(111,'Single',1,2,0),  
(112,'Single',1,2,1),  
(113,'Single',1,2,0),  
(121,'Single',1,3,0),  
(122,'Single',1,3,0),  
(123,'Single',1,3,0),  
(201,'Single',2,1,1),  
(202,'Single',2,1,0),  
(203,'Single',2,1,0),  
(211,'Single',2,2,0),  
(212,'Single',2,2,0),  
(213,'Single',2,2,1),  
(221,'Single',2,3,0),  
(222,'Single',2,3,0),  
(223,'Single',2,3,0),  
(301,'Single',3,1,0),  
(302,'Single',3,1,1),  
(303,'Single',3,1,0),  
(311,'Single',3,2,0),  
(312,'Single',3,2,0),  
(313,'Single',3,2,0),  
(321,'Single',3,3,1),  
(322,'Single',3,3,0),
(323,'Single',3,3,0),  
(401,'Single',4,1,0),  
(402,'Single',4,1,1),  
(403,'Single',4,1,0),  
(411,'Single',4,2,0),  
(412,'Single',4,2,0),  
(413,'Single',4,2,0),  
(421,'Single',4,3,1),  
(422,'Single',4,3,0),  
(423,'Single',4,3,0); 
  
CREATE TABLE On_Call (  
Nurse INTEGER NOT NULL,    
BlockFloor INTEGER NOT NULL, 
BlockCode INTEGER NOT NULL,  
oStart DATETIME NOT NULL,
oEnd DATETIME NOT NULL,
foreign key (nurse) REFERENCES Nurse(EmployeeID),  
PRIMARY KEY(Nurse, BlockFloor, BlockCode, oStart,oEnd),  
FOREIGN KEY(BlockFloor, BlockCode) 
REFERENCES Blocks(floor,bcode)  
);
select *FROM on_call;
  
INSERT INTO On_Call VALUES(101,1,1,'2008-11-04 11:00','2008-11-04 19:00'),  
(101,1,2,'2008-11-04 11:00','2008-11-04 19:00'),  
(102,1,3,'2008-11-04 11:00','2008-11-04 19:00'),  
(103,1,1,'2008-11-04 19:00','2008-11-05 03:00'),  
(103,1,2,'2008-11-04 19:00','2008-11-05 03:00'),
(103,1,3,'2008-11-04 19:00','2008-11-05 03:00');  
CREATE TABLE Stay (  
StayID INTEGER PRIMARY KEY NOT NULL,
Patient INTEGER NOT NULL,  
Room INTEGER NOT NULL,  
sStart DATETIME NOT NULL,  
sEnd DATETIME NOT NULL, 
foreign key (patient) REFERENCES Patient(SSN)
);
select * from stay;
INSERT INTO Stay VALUES(3215,100000001,111,'2008-05-01','2008-05-04'),  
(3216,100000003,123,'2008-05-03','2008-05-14'),
(3217,100000004,112,'2008-05-02','2008-05-03');  

CREATE TABLE Undergoes (  
Patient INTEGER NOT NULL,  
Procedures INTEGER NOT NULL,  
Stay INTEGER NOT NULL,  
uDate DATETIME NOT NULL,
Physician INTEGER NOT NULL,
AssistingNurse INTEGER,
foreign key (patient) REFERENCES Patient(SSN),
foreign key (procedures) REFERENCES Procedures(pCode), 
foreign key (stay) REFERENCES Stay(StayID),
foreign key (physician) REFERENCES Physician(EmployeeID), 
foreign key (assistingnurse) REFERENCES Nurse(EmployeeID),  
PRIMARY KEY(Patient, Procedures, Stay,uDate)  
); 
select *from Undergoes;
INSERT INTO Undergoes VALUES(100000001,6,3215,'2008-05-02',3,101),  
(100000001,2,3215,'2008-05-03',7,101),  
(100000004,1,3217,'2008-05-07',3,102),  
(100000004,5,3217,'2008-05-09',6,NULL),  
(100000001,7,3217,'2008-05-10',7,101),  (100000004,4,3217,'2008-05-13',3,103);  


  

-- From the following table, write a SQL query to find out which nurses have not yet been registered. Return all the fields of nurse table.
select * from nurse where registered = true;

--  From the following table, write a SQL query to identify the nurses in charge of each department. Return nursename as "name", Position as "Position".
SELECT * FROM Nurse WHERE Position LIKE '%Head Nurse%';
--  From the following tables, write a SQL query to identify the physicians who are the department heads. Return Department name as "Department" and Physician name as "Physician".
SELECT * FROM Physician WHERE positions LIKE '%Surgical Attending Physician%';
SELECT * FROM Physician WHERE positions LIKE '%Staff Internist%'; 
SELECT * FROM Physician WHERE positions LIKE 'Attending Physician';
SELECT * FROM Physician WHERE positions LIKE 'Senior Attending Physician';

-- 4. From the following table, write a SQL query to count the number of patients who scheduled an appointment with at least one physician. Return count as "Numberof patients taken at least one appointment".

select distinct(patient) from appointment;

select * from appointment;
select a.physician, count(distinct(patient)) from appointment a join physician p on a.physician = p.employeeid group by a.physician having count(distinct(patient)<=1);

select a.appointmentID, a.patient, p.pname from appointment a inner join physician p on p.employeeid = a.physician ;


-- 5. From the following table, write a SQL query to locate the floor and block where room number 212 is located. Return block floor as "Floor" and block code as "Block". From the following table, write a SQL query to count the number available rooms. Return count as "Number of available rooms".

select * from room where rNumber=212;

-- 6. From the following table, write a SQL query to count the number of unavailablerooms. Return count as "Number of unavailable rooms".
select Unavailable,count(rnumber) from room group by Unavailable having Unavailable=true;

select * from room where Unavailable=true;

-- 7. From the following tables, write a SQL query to identify the physician and the department with which he or she is affiliated. Return Physician name as "Physician", and department name as "Department".
select p.pName as physician ,p.Positions,d.DepartmentID,d.dName as department  from department d join physician p on p.EmployeeID =d.Head;
-- From the following tables, write a SQL query to find those physicians who have received special training. Return Physician name as "Physician", treatmentprocedure name as "Treatment".
select p.pName as physician ,p.Positions,u.Procedures as Treatment from Undergoes u inner join physician p on p.EmployeeID=u.physician inner join Procedures p1 on p1.pCode=u.procedures;

select * from trained_in;

select * from trained_in t join physician p on
p.employeeid = t.physician;


-- From the following tables, write a SQL query to find those physicians who are yet to be affiliated. Return Physician name as "Physician", Position, and department as "Department
select p.pName as physician,p.Positions as position, d.dName as department from department d join physician p on p.EmployeeID=d.head;
-- From the following tables, write a SQL query to identify physicians who are not specialists. Return Physician name as "Physician", position as "Designation".
select p.pname as physician, p.Positions as Designation from physician p join Trained_In t on p.employeeid=t.physician where p.employeeid = t.physician;
select * from physician p left join trained_in t on p.employeeid = t.physician where t.physician is null;

-- From the following tables, write a SQL query to find the patients with their physicians by whom they received preliminary treatment. Return Patient name as "Patient", address as "Address" and Physician name as "Physician".
select  p1.paNames as Patient,p1.Address as Address,p.pname as physician,p.Positions from Patient p1 inner join physician p on p.employeeid=p1.pcp;

--  From the following tables, write a SQL query to identify the patients and the number of physicians with whom they have scheduled appointments. Return Patient name as "Patient", number of Physicians as "Appointment for No. of Physicians".
select a.AppointmentID,a.patient as Patient, p.employeeid as Appointment_for_no_of_appoinment from Appointment a inner join physician p on p.EmployeeID=a.Physician;

-- From the following tables, write a SQL query to count the number of unique patients who have been scheduled for examination room 'C'. Return unique patients as "No. of patients got appointment for room C".
select count(patient) from Appointment  where ExaminationRoom ='c';

-- From the following tables, write a SQL query to find the names of the patients and the room number where they need to be treated. Return patient name as "Patient", examination room as "Room No.", and starting date time as  "Date and Time of appointment".
select a.patient as Patient,p.paNames,a.ExaminationRoom as Room_no,a.aStart as Date_and_Time_of_appointment from appointment a inner join patient p on p.ssn=a.patient;
   
-- From the following tables, write a SQL query to identify the nurses and the room in which they will assist the physicians. Return Nurse Name as "Name of the Nurse" and examination room as "Room No.".
select n.Name as Name_of_the_Nurse,p.pName,a.ExaminationRoom as Room_No from  appointment a inner join Nurse n on n.EmployeeID=a.PrepNurse inner join physician p on p.employeeid=a.physician;

-- From the following tables, write a SQL query to locate the patients who attended the appointment on the 25th of April at 10 a.m. Return Name of the patient, Name of the Nurse assisting the physician, Physician Name as "Name of the physician", examination room as "Room No.", schedule date and approximate time to meet the physician.
select p1.paNames,p.pName as Name_of_the_physician,a.aStart,a.ExaminationRoom as Room_no from appointment a inner join physician p on p.EmployeeID=a.physician inner join patient p1 on p1.SSN=a.patient where astart='2008-04-25 10:00:00';

-- From the following tables, write a SQL query to identify those patients and their physicians who do not require any nursing assistance. Return Name of the patient as "Name of the patient", Name of the Physician as "Name of the physician" and examination room as "Room No.".
select p.paNames as name_of_the_patient,p1.pname as Name_of_the_physician,a.PrepNurse,a.ExaminationRoom as Room_No from appointment a inner join patient p on p.ssn=a.patient inner join physician p1 on p1.employeeid=a.physician where PrepNurse is null; 
use case_study2;


-- From the following tables, write a SQL query to locate the patients' treating physicians and medications. Return Patient name as "Patient", Physician name as "Physician", Medication name as "Medication".
select p.paNames as patient,p1.pname as physician,m.mName as Medication from prescribes pr join patient p on p.ssn=pr.patient join physician p1 on p1.employeeid=pr.physician inner join medication m on m.mcode=pr.medication ;


-- From the following tables, write a SQL query to identify patients who have made an advanced appointment. Return Patient name as "Patient", Physician name as "Physician" and Medication name as "Medication".
select pr.appointment,p.panames as patient,p1.pname as physician,m.mname as medication  from prescribes pr join patient p on p.ssn=pr.patient join medication m on pr.medication = m.mcode join physician p1 on p1.employeeid=pr.physician where appointment is not null ;


-- From the following tables, write a SQL query to find those patients who did not schedule an appointment. Return Patient name as "Patient", Physician name as "Physician" and Medication name as "Medication".
select pr.appointment,p.panames as patient,p1.pname as physician,m.mname as medication  from prescribes pr join patient p on p.ssn=pr.patient join medication m on pr.medication = m.mcode join physician p1 on p1.employeeid=pr.physician where appointment is null ;

-- From the following table, write a SQL query to count the number of available rooms in each block. Sort the result-set on ID of the block. Return ID of the block as "Block", count number of available rooms as "Number of available rooms".
select unavailable,count(rnumber) from room group by unavailable;

select * from room;

select blockcode, count(rnumber) from room where unavailable=false group by blockcode;


select blockcode, count(rnumber) from room where unavailable=false group by blockcode;

-- From the following table, write a SQL query to count the number of available rooms in each floor. Sort the result-set on block floor. Return floor ID as "Floor" and count the number of available rooms as "Number of available rooms".
select blockfloor, count(rnumber) from room where unavailable=false group by blockfloor;

-- From the following table, write a SQL query to count the number of available rooms for each floor in each block. Sort the result-set on floor ID, ID of the block. Return the floor ID as "Floor", ID of the block as "Block", and number of available rooms as "Number of available rooms".
select blockfloor as block,count(rnumber)as Number_of_available_rooms from room where unavailable=false group by blockfloor;

select r.blockfloor AS Floor ,r.blockcode AS  Block ,COUNT(r.rnumber) AS Number_of_available_rooms FROM room r WHERE r.unavailable = FALSE
GROUP BY r.blockfloor, r.blockcode ORDER BY r.blockfloor, r.blockcode;


-- From the following tables, write a SQL query to count the number of rooms that are unavailable in each block and on each floor. Sort the result-set on block floor, block code. Return the floor ID as "Floor", block ID as "Block", and number of unavailable as "Number of unavailabl rooms".
select Blockfloor,count(rnumber) from room  where  Unavailable='true'  group by Blockfloor;

-- From the following tables, write a SQL query to find the floor where the maximum number of rooms are available. Return floor ID as "Floor", count "Number of available rooms".

select Blockcode,max(rnumber) from room where  Unavailable='true'  group by Blockcode;

 -- From the following tables, write a SQL query to locate the floor with the minimum number of available rooms. Return floor ID as "Floor", Number of available rooms
select Blockfloor,min(rnumber) from room where  Unavailable='true'  group by Blockfloor;

--  From the following tables, write a SQL query to find the name of the patients, their block, floor, and room number where they admitted.
select p.panames,r.BlockFloor,r.blockcode,r.rnumber,r.rtype from stay s join patient p on p.ssn = s.patient join room r on r.rnumber=s.room; 

-- From the following tables, write a SQL query to locate the nurses and the block where they are scheduled to attend the on-call patients.Return Nurse Name as "Nurse", Block code as "Block
select  distinct n.Name as nurse, o.blockcode as block from On_Call o join nurse n on n.EmployeeID=o.nurse join room r on r.blockcode=o.blockcode ;

 -- From the following tables, write a SQL query to get
-- a) name of the patient,
-- b) name of the physician who is treating him or her,
-- c) name of the nurse who is attending him or her,
-- d) which treatement is going on to the patient,
-- e) the date of release,
-- f) in which room the patient has admitted and which floor and block the room

-- patient, undergoes, procedure, stay, room, nurse, physcian 

select p.panames,u.physician,n.name,u.udate,u.Procedures,r.rnumber,r.blockfloor,r.blockcode from undergoes u 
join patient p on p.ssn = u.patient
join nurse n on n.employeeid=u.assistingnurse
join stay s on u.stay = s.stayid
join room r on r.rnumber = s.room
; 
-- From the following tables, write a SQL query to find all physicians who have performed a medical procedure but are not certified to do so. Return Physician name as "Physician".
select p.employeeid,p.pname,t.Treatment,t.CertificationDate ,t.CertificationExpires  from physician p   join trained_in t on t.physician=p.employeeid where physician = null;



select * from physician p left join trained_in t1 on p.employeeid = t1.physician 
join procedures p1 on p.employeeid = p1.physician
where t1.physician is null;



select * from physician p left join trained_in t on p.employeeid = t.physician where t.physician is null;

-- From the following tables, write a SQL query to find all physicians, their procedures, the date when the procedure was performed, and the name of the patient on whom the procedure was performed, but the physicians are not certified to perform that rocedure. Return Physician Name as "Physician", ProcedureName as "Procedure", date, and Patient. Name as "Patient".
SELECT p.pname AS  Physician ,pr.prname AS Procedures ,u.udate AS Date,pa.panames AS Patient FROM Physician p  right JOIN Undergoes u ON p.employeeid = u.physician right JOIN 
Procedures pr ON pr.pcode = u.Procedures right JOIN Patient pa ON pa.ssn = u.patient right JOIN Trained_in t ON t.physician = p.employeeid AND t.treatment = u.Procedures;

-- From the following table, write a SQL query to find all physicians who completed a medical procedure with certification after the expiration date of their license. Return Physician Name as "Physician", Position as "Position".
select p.pname as physician, p.positions as position  from physician p  left join undergoes u on p.pname=u.physician left join procedures p1 on p1.pCode= u.Procedures; 


-- From the following table, write a SQL query to find all physicians who have completed medical procedures with certification after their certificates expired. Return Physician Name as "Physician", Position as" Position", Procedure Name as "Procedure", Date of  rocedure as "Date of Procedure", Patient Name as "Patient", and expiry date of certification as "Expiry Date of Certificate".
 select pa.panames AS Patient,t.certificationexpires AS Expiry_Date_of_Certificate FROM Physician p JOIN Undergoes u ON p.employeeid = u.physician
JOIN Procedures pr ON pr.pcode = u.procedures JOIN Patient pa ON pa.ssn = u.patient JOIN Trained_in t ON t.physician = p.employeeid AND t.treatment = u.procedures
WHERE u.udate > t.certificationexpires ORDER BY p.pname, u.udate;

select DISTINCT 
n.name FROM Nurse n JOIN On_Call oc ON n.employeeid = oc.nurse WHERE oc.room = 122;