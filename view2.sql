USE Companie_IT;


GO
/*CREATE VIEW Date_personale AS
SELECT Nume, Prenume, Nume_Dep FROM Angajati, Departamente
WHERE Angajati.IdDepartament = Departamente.IdDepartament;*/
GO
SELECT * FROM Date_personale;

GO
/*CREATE VIEW Parinti AS
SELECT Intretinuti.Nume_Intretinut, Intretinuti.Prenume_Intretinut, Angajati.Nume, Angajati.Prenume FROM Intretinuti, Angajati
WHERE Intretinuti.ID_Angajat = Angajati.IdAngajat;*/
GO
SELECT * FROM Parinti;

GO
/*CREATE VIEW Parinti_1 AS
SELECT * FROM Angajati
WHERE IdAngajat = 1 OR IdAngajat = 2;
GO
SELECT * FROM Parinti_1;

DROP VIEW Parinti_1;*/

GO
/*CREATE VIEW [Date departament] AS
SELECT AVG(Salariu) AS 'Salariu_mediu', MIN(Salariu) AS 'Salariu_min', MAX(Salariu) AS 'Salariu_max',Nume_Dep,COUNT(IdAngajat) AS 'Total_Angajati' FROM Departamente,Angajati
WHERE Angajati.IdDepartament= Departamente.IdDepartament GROUP BY Nume_Dep;*/
GO
SELECT * FROM [Date departament];
