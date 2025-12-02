CREATE TABLE STAFF(
    national_id INT PRIMARY KEY,
    first_name varchar(50) not null,
    last_name VARCHAR(50) NOT NULL,
    Address VARCHAR(50) NOT NULL,
    Gender VARCHAR(1) NOT NULL CHECK (Gender IN ('M', 'F')),
    Birthday DATE
    );
    
INSERT INTO STAFF (national_id, first_name, last_name, Address, Gender) 
VALUES
(1001, 'Yousef', 'Othman', '123 Main St', 'M');

INSERT INTO STAFF (national_id, first_name, last_name, Address, Gender) 
VALUES
(1002, 'Esraa', 'Mohammed', '456 University St', 'F');

INSERT INTO STAFF (national_id, first_name, last_name, Address, Gender) 
VALUES
(1003, 'Malik', 'Isaac', '789 Jabra St', 'M');

CREATE TABLE EMPLOYEES(
    national_id INT PRIMARY KEY,
    emp_id INT UNIQUE NOT NULL,
    emp_name VARCHAR(50),
    position VARCHAR(50) NOT NULL,
    salary DECIMAL(10,2),
    start_working_at DATE NOT NULL,
    end_working_at DATE,
    dept_id INT,
    FOREIGN KEY (national_id) REFERENCES STAFF(national_id) ON DELETE CASCADE
);


INSERT INTO EMPLOYEES (national_id, emp_id, emp_name, position, salary, start_working_at, end_working_at, dept_id) 
VALUES
(1001, 5, 'Yousef Othman', 'HR Manager', 75000.00, DATE '2020-03-15', NULL, 1);

INSERT INTO EMPLOYEES (national_id, emp_id, emp_name, position, salary, start_working_at, end_working_at, dept_id) 
VALUES
(1002, 8, 'Esraa Mohammed', 'Finance Manager', 80000.00, DATE '2019-07-22', NULL, 2);

INSERT INTO EMPLOYEES (national_id, emp_id, emp_name, position, salary, start_working_at, end_working_at, dept_id) 
VALUES
(1003, 10, 'Malik Isaac', 'IT Manager', 85000.00, DATE '2021-01-10', NULL, 3);


CREATE TABLE DEPARTMENT(
dept_id INT PRIMARY KEY ,
dept_name VARCHAR(20),
No_of_workers INT ,
manager_id INT ,
start_management_at DATE
CONSTRAINT fk_manager
   FOREIGN KEY (manager_id)
   REFERENCES EMPLOYEES(emp_id)
);


INSERT INTO DEPARTMENT( dept_id, dept_name, manager_id, no_of_workers, start_management_at) 
VALUES
( 1, 'HR', 5, 100, DATE '2025-01-01' );

INSERT INTO DEPARTMENT( dept_id, dept_name, manager_id, no_of_workers, start_management_at) 
VALUES
( 2, 'finance', 8, 101, DATE '2024-05-25' );

INSERT INTO DEPARTMENT( dept_id, dept_name, manager_id, no_of_workers, start_management_at) 
VALUES
( 3,' IT', 10, 102, DATE'2024-02-12' );

CREATE TABLE Donor(
    donor_id NUMBER PRIMARY KEY, donor_name VARCHAR2(50) NOT NULL, total_donations NUMBER
);

INSERT INTO Donor VALUES (1, 'Ahmed Ali', 0);
INSERT INTO Donor VALUES (2, 'Aya Saleh', 0);
INSERT INTO Donor VALUES (3, 'Omer Sami', 0);

CREATE TABLE Donation(
    donation_id NUMBER PRIMARY KEY, Amount NUMBER NOT NULL, donation_date DATE NOT NULL, donor_id NUMBER,
    CONSTRAINT fk_donor
    FOREIGN KEY (donor_id)
    REFERENCES Donor (donor_id)
);

INSERT INTO Donation VALUES (101, 500, TO_DATE('2024-01-01', 'YYYY-MM-DD'), 1);
INSERT INTO Donation VALUES (102, 450, TO_DATE('2024-07-01', 'YYYY-MM-DD'), 2);
INSERT INTO Donation VALUES (103, 600, TO_DATE('2024-09-01', 'YYYY-MM-DD'), 3);


CREATE TABLE VOLUNTEER (
 vol_id  number( 10 , 0 )  ,
 national_id number( 10 , 0 ) primary key,
 foreign key ( national_id ) references STAFF ( national_id )
 );
 
 CREATE TABLE PARTICIPATES (
 vol_id  number( 10 , 0 ) ,
 proj_id number( 10 , 0 ),
 start_volunteering_at date, 
 end_volunteering_at date, 
 foreign key ( vol_id  ) references VOLUNTEER (vol_id ),
 foreign key ( proj_id ) references PROJECTS (proj_id )
 );

commit;