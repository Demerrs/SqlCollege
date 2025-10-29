USE Companie_IT;
/* CREATE TABLE Departamente
(IdDepartament int PRIMARY KEY,
 Nume_Dep varchar(20),
 Manager_Id int);


create table Angajati
(IdAngajat int PRIMARY KEY,
 IdDepartament int references Departamente(IdDepartament),
 Supervizor_Id int,
 Nume varchar(50),
 Prenume varchar(50),
 CNP int,
 Strada varchar(50),
 Numar int,
 Oras char(30),
 Judet char(20),
 Sex varchar(1)CHECK(Sex='M' OR Sex='F'),
 Data_n date,
 Salariu int);

CREATE TABLE Proiecte
(IdProiect int NOT NULL PRIMARY KEY,
 Nume_Proiect varchar(30),
 Buget int,
 Termen_lim date,
 IdDepartament int references Departamente(IdDepartament));

CREATE TABLE AngProiect
(IdAng_Proiect int Primary key,
 IdProiect int NOT NULL references Proiecte(IdProiect),
 IdAngajat int NOT NULL references Angajati(IdAngajat),
 NrOreSap int);
 


insert into Departamente values
                         (1,'WEB',1),
                         (2,'Grafica',2),
                         (3,'Mecanica',3),
                         (4,'Design',4),
                         (5,'Tester1',5);
                      

insert into Angajati values
                    (1,1,1,'Bachinshi','Catalin',02938473,'Ismail',34,'Chisinau','Centru','M','23.09.2000',6000),
					(2,1,2,'Godoroja','Marin',02938473,'Tighina',34,'Chisinau','Botanica','M','20.09.2001',4700),
					(3,2,3,'Borzin','Alexandru',02938473,'Bulgara',34,'Chisinau','Buiucani','M','30.12.2000',3500),
					(4,2,4,'Volosciuc','Nicoleta',02938473,'Decebal',34,'Chisinau','Rascani','F','11.11.2007',1000),
					(5,3,5,'Bachinshi','Catalin',02938473,'Ismail',34,'Chisinau','Buiucani','M','22.11.1999',5500),
					(6,3,1,'Rottaru','Tatiana',02938473,'Grigore Vieru',34,'Chisinau','Centru','F','23.09.2000',6650),
					(7,4,2,'Bandas','Victor',02938473,'Independentei',34,'Chisinau','Ciocana','M','15.11.2002',1430),
					(8,4,3,'Iapara','Oleg',02938473,'Dacia',34,'Chisinau','Ciocana','M','10.09.2005',5500),
					(9,5,4,'Caminschi','Leonid',02938473,'Traian',34,'Buiucani','Botanica','M','03.03.2000',7000),
					(10,5,5,'Cristea','Alexandru',02938473,'Bulgara',34,'Chisinau','Rascani','M','17.11.2000',8100);


insert into Proiecte values
(1,'Ananas',5000,'23.07.2020',1),
(2,'Banana',8000,'30.06.2020',2),
(3,'Farfurie',2300,'13.06.2020',3),
(4,'Husaq',1300,'05.05.2020',4),
(5,'Nasture',2400,'25.05.2020',5);


insert into AngProiect values
(1,1,10,24),
(2,2,9,45),
(3,3,8,43),
(4,4,7,24),
(5,5,6,30),
(6,1,5,15),
(7,2,4,20),
(8,3,3,27),
(9,4,2,24),
(10,5,1,34); */

/*Crearea unei vederi cu ajutorul joncțiunilor*/
/*GO
CREATE VIEW Date_Ang AS
SELECT Nume, Prenume, Nume_Dep
FROM Angajati join Departamente ON Angajati.IdAngajat=Departamente.Manager_Id
WHERE Manager_Id=Angajati.IdAngajat;

SELECT * FROM  Date_Ang;
SELECT* FROM Proiecte; */

/* CREATE TABLE Intretinuti(
IDIntretinut int NOT NULL,
Nume_Intretinut char(30) NOT NULL,
Prenume_Intretinut char(30) NOT NULL,
Gen char(10) NOT NULL,
Data_NS date NOT NULL,
ID_Angajat int NOT NULL
); */

/*INSERT INTO Intretinuti VALUES
(1, 'Ion', 'Marta', 'Masculin', '2006-08-06', '1'),
(2, 'Sergiu', 'BarbaAlba', 'Masculin', '2003-07-03', '2'),
(3, 'Vasile', 'Cebotari', 'Masculin', '2001-09-07', '3'),
(4, 'Ion', 'Tiron', 'Masculin', '2000-01-23', '5'),
(5, 'Vladislav', 'Jumiga', 'Masculin', '2008-10-11', '6'),
(6, 'Catalin', 'Raievschi', 'Masculin', '2009-04-30', '7'),
(7, 'Grigore', 'Bercaru', 'Masculin', '2010-05-21', '8'),
(8, 'Valeriu', 'Pascari', 'Masculin', '2007-03-27', '9'),
(9, 'Victor', 'Botezatu', 'Masculin', '2003-07-26', '10'),
(10, 'Mihai', 'Marta', 'Masculin', '2002-08-11', '1'),
(11, 'Listin', 'Marta', 'Masculin', '2000-11-03', '1'),
(12, 'Dorin', 'BarbaAlba', 'Masculin', '2012-12-01', '2'),
(13, 'Valeriu', 'Cebotari', 'Masculin', '2004-10-18', '3'),
(14, 'Ion', 'Tiron', 'Masculin', '2005-03-19', '5'),
(15, 'Vasile', 'Raievschi', 'Masculin', '2007-02-06', '7'),
(16, 'Anastasia', 'Bercaru', 'Femenin', '2008-01-04', '8'),
(17, 'Ioana', 'Pascari', 'Femenin', '2009-05-19', '9'),
(18, 'Nicoleta', 'Botezatu', 'Femenin', '2006-03-16', '10'),
(19, 'Patricia', 'Cebotari', 'Femenin', '2003-06-15', '3'),
(20, 'Vlada', 'Raievschi', 'Femenin', '2002-09-09', '7'); */

/* INSERT INTO Departamente VALUES
(6, 'Educatie', 6),
(7, 'Retele', 7),
(8, 'Contabilitate', 8); */

/* INSERT INTO Angajati VALUES
(11, 6, 1,'Nebunelea', 'Diana', 29382374, 'Tighina', 32, 'Chisinau', 'Botanica', 'F', '1990-11-03', 10000); */

/*INSERT INTO Angajati VALUES
(12, 6, 1, 'Tamazlicaru', 'Ion', 23949578, 'Stefan Cel Mare', 32, 'Chisinau','Centru', 'M', '2000-12-12', 20000);*/

/* INSERT INTO Proiecte VALUES
(6, 'Pere', 3000, '2021-12-03', 1),
(7, 'Ulcior', 2000, '2021-12-04', 2),
(8, 'Mere', 6000, '2021-12-12', 8),
(9, 'Jucarie', 8000, '2021-12-28', 4),
(10, 'Masa', 2000, '2021-12-23', 6),
(11, 'Scaun', 1000, '2021-12-26', 3); */

SELECT Nume, Prenume FROM Angajati
WHERE IdDepartament = (SELECT IdDepartament FROM Angajati WHERE Nume = 'Nebunelea' AND Prenume = 'Diana');

SELECT Nume, Prenume FROM Angajati
WHERE Salariu > (SELECT MAX(Salariu) FROM Angajati WHERE IdDepartament = (SELECT IdDepartament FROM Angajati WHERE Nume = 'Nebunelea' AND Prenume = 'Diana'));

SELECT COUNT(IDIntretinut) FROM Intretinuti
WHERE ID_Angajat = (SELECT ID_Angajat FROM Angajati);


