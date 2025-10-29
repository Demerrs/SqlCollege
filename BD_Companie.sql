/*CREATE DATABASE Companie;

CREATE TABLE Administrare(
ID_Admin int NOT NULL PRIMARY KEY,
Func char(20) NOT NULL,
Nume Char(20) NOT NULL,
Prenume char(20) NOT NULL,
Data_in_func date,
Varsta int NOT NULL,
);

CREATE TABLE Sectii(
ID_Sectie int NOT NULL PRIMARY KEY,
Destinatie char(20) NOT NULL,
Seful_ID int NOT NULL,
FOREIGN KEY (Seful_ID) REFERENCES Administrare(ID_Admin)
);

CREATE TABLE Angajat (
ID_Angajat int NOT NULL PRIMARY KEY,
Func char(20) NOT NULL,
Nume Char(20) NOT NULL,
Prenume char(20) NOT NULL,
Data_angajare date NOT NULL,
Varsta int NOT NULL,
Salariu int NOT NULL,
Bonusuri char(2) NOT NULL,
Echipa int NOT NULL,
FOREIGN KEY (Echipa) REFERENCES Sectii(ID_Sectie)
);

CREATE TABLE Obiective(
ID_Obiectiv int NOT NULL PRIMARY KEY,
Sarcina char(20) NOT NULL,
Data_limita date NOT NULL,
Recompensa int NOT NULL,
Echipa int NOT NULL,
FOREIGN KEY (Echipa) REFERENCES Sectii(ID_Sectie)
);

CREATE TABLE Obiective_fin(
ID_Obiectiv_fin int NOT NULL PRIMARY KEY,
Sarcina_fin char(20) NOT NULL,
Data_limita date NOT NULL,
Recompensa int NOT NULL,
Echipa int NOT NULL,
FOREIGN KEY (Echipa) REFERENCES Sectii(ID_Sectie)
); 

USE Companie
GO

INSERT INTO Administrare VALUES
(1, 'Owner', 'Ion', 'Pintea', '', 23),
(2, 'Head-Admin', 'Vasile', 'Morari', '2021-07-12', 21),
(3, 'Head-Assistent', 'Daniela', 'Rotaru', '2021-09-17', 20),
(4, 'Head-Manager', 'Ecaterina', 'Gutu', '2021-09-19', 19),
(5, 'Head-Security', 'Adrian', 'Tacu', '2021-10-01', 20);

INSERT INTO Sectii VALUES
(1, 'Activitate_clienti', 4),
(2, 'Activitate_secur', 5),
(3, 'Activitate_asis', 3);

INSERT INTO Angajat VALUES
(1, 'Manager', 'Ion', 'Marta', '2021-06-21', 17, 10000, 'NU', 1),
(2, 'Assistent', 'Valeriu', 'Gherciu', '2021-08-11', 18, 20000, 'DA', 3),
(3, 'Securitate', 'Victor', 'Buda', '2020-10-19', 23, 25000, 'DA', 2),
(4, 'Assistent', 'Vasile', 'Onofrei', '2021-09-09', 20, 10000, 'NU', 3),
(5, 'Securitate', 'Mihai', 'Turcanu', '2021-07-08', 21, 15000, 'NU', 2);

INSERT INTO Obiective VALUES
(1, 'De reparat', '2021-12-01', 5000, 3),
(2, 'De rezolvat prob', '2021-12-05', 7000, 1),
(3, 'De reparat', '2021-12-08', 8000, 3),
(4, 'De de avut grija', '2021-12-10', 5500, 2),
(5, 'De pastrat obj', '2021-12-17', 10000, 2);

INSERT INTO Obiective_fin VALUES
(1, 'De reparat', '2021-11-01', 5000, 3),
(2, 'De rezolvat prob', '2021-11-05', 7000, 1),
(3, 'De reparat', '2021-11-08', 8000, 3),
(4, 'De de avut grija', '2021-11-10', 5500, 2),
(5, 'De pastrat obj', '2021-11-17', 10000, 2); */

USE Companie;

BEGIN TRAN Tran1
SELECT MAX(Varsta) FROM Administrare;
COMMIT;

/* De creat o tranzactie care cauta angajatii dupa echipa. */

BEGIN TRAN Tran2
SELECT * FROM Angajat 
WHERE Echipa = 1;
COMMIT;

/* De creat o tranzactie care afiseaza la ecran obiectivele finite ale sectiei 3 */
BEGIN TRAN Tran3
SELECT * FROM Obiective_fin 
WHERE Echipa = (SELECT ID_Sectie FROM Sectii WHERE ID_Sectie = 3)
COMMIT;

/* De slectat id si sarcina din tabelul sarcini finalizate */
BEGIN TRAN Tran4
Select ID_Obiectiv_fin, Sarcina_fin FROM Obiective_fin
commit;

/* De creat o tranzactie cu un sinonim care va afisa tabela angajati  */
BEGIN TRAN Tran5
CREATE SYNONYM Sin2 FOR Angajat;
commit;

/* De creat o tranzactie care va crea un sinonim si va afisa persoanele cu varsta peste 20 */
BEGIN TRAN Tran6
CREATE SYNONYM Sin1 FOR
Viziune1;

SELECT * FROM Sin1
WHERE Varsta > 20;
commit;

/*/* De creat o interogare care afiseaza datele unui tabel */ 
SELECT * FROM Administrare;

/* De creat o interogare care afiseaza angajatii cu salariu mai mare de 10000 */

SELECT * FROM Angajat
WHERE Salariu > 10000;

/* De creat o interogare care Afiseaza totata administrarea inceput cu "Head" */

SELECT * FROM Administrare
WHERE Func LIKE 'Head%';

/* Din tabelul obiective de afisat doar obiectivele. */

SELECT Sarcina FROM Obiective;

/* De creat o interogare care ne afiseaza obiectivele finite pana la data de 10 */

SELECT * FROM Obiective_fin
WHERE Data_limita < '2021-11-10';

/* De creat o viziune care ne afiseaza tabela Administrare */ 

GO
CREATE VIEW Viziune1 AS
SELECT * FROM Administrare;

SELECT * FROM Viziune1;

/* De creat o viziune care afiseaza angajatii de la 18 ani */ 

GO
CREATE VIEW Viziune2 AS
SELECT * FROM Angajat 
WHERE Varsta > 18;

SELECT * FROM Viziune2;

/* De creat o viziune care afiseaza Sectia 1 */

GO
CREATE VIEW Viziune3 AS
SELECT * FROM Sectii 
WHERE ID_Sectie = 1;

SELECT * FROM Viziune3;

/* De creat o tranzactie care cauta in tabelul administratie, cea mai mare varsta. */

BEGIN TRAN Tran1
SELECT MAX(Varsta) FROM Administrare;
COMMIT;

/* De creat o tranzactie care cauta angajatii dupa echipa. */

BEGIN TRAN Tran2
SELECT * FROM Angajat 
WHERE Echipa = 1;
COMMIT;

/* De creat o tranzactie care afiseaza la ecran obiectivele finite ale sectiei 3 */
BEGIN TRAN Tran3
SELECT * FROM Obiective_fin 
WHERE Echipa = (SELECT ID_Sectie FROM Sectii WHERE ID_Sectie = 3)
COMMIT;

/* De creat 1 schema pentru utilizatorul Ion. */

GO
CREATE SCHEMA Schema1 AUTHORIZATION Ion;

/* De creat o schema pentru utilizatorul Mihai cu permisiuni de SELECT. */ 

GO
CREATE SCHEMA Schema2 AUTHORIZATION Mihai
GRANT SELECT ON Angajat TO Mihai;

/* De creat o schema pentru utilizatorul Nicoleta cu orice permisiune cu GRANT OPTION. */

GO
CREATE SCHEMA Schema3 AUTHORIZATION Nicoleta
GRANT UPDATE ON Administrare TO Nicoleta WITH GRANT OPTION; 

/* De creat sinonime pentru prima viziune, unde se vor afisa administratia de la 20 ani. */
GO
CREATE SYNONYM Sin1 FOR
Viziune1;

SELECT * FROM Sin1
WHERE Varsta > 20;

/* De afisat angajatii assistenti */ 
CREATE SYNONYM Sin2 FOR Angajat

SELECT * FROM Sin2 
WHERE Func = 'Assistent';

/* De creat un sinonim pentru viziunea 2 care afiseaza varsta de la 21 ani */ 
CREATE SYNONYM Sin3 FOR Viziune2

SELECT * FROM Sin3 
WHERE Varsta > 21;*/


