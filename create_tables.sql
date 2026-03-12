use PetShop;


create table Client(
	ClientID int identity(1,1) UNIQUE,
	Nume varchar(255) NOT NULL,
	Prenume varchar(255) NOT NULL,
	primary key (ClientID)
);

create table Specie(
	SpecieID int identity(1,1) UNIQUE,
	Nume varchar(255) NOT NULL UNIQUE,
	primary key (SpecieID)
);

create table Rasa(
	RasaID int identity(1,1) UNIQUE,
	Denumire varchar(255) NOT NULL UNIQUE,
	SpecieID int,
	primary key(RasaID),
	foreign key(SpecieID) references Specie(SpecieID)
);

create table Furnizor(
	FurnizorID int identity(1,1) UNIQUE,
	Nume varchar(255) NOT NULL UNIQUE,
	primary key(FurnizorID)
);

create table TipProdus(
	TipProdusID int identity(1,1) UNIQUE,
	Denumire varchar(255) NOT NULL UNIQUE,
	primary key(TipProdusID)
);

create table Produs(
	ProdusID int identity(1,1) UNIQUE,
	Denumire varchar(255) NOT NULL UNIQUE,
	TipProdusID int,
	primary key(ProdusID),
	foreign key(TipProdusID) references TipProdus(TipProdusID)
);

create table Furnizor_Produs(
	FurnizorID int,
	ProdusID int,
	foreign key(FurnizorID) references Furnizor(FurnizorID),
	foreign key(ProdusID) references Produs(ProdusID)
);

CREATE TABLE Recenzie (
	RecenzieID int IDENTITY(1,1) UNIQUE,
	TextRecenzie VARCHAR(255) NOT NULL,
	ProdusID int NOT NULL,
	ClientID int NOT NULL,
	PRIMARY KEY(RecenzieID),
	FOREIGN KEY(ProdusID) REFERENCES Produs(ProdusID),
	FOREIGN KEY(ClientID) REFERENCES Client(ClientID)
);

create table Animal (
	AnimalID int identity(1,1) UNIQUE,
	Nume VARCHAR(255) NOT NULL,
	RasaID int NOT NULL,
	DataNasterii DATE NOT NULL,
	Sex CHAR(1) NOT NULL CHECK (Sex in ('F','M')),
	Pret int NOT NULL,
	ClientID int NOT NULL,
	PRIMARY KEY(AnimalID),
	FOREIGN KEY(RasaID) REFERENCES Rasa(RasaID),
	FOREIGN KEY(ClientID) REFERENCES Client(ClientID)
);

CREATE TABLE Angajat(
	AngajatID int IDENTITY(1,1) UNIQUE,
	Nume VARCHAR(255) NOT NULL,
	Prenume VARCHAR(255) NOT NULL,
	Rol VARCHAR(255) NOT NULL
	PRIMARY KEY(AngajatID)
);

CREATE TABLE Vanzare(
	VanzareID int IDENTITY(1,1) UNIQUE,
	Total int,
	DataVanzarii DATE NOT NULL,
	OraVanzarii TIME NOT NULL,
	ClientID INT NOT NULL,
	AngajatID INT NOT NULL,
	PRIMARY KEY(VanzareID),
	FOREIGN KEY(ClientID) REFERENCES Client(ClientID),
	FOREIGN KEY(AngajatID) REFERENCES Angajat(AngajatID)
);

CREATE TABLE DetaliiVanzare(
	VanzareID int NOT NULL,
	ProdusID int NOT NULL,
	Cantitate int NOT NULL CHECK (Cantitate>=1),
	PretBucata int NOT NULL CHECK (PretBucata>=1),
	FOREIGN KEY(VanzareID) REFERENCES Vanzare(VanzareID),
	FOREIGN KEY(ProdusID) REFERENCES Produs(ProdusID)
);



ALTER TABLE DetaliiVanzare
ADD CONSTRAINT PK_DetaliiVanzare PRIMARY KEY (VanzareID, ProdusID);

alter table Furnizor_Produs
alter column FurnizorID int not null;

alter table Furnizor_Produs
alter column ProdusID int not null;

alter table Furnizor_Produs
add constraint PK_FurnizorProdus PRIMARY KEY (FurnizorID, ProdusID);



ALTER TABLE Specie
ADD CONSTRAINT UNIQUE_NAME UNIQUE (Nume);

ALTER TABLE Rasa
ADD CONSTRAINT UNIQUE_DENUMIRE UNIQUE (Denumire)

ALTER TABLE Furnizor
ADD CONSTRAINT UNIQUE_NAME_FURNIZOR UNIQUE (Nume)