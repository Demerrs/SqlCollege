USE Lab1;

/*CREATE TABLE Angajat(
Id_Ang int NOT NULL,
Name varchar(30),
Age int,
Salary int
);

CREATE TABLE Table1(
ID int NOT NULL,
DeptName varchar(30),
Location varchar(30)
);

CREATE TABLE Table2(
ID int NOT NULL,
Name varchar(30),
DeptName varchar(30)
);*/
GO
/*CREATE VIEW PERSON AS
SELECT Table1.ID, Angajat.Name, Angajat.Age, Table1.Location, Angajat.Salary FROM Angajat, Table1, Table2;*/

SELECT * FROM PERSON;
