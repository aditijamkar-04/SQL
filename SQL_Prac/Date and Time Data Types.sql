/* Date and Time Data Types:

1. DATE
Definition: DATE stores only the date. It does not store time.
- Storage: 3 bytes
- Format: YYYY-MM-DD
- Range: 0001-01-01 to 9999-12-31
Synta: ColumnName DATE
EX: 
CREATE TABLE Students
(
    StudentID INT,
    StudentName VARCHAR(50),
    BirthDate DATE
);
INSERT INTO Students
VALUES (1, 'Aditi', '2004-05-15');
SELECT * FROM Students;


2. TIME
Definition: TIME stores only time. It does not store the date.
- Storage: 3–5 bytes depending on fractional-second precision.
- Default precision: 7 digits.
- Range: 00:00:00.0000000 to 23:59:59.9999999
Syntax: ColumnName TIME or ColumnName TIME()
EX:
CREATE TABLE ClassSchedule
(
    ClassID INT,
    ClassName VARCHAR(50),
    StartTime TIME
);
INSERT INTO ClassSchedule
VALUES (1, 'SQL Class', '07:30:00');
SELECT * FROM ClassSchedule;

3. DATETIME
Definition: DATETIME stores both date and time.
- Storage: 8 bytes
- Range: 1753-01-01 to 9999-12-31
- Accuracy: Rounded to increments of approximately 0.00333 seconds.
Syntax: ColumnName DATETIME
EX: 
CREATE TABLE Orders
(
    OrderID INT,
    OrderDateTime DATETIME
);
INSERT INTO Orders
VALUES (101, '2026-12-14 10:30:45');
SELECT * FROM Orders;

4. DATETIME2
Definition: DATETIME2 stores both date and time with higher precision and a wider date range than DATETIME.
- Storage: 6–8 bytes depending on precision.
- Range: 0001-01-01 to 9999-12-31.
- Precision: Up to 7 fractional-second digits.
Syntax: ColumnName DATETIME2 or ColumnName DATETIME2()
EX: 
CREATE TABLE Payments
(
    PaymentID INT,
    PaymentDateTime DATETIME2(7)
);
INSERT INTO Payments
VALUES (501, '2026-12-14 10:30:45.1234567');
SELECT * FROM Payments;

5. SMALLDATETIME
Definition: SMALLDATETIME stores both date and time but with lower precision.
- Storage: 4 bytes
- Range: 1900-01-01 to 2079-06-06
- Accuracy: 1 minute (seconds are always stored as 00).
Syntax: ColumnName SMALLDATETIME
EX:
CREATE TABLE Meetings
(
    MeetingID INT,
    MeetingDateTime SMALLDATETIME
);
INSERT INTO Meetings
VALUES (1, '2026-12-14 10:30:45');
SELECT * FROM Meetings;

*/

/*

Basic (1–3)
Q1. Create a table EmployeeDetails with:
- EmployeeID
- EmployeeName
- BirthDate (only date, no time)
Q2. Create a table OfficeSchedule with:
- ScheduleID
- EmployeeName
- OfficeStartTime (only time, no date)
Q3. Create a table StudentAttendance with:
- AttendanceID
- StudentID
- AttendanceDate (only date)
Intermediate (4–7)
Q4. Create a table OrderDetails with:
- OrderID
- OrderDateTime (date and time, including seconds)
Q5. Create a table MeetingDetails with:
- MeetingID
- MeetingDateTime (date and time, with minute-level accuracy)
Q6. Create a table PaymentDetails with:
- PaymentID
- PaymentDateTime (date and time, supporting seven fractional-second digits)
Q7. Create a table FlightSchedule with:
- FlightID
- DepartureDate
- DepartureTime
Store the date and time separately.
Advanced (8–12)
Q8. A company stores employee joining dates. It does not need the time component. Create EmployeeJoining with:
- EmployeeID
- JoiningDate
Q9. An application records events that may have occurred between the years 0001 and 9999. It requires high fractional-second precision. Create SystemEvents with:
- EventID
- EventTimestamp
Q10. A company stores historical records from 1900 to 2079. Time precision up to the nearest minute is sufficient. Create HistoricalMeetings with:
- MeetingID
- MeetingTimestamp
Q11. An online booking application stores booking date and time and needs fractional-second precision up to three digits. Create BookingDetails with:
- BookingID
- BookingTimestamp
Q12. Create EmployeeShift with:
- ShiftID
- EmployeeID
- ShiftDate (date only)
- StartTime (time only)
- EndTime (time only)

*/

--1
CREATE TABLE  EmployeeDetails (
EmployeeID INT,
EmployeeName VARCHAR(50),
BirthDate DATE
);

--2
CREATE TABLE OfficeSchedule (
ScheduleID INT,
EmployeeName VARCHAR(50),
OfficeStartTime TIME
);

--3
CREATE TABLE StudentAttendance (
AttendanceID INT,
StudentID INT,
AttendanceDate DATE
  );

--4
CREATE TABLE OrderDetails (
OrderID INT,
OrderDateTime DATETIME
  );

--5
CREATE TABLE MeetingDetails
(
    MeetingID INT,
    MeetingDateTime SMALLDATETIME
);

--6
CREATE TABLE PaymentDetails
(
    PaymentID INT,
    PaymentDateTime DATETIME2(7)
);

--7
CREATE TABLE FlightSchedule (
FlightID INT,
DepartureDate DATE,
DepartureTime TIME
);

--8
CREATE TABLE EmployeeJoining (
EmployeeID INT, 
JoiningDate DATE
);

--9
CREATE TABLE SystemEvents
(
    EventID INT,
    EventTimestamp DATETIME2(7)
);

--10
CREATE TABLE HistoricalMeetings
(
    MeetingID INT,
    MeetingTimestamp SMALLDATETIME
);

--11
CREATE TABLE BookingDetails (
BookingID INT ,
BookingTimestamp DATETIME2(3)
);

--12
CREATE TABLE EmployeeShift (
ShiftID INT,
EmployeeID INT,
ShiftDate DATE,
StartTime TIME,
EndTime TIME
);
