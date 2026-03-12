use PetShop;
go

if not exists (
        select * from sys.columns
        where object_id = OBJECT_ID('ZonaPetshop')
        and name = 'EchipamentId'
    )
    alter table ZonaPetshop add EchipamentId int null ;
go;

create or alter procedure Transformare_1N_in_N1
as
begin

    -- 1. Adaug noua coloana EchipamentID în ZonaPetshop
--     if not exists (
--         select * from sys.columns
--         where object_id = OBJECT_ID('ZonaPetshop')
--         and name = 'EchipamentId'
--     )
--     alter table ZonaPetshop add EchipamentId int null ;

    -- 2. Setez echipamentul cu ID ul cel mai mare pentru fiecare zona
    update Z
    set EchipamentId =
    (
        select top 1 E.EchipamentID
        from Echipament E
        where E.ZonaID = Z.ZonaID
        order by E.EchipamentID desc
    )
    from ZonaPetshop Z;

    -- 3. Salvez legaturile eliminate (toate cele care NU sunt cele mai mari)
    insert into LegaturiEliminate (NumeTabelSt, IdSt, NumeTabelDr, IdDr)
    select 'ZonaPetshop', Z.ZonaID, 'Echipament', E.EchipamentID
    from Echipament E
    join ZonaPetshop Z on Z.ZonaID = E.ZonaID
    where E.EchipamentID not in (
        select EchipamentId from ZonaPetshop where EchipamentId is not null
    );

    -- 4. Elimin FK vechi din Echipament catre ZonaPetshop
    alter table Echipament
    drop constraint FK__Echipamen__ZonaI__0A9D95DB;

    -- 5. Elimin coloana ZonaID din Echipament
    alter table Echipament drop column ZonaID;

    -- 6. Adaug noul FK: ZonaPetshop.EchipamentID -> Echipament(EchipamentID)
    if not exists (
        select * from sys.foreign_keys
        where name = 'FK_Zona_Echipament'
    )
    alter table ZonaPetshop
    add constraint FK_Zona_Echipament
        foreign key (EchipamentId) references Echipament(EchipamentID);

end ;
go

exec Transformare_1N_in_N1
go;

-- 1. Creez tabelul de legatura intre Instructor si Certificare (daca nu exista deja)
if not exists (select * from sys.tables where name = 'Instructor_Certificare')
create table Instructor_Certificare(
    InstructorId int not null,
    CertificareId int not null,
    primary key (InstructorId,CertificareId),
    foreign key (InstructorId) references Instructor(InstructorID),
    foreign key (CertificareId) references Certificare(CertificareID)
);




    -- 2. Populez tabelul de legatura cu legaturile deja existente
    insert into Instructor_Certificare (InstructorId, CertificareId)
    select InstructorID, CertificareID
    from Instructor;

    -- 3. Sterg FK vechi
    alter table Instructor
    drop constraint FK__Instructo__Certi__72910220;

    --4. Sterg coloana veche corespunzatoare FK ului
    alter table Instructor drop column CertificareID;

go

exec Transformare_1N_in_MN
go

if not exists(
        select * from sys.columns
        where object_id = OBJECT_ID('ServiciuGrooming')
        and name = 'CategorieServiciuID')
    alter table ServiciuGrooming add CategorieServiciuID int null;
go

create or alter procedure Transformare_MN_in_1N
as
begin

    -- 1. Adaug coloana FK, daca nu exista deja
--     if not exists(
--         select * from sys.columns
--         where object_id = OBJECT_ID('ServiciuGrooming')
--         and name = 'CategorieServiciuID')
--     alter table ServiciuGrooming add CategorieServiciuID int null;

    -- 2. Iau cele mai mari valori din tabelul de legatura
    update SG
    set CategorieServiciuID =
    (
        select top 1 CS.CategorieServiciuID
        from CategorieServiciu_ServiciuGrooming CS
        where CS.ServiciuID = SG.ServiciuID
        order by CS.CategorieServiciuID desc
    )
    from ServiciuGrooming SG;

    -- 3. Salvez legaturile eliminate
    insert into LegaturiEliminate(NumeTabelSt, IdSt, NumeTabelDr, IdDr)
    select 'ServiciuGrooming', S.ServiciuID, 'CategorieServiciu', C.CategorieServiciuID
    from CategorieServiciu_ServiciuGrooming C
    inner join ServiciuGrooming S on S.ServiciuID=C.ServiciuID
    where C.CategorieServiciuID not in (
        select CategorieServiciuID from CategorieServiciu
    )

    -- 4. Sterg tabelul de legatura
    drop table CategorieServiciu_ServiciuGrooming;

    -- 5. Adaug constraint de FK la coloana noua
    alter table ServiciuGrooming
    add constraint FK_Serviciu_Categorie
        foreign key (CategorieServiciuID) references CategorieServiciu(CategorieServiciuID);

end
go

exec Transformare_MN_in_1N
go

create or alter procedure Transformare_1N_in_11
as
begin

    -- 1. Daca sunt duplicate in coloana ProgramID in tabelul ClientPremium, nu pot face modificarea la 1:1
    if exists(
        select ProgramID
        from ClientPremium
        group by ProgramID
        having COUNT(*) > 1
    )
    begin
        raiserror ('nu se poate modifica in 1:1, deoarece exista mai multe ProgramID la fel',16,1);
        return;
    end

    -- 2. Daca pot face modificarea, adaug constraint de UNIQUE la coloana ProgramID
    alter table ClientPremium
    add constraint UNIQUE_FK unique (ProgramID)
end
go

exec Transformare_1N_in_11