use PetShop;

-- 1.Relatie 1:N care trebuie transformata in N:1

CREATE TABLE ZonaPetshop (
    ZonaID INT IDENTITY(1,1) UNIQUE,
    NumeZona VARCHAR(100) NOT NULL UNIQUE,
    Descriere VARCHAR(255),
    PRIMARY KEY (ZonaID)
);

CREATE TABLE Echipament (
    EchipamentID INT IDENTITY(1,1) UNIQUE,
    NumeEchipament VARCHAR(100) NOT NULL,
    Cantitate INT NOT NULL CHECK (Cantitate >= 0),
    ZonaID INT NOT NULL,
    PRIMARY KEY (EchipamentID),
    FOREIGN KEY (ZonaID) REFERENCES ZonaPetshop(ZonaID)
);


-- 2. Relatie 1:N care trebuie transformata in M:N (trebuie adaugat tabel intermediar si sters fk)

CREATE TABLE Certificare (
    CertificareID INT IDENTITY(1,1) UNIQUE,
    NumeCertificare VARCHAR(255) NOT NULL UNIQUE,
    Nivel VARCHAR(50) NOT NULL,
    PRIMARY KEY(CertificareID)
);


CREATE TABLE Instructor (
    InstructorID INT IDENTITY(1,1) UNIQUE,
    Nume VARCHAR(255) NOT NULL,
    Prenume VARCHAR(255) NOT NULL,
    CertificareID INT NOT NULL, -- INCORECT: FK aici (1:N)
    PRIMARY KEY(InstructorID),
    FOREIGN KEY(CertificareID) REFERENCES Certificare(CertificareID)
);




-- 3. Relatie M:N care trebuie transformata in 1:N (trebuie sters tabelul de legatura si pus fk)

CREATE TABLE CategorieServiciu (
    CategorieServiciuID INT IDENTITY(1,1) UNIQUE,
    DenumireCategorie VARCHAR(255) NOT NULL UNIQUE,
    PRIMARY KEY(CategorieServiciuID)
);

CREATE TABLE ServiciuGrooming (
    ServiciuID INT IDENTITY(1,1) UNIQUE,
    NumeServiciu VARCHAR(255) NOT NULL UNIQUE,
    Pret INT NOT NULL CHECK (Pret >= 0),
    PRIMARY KEY(ServiciuID)
);

-- Tabel asociativ M:N (INCORECT - trebuie eliminat)
CREATE TABLE CategorieServiciu_ServiciuGrooming (
    CategorieServiciuID INT NOT NULL,
    ServiciuID INT NOT NULL,
    PRIMARY KEY(CategorieServiciuID, ServiciuID),
    FOREIGN KEY(CategorieServiciuID) REFERENCES CategorieServiciu(CategorieServiciuID),
    FOREIGN KEY(ServiciuID) REFERENCES ServiciuGrooming(ServiciuID)
);

-- 4. Relatie 1:N care trebuie transformata in 1:1

CREATE TABLE ProgramLoialitate (
    ProgramID INT IDENTITY(1,1) UNIQUE,
    NumeProgram VARCHAR(255) NOT NULL UNIQUE,
    Discount INT NOT NULL CHECK (Discount BETWEEN 0 AND 100),
    PRIMARY KEY(ProgramID)
);

CREATE TABLE ClientPremium (
    ClientPremiumID INT IDENTITY(1,1) UNIQUE,
    NumeClient VARCHAR(255) NOT NULL,
    Email VARCHAR(255) NOT NULL UNIQUE,
    ProgramID INT NOT NULL, -- INCORECT: fara UNIQUE (permite 1:N)
    PRIMARY KEY(ClientPremiumID),
    FOREIGN KEY(ProgramID) REFERENCES ProgramLoialitate(ProgramID)
);


INSERT INTO ZonaPetshop (NumeZona, Descriere) VALUES
('Zona Caini', 'Accesorii si produse pentru caini'),
('Zona Pisici', 'Produse pentru pisici'),
('Zona Pasari', 'Hrana si accesorii pentru pasari'),
('Zona Reptile', 'Terrarii și accesorii'),
('Zona Pesti', 'Acvarii si echipamente pentru pesti'),
('Zona Rozatoare', 'Cusci si accesorii pentru rozatoare'),
('Zona Igiena', 'Produse de igiena animala'),
('Zona Jucarii', 'Jucarii pentru animale'),
('Zona Hrana Umeda', 'Conserve si plicuri'),
('Zona Hrana Uscata', 'Bobite si snack-uri');

INSERT INTO Echipament (NumeEchipament, Cantitate, ZonaID) VALUES
('Cusca mare', 5, 1),
('Zgarda reflectorizanta', 15, 1),
('Litiera acoperita', 7, 2),
('Perie pisici', 20, 2),
('Hranitor pasari', 12, 3),
('Lampa UV reptile', 8, 4),
('Filtru acvariu 40L', 10, 5),
('Roata hamster', 14, 6),
('Sampon caini', 25, 7),
('Jucarie minge', 40, 8);

INSERT INTO Certificare (NumeCertificare, Nivel) VALUES
('Certificare Grooming Nivel 1', 'Incepator'),
('Certificare Grooming Nivel 2', 'Intermediar'),
('Certificare Grooming Nivel 3', 'Avansat'),
('Certificare Dresaj 1', 'Incepator'),
('Certificare Dresaj 2', 'Intermediar'),
('Certificare Dresaj 3', 'Avansat'),
('Certificare Nutritionist Animalier', 'Expert'),
('Certificare Prim Ajutor Animal', 'Intermediar'),
('Certificare Comportamental', 'Avansat'),
('Certificare Igiena & Cosmetica', 'Incepator');

INSERT INTO Instructor (Nume, Prenume, CertificareID) VALUES
('Popescu', 'Andrei', 1),
('Ionescu', 'Maria', 2),
('Georgescu', 'Vlad', 3),
('Dumitru', 'Elena', 4),
('Stan', 'Radu', 5),
('Marin', 'Ana', 6),
('Tudor', 'Ioana', 7),
('Serban', 'George', 8),
('Ilie', 'Laura', 9),
('Barbu', 'Mihai', 10);

INSERT INTO CategorieServiciu (DenumireCategorie) VALUES
('Spalare'),
('Tuns'),
('Trimming'),
('Coafat'),
('Curatare urechi'),
('Taiere unghii'),
('Descalcire'),
('Tratament dermatologic'),
('Tratare purici'),
('Coafat Premium');

INSERT INTO ServiciuGrooming (NumeServiciu, Pret) VALUES
('Spalare rapida', 50),
('Spalare completa', 80),
('Tuns mediu', 100),
('Tuns complet', 150),
('Trimming Pudel', 200),
('Coafat caini mici', 70),
('Curatare urechi standard', 30),
('Taiere unghii profesionala', 40),
('Tratament antimatreata', 90),
('Coafat Deluxe', 180);

INSERT INTO CategorieServiciu_ServiciuGrooming (CategorieServiciuID, ServiciuID) VALUES
(1, 1),
(1, 2),
(2, 3),
(2, 4),
(3, 5),
(4, 6),
(5, 7),
(6, 8),
(8, 9),
(10, 10);

INSERT INTO ProgramLoialitate (NumeProgram, Discount) VALUES
('Bronze', 5),
('Silver', 10),
('Gold', 15),
('Platinum', 20),
('VIP', 25),
('Weekend Special', 8),
('New Client Bonus', 12),
('Seasonal Gift', 18),
('Mega Bonus', 22),
('Ultra Premium', 30);

INSERT INTO ClientPremium (NumeClient, Email, ProgramID) VALUES
('Ionescu Alina', 'alina@ex.com', 1),
('Popescu Tudor', 'tudor@ex.com', 2),
('Marin Paul', 'paul@ex.com', 3),
('Georgescu Ioana', 'ioana@ex.com', 4),
('Stan Elena', 'elena@ex.com', 5),
('Tudor Rares', 'rares@ex.com', 6),
('Ilie Dana', 'dana@ex.com', 7),
('Dumitru Mihai', 'mihai@ex.com', 8),
('Serban Corina', 'corina@ex.com', 9),
('Barbu Victor', 'victor@ex.com', 10);

use PetShop

create table LegaturiEliminate(
    LegaturaID int identity(1,1),
    NumeTabelSt varchar(255) not null,
    IdSt int not null,
    NumeTabelDr varchar(255) not null,
    IdDr int not null,
    primary key (LegaturaID)
)
