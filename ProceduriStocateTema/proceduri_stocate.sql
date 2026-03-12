use PetShop

CREATE TABLE Versiuni
(
    cod_v INT PRIMARY KEY IDENTITY,
    versiune_curenta INT
);
INSERT INTO Versiuni (versiune_curenta) VALUES (0);

create or alter procedure ModifyAnimalPriceTypeToBigInt
as
begin
    alter table Animal
    alter column Pret BIGINT
    update Versiuni set versiune_curenta=1 where cod_v=1;
end
go

--exec ModifyAnimalPriceTypeToBigInt

create or alter procedure ModifyAnimalPriceTypeToInt
as
begin
    alter table Animal
    alter column Pret INT
    update Versiuni set versiune_curenta=0 where cod_v=1;
end
go

-- exec ModifyAnimalPriceTypeToInt

create or alter procedure AddDefaultConstraintToTextRecenzie
as
begin
    alter table Recenzie
    add constraint DF_TextRecenzie default 'default text' for TextRecenzie;
    update Versiuni set versiune_curenta=2 where cod_v=1;
end
go

-- exec AddDefaultConstraintToTextRecenzie

-- insert into Recenzie (ProdusID, ClientID)
-- values (1,2);
--
-- select * from Recenzie

create or alter procedure RemoveDefaultConstraintFromTextRecenzie
as
begin
    alter table Recenzie
    drop constraint DF_TextRecenzie;
    update Versiuni set versiune_curenta=1 where cod_v=1;
end
go

-- exec RemoveDefaultConstraintFromTextRecenzie

-- insert into Recenzie (ProdusID, ClientID)
-- values (2,3);
--
-- select * from Recenzie

create or alter procedure CreateTableMagazine
as
    begin
        create table Magazine(
            cod_m int identity(1,1) unique,
            locatie varchar(255),
            primary key (cod_m)
        );
        update Versiuni set versiune_curenta=3 where cod_v=1;
    end
go

-- exec CreateTableMagazine

create or alter procedure RemoveTableMagazine
as
    begin
        drop table Magazine;
        update Versiuni set versiune_curenta=2 where cod_v=1;
    end
go

-- exec RemoveTableMagazine

create or alter procedure AddColumnLocatieToFurnizor
as
    begin
        alter table Furnizor
        add Locatie varchar(255);
        update Versiuni set versiune_curenta=4 where cod_v=1;
    end
go

-- exec AddColumnLocatieToFurnizor

create or alter procedure RemoveColumnLocatieFromFurnizor
as
    begin
        alter table Furnizor
        drop column Locatie;
        update Versiuni set versiune_curenta=3 where cod_v=1;
    end
go

-- exec RemoveColumnLocatieFromFurnizor

create or alter procedure AddFKConstraintToTipProdusIdInProdus
as
    begin
        alter table Produs
        add constraint FK_TipProdusId foreign key (TipProdusID) references TipProdus;
        update Versiuni set versiune_curenta=4 where cod_v=1;
    end
go

-- exec AddFKConstraintToTipProdusIdInProdus

create or alter procedure RemoveFKConstraintToTipProdusIdInProdus
as
    begin
        alter table Produs
        drop constraint FK_TipProdusId;
        update Versiuni set versiune_curenta=5 where cod_v=1;
    end
go