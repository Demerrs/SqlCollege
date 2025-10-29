USE Colegiu

/*GO
CREATE OR ALTER TRIGGER Anunt_Note
ON Note
FOR INSERT, UPDATE AS
BEGIN
  SELECT 'Tabelul note a fost modificat' AS [Message]
END

GO

INSERT INTO Note VALUES
(1, '21.02.2003', 10, 1, 2000);*/


/*GO
CREATE OR ALTER TRIGGER Nu_Fizica
ON Catedre
FOR INSERT
AS
DECLARE @Nume_Catedra char(30)
SELECT @Nume_Catedra = Catedre.Nume_Catedra
FROM Catedre
IF(@Nume_Catedra = 'Fizica')
BEGIN
RAISERROR ('Fizica nu este permisa!', 200, 231)
ROLLBACK TRANSACTION
END


INSERT INTO Catedre VALUES
(10, 'Fizica'); */

/*GO
CREATE OR ALTER TRIGGER Nu_Sterg
ON Catedre
INSTEAD OF DELETE AS
BEGIN
  SELECT 'Nu este permisa stergerea!' AS [Message]
END
GO

DELETE FROM Catedre
WHERE ID_Catedra = 6
GO*/

GO
CREATE OR ALTER TRIGGER Nota10_auto
ON Note
AFTER INSERT
AS
BEGIN
UPDATE Note
SET Note.Nota = 10
FROM inserted
END


INSERT INTO Note VALUES(
2, '2003-02-02', 5, 1, 2000
);

