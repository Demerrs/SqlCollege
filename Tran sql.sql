USE Produse_IT;

BEGIN TRAN Tran1
EXEC sp_rename 'PC_uri.Pret_PC', 'Pret_de_primire';
commit;

BEGIN TRAN Tran2
EXEC sp_rename 'Imprimante.Pret_Imprim', 'Pret_de_primire';
EXEC sp_rename 'Laptop_uri.Pret_Laptop', 'Pret_de_primire';
commit;

BEGIN TRAN Tran3
ALTER TABLE Imprimante ADD Venit int;
ALTER TABLE Imprimante ADD TVA int;
ALTER TABLE Imprimante ADD Pret_Vanzare_suma int;

ALTER TABLE PC_uri ADD Venit int;
ALTER TABLE PC_uri ADD TVA int;
ALTER TABLE PC_uri ADD Pret_Vanzare_suma int;

ALTER TABLE Laptop_uri ADD Venit int;
ALTER TABLE Laptop_uri ADD TVA int;
ALTER TABLE Laptop_uri ADD Pret_Vanzare_suma int;
commit;

BEGIN TRAN Tran4
UPDATE PC_uri SET Venit = (Pret_de_primire*15)/100;
UPDATE PC_uri SET TVA = (Pret_de_primire*18)/100;
UPDATE PC_uri SET Pret_Vanzare_suma = (Pret_de_primire+Venit+TVA);

UPDATE Imprimante SET Venit = (Pret_de_primire*15)/100;
UPDATE Imprimante SET TVA = (Pret_de_primire*18)/100;
UPDATE Imprimante SET Pret_Vanzare_suma = (Pret_de_primire+Venit+TVA);

UPDATE Laptop_uri SET Venit = (Pret_de_primire*15)/100;
UPDATE Laptop_uri SET TVA = (Pret_de_primire*18)/100;
UPDATE Laptop_uri SET Pret_Vanzare_suma = (Pret_de_primire+Venit+TVA);
commit;

DELETE FROM PC_uri
WHERE Pret_Vanzare_suma < 600;
