create database case_study2;
use case_study2;

CREATE TABLE Physician (
EmployeeID int PRIMARY KEY auto_increment ,
pName varchar(50) NOT NULL,
Positions varchar (50) not NULL,
SSN INT NOT NULL
); 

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

CREATE TABLE Procedures (  
pCode int PRIMARY key auto_increment, 
 prName varchar (30),  
Cost bigint 
); 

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

INSERT INTO Prescribes VALUES(1,100000001,1,'2008-04-24 10:47',13216584,'5'); 
INSERT INTO Prescribes VALUES(9,100000004,2,'2008-04-27 10:53',86213939,'10');  
INSERT INTO Prescribes VALUES(9,100000004,2,'2008-04-30 16:53',NULL,'5');  
 
CREATE TABLE Blocks (  
Floor INTEGER NOT NULL, 
bCode INTEGER NOT NULL,  
PRIMARY KEY(Floor, bCode)  
);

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

INSERT INTO Undergoes VALUES(100000001,6,3215,'2008-05-02',3,101),  
(100000001,2,3215,'2008-05-03',7,101),  
(100000004,1,3217,'2008-05-07',3,102),  
(100000004,5,3217,'2008-05-09',6,NULL),  
(100000001,7,3217,'2008-05-10',7,101),  (100000004,4,3217,'2008-05-13',3,103);  
