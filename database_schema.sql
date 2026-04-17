
CREATE DATABASE IF NOT EXISTS RGI_Trucking;
USE  RGI_Trucking;

CREATE TABLE IF NOT EXISTS Licence(
Licence_ID VARCHAR(10) PRIMARY KEY,
Licence_Type INT(10)NOT NULL,
Diver_Desc VARCHAR(15)

);

CREATE TABLE IF NOT EXISTS Route (
Route_ID VARCHAR(15) PRIMARY KEY,
Route VARCHAR(20) NOT NULL
);

CREATE TABLE IF NOT EXISTS Truck (
	Truck_ID VARCHAR(20) PRIMARY KEY,
    TrUCK_Desc VARCHAR(100)
);


CREATE TABLE IF NOT EXISTS Driver (
    Driver_ID VARCHAR(10) PRIMARY KEY,
    Driver_Name VARCHAR(50) NOT NULL,
    Driver_Surname VARCHAR(50) NOT NULL,
    Licence_ID VARCHAR(10) NOT NULL,
    FOREIGN KEY (Licence_ID) REFERENCES Licence(Licence_ID)
);


CREATE TABLE IF NOT EXISTS Assignment (
    Assignment_ID VARCHAR(10) PRIMARY KEY,
    Driver_ID VARCHAR(10) NOT NULL,
    Truck_ID VARCHAR(20) NOT NULL,
    Route_ID VARCHAR(15) NOT NULL,

    FOREIGN KEY (Driver_ID) REFERENCES Driver(Driver_ID),
    FOREIGN KEY (Truck_ID) REFERENCES Truck(Truck_ID),
    FOREIGN KEY (Route_ID) REFERENCES Route(Route_ID)
);

CREATE TABLE IF NOT EXISTS Employee (
Employee_ID VARCHAR(10) PRIMARY KEY,
First_Name VARCHAR(30) NOT NULL,
Last_Name VARCHAR(30) NOT NULL,
Employee_Type ENUM('Dispatcher', 'FirstResponder', 'Mechanic', 'Clerk')
);

CREATE TABLE IF NOT EXISTS Dispatcher (
 Dispatcher_ID VARCHAR(10) PRIMARY KEY,
 Employee_ID VARCHAR(10) NOT NULL UNIQUE,
 FOREIGN KEY(Employee_ID ) REFERENCES Employee(Employee_ID )

);

CREATE TABLE IF NOT EXISTS Mechanic(
Mechanic_ID VARCHAR(10) PRIMARY KEY,
Employee_ID VARCHAR(10) NOT NULL UNIQUE,
FOREIGN KEY(Employee_ID ) REFERENCES Employee(Employee_ID )

);

CREATE TABLE IF NOT EXISTS Clerk (
Clerk_ID VARCHAR(10) PRIMARY KEY,
Employee_ID VARCHAR(10) NOT NULL UNIQUE,
FOREIGN KEY(Employee_ID ) REFERENCES Employee(Employee_ID )

);
CREATE TABLE FirstResponder (
    FirstResponder_ID VARCHAR(10) PRIMARY KEY,
    Employee_ID VARCHAR(10) NOT NULL UNIQUE,
    FOREIGN KEY (Employee_ID) REFERENCES Employee(Employee_ID)
);

CREATE TABLE IF NOT EXISTS Dispatcher_Shift (
    Shift_ID VARCHAR(10) PRIMARY KEY,
    Clerk_ID VARCHAR(10) NOT NULL,
    Dispatcher_ID VARCHAR(10) NOT NULL,
    Shift_Date DATE,
    FOREIGN KEY (Clerk_ID) REFERENCES Clerk(Clerk_ID),
    FOREIGN KEY (Dispatcher_ID) REFERENCES Dispatcher(Dispatcher_ID)
);

CREATE TABLE IF NOT EXISTS Maintenance_Query (
 Query_ID  VARCHAR(10) PRIMARY KEY,
 Clerk_ID VARCHAR(10) NOT NULL,
 Mechanic_ID VARCHAR(10) NOT NULL,
 Truck_ID VARCHAR(10) NOT NULL,
 Query_Date Date,
 Description  VARCHAR(100),
 FOREIGN KEY(Clerk_ID ) REFERENCES Clerk(Clerk_ID ),
 FOREIGN KEY(Mechanic_ID ) REFERENCES Mechanic(Mechanic_ID),
 FOREIGN KEY(Truck_ID ) REFERENCES Truck(Truck_ID)
 
);
INSERT INTO Licence (Licence_ID, Licence_Type, Diver_Desc) VALUES
('LIC-A', 1, 'Class A'),
('LIC-B', 2, 'Class B'),
('LIC-C', 3, 'Class C');

INSERT INTO Route (Route_ID, Route) VALUES
('R-N1', 'N1'),
('R-N2', 'N2'),
('R-N3', 'N3'),
('R-N4', 'N4'),
('R-M4', 'M4'),
('R-M16', 'M16'),
('R-M27', 'M27');

INSERT INTO Truck (Truck_ID, TrUCK_Desc) VALUES
('FG87FBZN', 'Purple with yellow trim'),
('FF88HHZN', 'Blue'),
('DDDZN', 'Northern Blue'),
('KINGSZN', 'Gold with gold rims'),
('LITTLEZN', 'Pink with hood ornament'),
('ONEMANZN', 'White'),
('HYPPFGZN', 'Red'),
('HOLDZN', 'Black'),
('HOLDZN2', 'Green');

INSERT INTO Driver (Driver_ID, Driver_Name, Driver_Surname, Licence_ID) VALUES
('RGI-D25', 'John', 'Snow', 'LIC-B'),
('RGI-F45', 'Aegon', 'Targaryen', 'LIC-A'),
('RGI-G56', 'Rob', 'Stark', 'LIC-A'),
('RGI-F70', 'Jamie', 'Lannister', 'LIC-A'),
('RGI-Z56', 'Petyr', 'Baelish', 'LIC-C'),
('RGI-Q34', 'Jaqen', 'Hghar', 'LIC-A'),
('RGI-P90', 'Theon', 'Greyjoy', 'LIC-C'),
('RGI-T89', 'Hodor', 'Hodor', 'LIC-B'),
('RGI-DBS', 'JONATHAN', 'HAMURI', 'LIC-A');

INSERT INTO Assignment (Assignment_ID, Driver_ID, Truck_ID, Route_ID) VALUES
('ASG-01', 'RGI-D25', 'FG87FBZN', 'R-N3'),
('ASG-02', 'RGI-F45', 'FF88HHZN', 'R-M4'),
('ASG-03', 'RGI-G56', 'DDDZN', 'R-N2'),
('ASG-04', 'RGI-F70', 'KINGSZN', 'R-M16'),
('ASG-05', 'RGI-Z56', 'LITTLEZN', 'R-N1'),
('ASG-06', 'RGI-Q34', 'ONEMANZN', 'R-N2'),
('ASG-07', 'RGI-P90', 'HYPPFGZN', 'R-M27'),
('ASG-08', 'RGI-T89', 'HOLDZN', 'R-N4'),
('ASG-09', 'RGI-DBS', 'HOLDZN2', 'R-N1');

INSERT INTO Employee (Employee_ID, First_Name, Last_Name, Employee_Type) VALUES
('EMP-DSP01', 'Tyrion', 'Lannister', 'Dispatcher'),
('EMP-DSP02', 'Cersei', 'Lannister', 'Dispatcher'),
('EMP-FR01', 'Arya', 'Stark', 'FirstResponder'),
('EMP-FR02', 'Brienne', 'Tarth', 'FirstResponder'),
('EMP-MCH01', 'Samwell', 'Tarly', 'Mechanic'),
('EMP-MCH02', 'Davos', 'Seaworth', 'Mechanic'),
('EMP-CLK01', 'Sansa', 'Stark', 'Clerk'),
('EMP-CLK02', 'Margaery', 'Tyrell', 'Clerk');

INSERT INTO Dispatcher (Dispatcher_ID, Employee_ID) VALUES
('DSP-001', 'EMP-DSP01'),
('DSP-002', 'EMP-DSP02');

INSERT INTO FirstResponder (FirstResponder_ID, Employee_ID) VALUES
('FR-001', 'EMP-FR01'),
('FR-002', 'EMP-FR02');

INSERT INTO Mechanic (Mechanic_ID, Employee_ID) VALUES
('MCH-001', 'EMP-MCH01'),
('MCH-002', 'EMP-MCH02');

INSERT INTO Clerk (Clerk_ID, Employee_ID) VALUES
('CLK-001', 'EMP-CLK01'),
('CLK-002', 'EMP-CLK02');

INSERT INTO Maintenance_Query
(Query_ID, Clerk_ID, Mechanic_ID, Truck_ID, Query_Date, Description) VALUES
('MQ-001', 'CLK-001', 'MCH-001', 'HOLDZN', CURDATE(), 'Engine oil change'),
('MQ-002', 'CLK-002', 'MCH-002', 'HYPPFGZN', CURDATE(), 'Brake inspection');

INSERT INTO Dispatcher_Shift
(Shift_ID, Clerk_ID, Dispatcher_ID, Shift_Date) VALUES
('SH-001', 'CLK-001', 'DSP-001', CURDATE()),
('SH-002', 'CLK-002', 'DSP-002', CURDATE());

