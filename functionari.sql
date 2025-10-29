USE TEST1;

/*CREATE TABLE functionari(
DeptID int NOT NULL,
NumeDept varchar(30) NOT NULL
);

CREATE TABLE angajati(
angajat_id int NOT NULL, nume varchar(30) NOT NULL, functie varchar(30) NOT NULL, salariu int NOT NULL,id_dept int NOT NULL
);*/

GO

/*CREATE VIEW functDept02
AS SELECT * FROM functionari
WHERE DeptId = '2';*/

GO

SELECT * FROM functDept02;

USE TEST1;
GO
CREATE VIEW ang20
AS SELECT angajat_id, nume, functie, salariu
FROM angajati
WHERE id_dept=20GOSELECT * FROM ang20;