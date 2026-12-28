CREATE TABLE Driver(
Driver_License CHAR(10) PRIMARY KEY,
F_name VARCHAR2(20) NOT NULL,
L_name VARCHAR2(20) NOT NULL
);

CREATE TABLE Driver_Phone(
Driver_License CHAR(10),
Driver_phonenum CHAR(10),
CONSTRAINT pk_lic_ph PRIMARY KEY (Driver_License,Driver_phonenum),
CONSTRAINT FK_Lice FOREIGN KEY (Driver_License) REFERENCES Driver(
Driver_License)
);

CREATE TABLE Agent(
Agent_ID CHAR(10) PRIMARY KEY,
Name VARCHAR2(20) NOT NULL,
BRANCH VARCHAR2(25),
Phone_num CHAR(10) NOT NULL
);

CREATE TABLE Accident(
Accident_ID CHAR(15) PRIMARY KEY,
Acc_Date DATE,
City VARCHAR2(30),
Street VARCHAR2(30),
Agent_ID CHAR(10),
Fault_per NUMBER(3,2) CHECK(Fault_per BETWEEN 0 AND 1),
CONSTRAINT fk_Agent FOREIGN KEY (Agent_ID) REFERENCES Agent (Agent_ID)
);


CREATE TABLE Report(
Accident_ID CHAR(15),
Driver_License CHAR(10),
CONSTRAINT PK_REPORT PRIMARY KEY (Accident_ID,Driver_License),
CONSTRAINT FK_ACC FOREIGN KEY (Accident_ID) REFERENCES Accident(
Accident_ID),
CONSTRAINT FK_Lic FOREIGN KEY (Driver_License) REFERENCES Driver(
Driver_License)
);

CREATE TABLE Police(
Police_ID CHAR(9),
Accident_ID CHAR(15),
Police_name VARCHAR2(20) NOT NULL,
Patch_num CHAR(10),
Department VARCHAR2(30),
Damage_level CHAR(1),
CONSTRAINT PK_REPO PRIMARY KEY (Police_ID,Accident_ID),
CONSTRAINT FK_ACCI FOREIGN KEY (Accident_ID) REFERENCES Accident(
Accident_ID)
);

CREATE TABLE Vehicle(
License_plate CHAR(7) PRIMARY KEY,
VIN CHAR(17) UNIQUE,
Ve_Type VARCHAR2(15),
Color VARCHAR2(10),
Driver_License CHAR(10),
CONSTRAINT FK_Licen FOREIGN KEY (Driver_License) REFERENCES Driver(
Driver_License)
);

CREATE TABLE Insurance_cmp(
Insurance_num CHAR(10) PRIMARY KEY,
Company_name VARCHAR2(50),
Phone_num CHAR(10),
Email VARCHAR2(50),
Coverage_det VARCHAR2(100),
Accident_ID CHAR(15),
CONSTRAINT FK_ACCID FOREIGN KEY (Accident_ID) REFERENCES Accident(
Accident_ID)
);

CREATE TABLE Track_Status(
Driver_License CHAR(10),
Insurance_num CHAR(10),
CONSTRAINT PK_TRACK PRIMARY KEY (Driver_License,Insurance_num),
CONSTRAINT FK_Licenece FOREIGN KEY (Driver_License) REFERENCES Driver(
Driver_License),
CONSTRAINT FK_cmp FOREIGN KEY (Insurance_num) REFERENCES Insurance_cmp(
Insurance_num)
);








