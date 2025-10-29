USE GaraAuto;

CREATE TABLE Transport(
ID_Transport int,
Numere_Transport varchar(30),
Locuri int,
Nume_Sofer varchar(30),
Prenume_Sofer varchar(30),
Tip_Transport varchar(30),
PRIMARY KEY (ID_Transport)
);
CREATE TABLE Cursa(
ID_Cursa int,
Punct_Pornire varchar(30),
Punct_Trecere varchar(30),
Punct_Stationare varchar(30),
Ora_Cursa varchar(30),
Cost_Cursa int,
Locuri_Rezervate int,
ID_Transport int,
PRIMARY KEY (ID_Cursa),
FOREIGN KEY (ID_Transport) REFERENCES Transport(ID_Transport)
);

CREATE TABLE Traseu(
ID_Traseu int,
Punct_Pornire varchar(30),
Punct_Stationare varchar(30),
ID_Cursa int,
PRIMARY KEY (ID_Traseu),
FOREIGN KEY (ID_Cursa) REFERENCES Cursa(ID_Cursa)
);


CREATE TABLE Rezervari(
ID_Rezervare int,
ID_Cursa int,
Loc_Rezervat int,
Destinatie varchar(30),
Nume_Rezervat varchar(30),
Prenume_Rezervat varchar(30),
Data_Rezervare varchar(30),
PRIMARY KEY (ID_Rezervare),
FOREIGN KEY (ID_Cursa) REFERENCES Cursa(ID_Cursa)
);

CREATE TABLE Pasageri_Cursa_Lunga(
ID_Pasager int,
Prenume_Pasager varchar(30),
Nume_Pasager varchar(30),
ID_Transport int,
PRIMARY KEY (ID_Pasager),
FOREIGN KEY (ID_Transport) REFERENCES Transport (ID_Transport)
);

