use PetShop;
go

create function validateText (@txt varchar(255))
returns bit
as
begin
    if @txt is null or len(ltrim(rtrim(@txt))) < 2
        return 0;
    return 1;
end



create or alter procedure Create_Instructor
    @Nume varchar(255),
    @Prenume varchar(255)
as
begin

    if dbo.validateText (@Nume) = 0
    begin
        raiserror('Numele instructorului este invalid (minim 2 caractere)',16,1);
        return;
    end

    if dbo.validateText (@Prenume) = 0
    begin
        raiserror('Prenumele instructorului este invalid (minim 2 caractere)',16,1);
        return;
    end

    insert into Instructor(Nume, Prenume)
    values (@Nume, @Prenume);

    print 'Instructor adaugat cu succes';
end
go

create or alter procedure Create_Certificare
    @NumeCertificare varchar(255),
    @NivelCertificare varchar(255)
as
begin
    if dbo.validateText(@NumeCertificare) = 0
    begin
        raiserror('Numele certificarii este invalid (minim 2 caractere)',16,1);
        return;
    end

    if dbo.validateText(@NivelCertificare) = 0
    begin
        raiserror('Nivelul certificarii este invalid (minim 2 caractere)',16,1);
        return;
    end

    insert into Certificare (NumeCertificare, Nivel)
    values (@NumeCertificare, @NivelCertificare);

    print 'Certificarea adaugata cu succes'
end
go

create or alter procedure Create_InstructorCertificare
    @InstructorID bigint,
    @CertificareID bigint
as
begin
    if not exists (select * from Instructor where InstructorID = @InstructorID)
    begin
        raiserror('Instructor inexistent',16,1);
        return;
    end

    if not exists (select * from Certificare where CertificareID = @CertificareID)
        begin
            raiserror('Certificare inexistenta',16,1);
            return;
        end

    insert into Instructor_Certificare (InstructorId, CertificareId)
    values (@InstructorID, @CertificareID);

    print 'Legatura creata cu succes'
end
go

create or alter procedure Read_Instructor
    @InstructorID bigint
as
begin
    select * from Instructor
    where InstructorID = @InstructorID;
end
go

create or alter procedure Read_Certificare
    @CertificareID bigint
as
begin
    select * from Certificare
    where CertificareID = @CertificareID;
end
go

create or alter procedure Read_InstructorCertificare
    @InstructorID bigint,
    @CertificareID bigint
as
begin
    select ic.InstructorId, i.Nume, i.Prenume, ic.CertificareId, c.NumeCertificare from Instructor_Certificare ic
    inner join Instructor i
    on ic.InstructorId = i.InstructorID
    inner join Certificare c
    on ic.CertificareId = c.CertificareID
    where ic.InstructorId = @InstructorID and ic.CertificareId = @CertificareID;
end
go

create or alter procedure Update_Instructor
    @InstructorID bigint,
    @NumeNou varchar(255),
    @PrenumeNou varchar(255)
as
begin
    if not exists(select * from Instructor where InstructorID = @InstructorID)
    begin
        raiserror('Nu exista instructorul cu ID-ul dat',16,1);
        return;
    end

    if dbo.validateText(@NumeNou) = 0
    begin
        raiserror('Numele este invalid (minim 2 caractere)',16,1);
        return;
    end

    if dbo.validateText(@PrenumeNou) = 0
    begin
        raiserror('Prenumele este invalid (minim 2 caractere)',16,1);
        return;
    end

    update Instructor
    set Nume = @NumeNou, Prenume = @PrenumeNou
    where InstructorID = @InstructorID

    print 'Instructor modificat cu succes'
end
go

create or alter procedure Update_Certificare
    @CertificareID bigint,
    @NumeCertificareNou varchar(255),
    @NivelCertificareNou varchar(255)
as
begin
    if not exists(select * from Certificare where CertificareID = @CertificareID)
    begin
        raiserror('Nu exista certificarea cu ID-ul dat',16,1);
        return;
    end

    if dbo.validateText(@NumeCertificareNou) = 0
    begin
        raiserror('Numele este invalid (minim 2 caractere)',16,1);
        return;
    end

    if dbo.validateText(@NivelCertificareNou) = 0
    begin
        raiserror('Nivelul este invalid (minim 2 caractere)',16,1);
        return;
    end

    update Certificare
    set NumeCertificare = @NumeCertificareNou, Nivel = @NivelCertificareNou
    where CertificareID = @CertificareID

    print 'Certificare modificata cu succes'
end
go

create or alter procedure Update_InstructorCertificare
    @InstructorID bigint,
    @CertificareVecheID bigint,
    @CertificareNouaID bigint
as
begin
    -- verific legătura veche
    if not exists (
        select *
        from Instructor_Certificare
        where InstructorId = @InstructorID
          and CertificareId = @CertificareVecheID
    )
    begin
        raiserror('Legatura veche nu exista',16,1);
        return;
    end

    -- verific certificarea noua
    if not exists (
        select *
        from Certificare
        where CertificareID = @CertificareNouaID
    )
    begin
        raiserror('Certificarea noua nu exista',16,1);
        return;
    end

    -- evit dublarea pk ului
    if exists (
        select *
        from Instructor_Certificare
        where InstructorId = @InstructorID
          and CertificareId = @CertificareNouaID
    )
    begin
        raiserror('Instructorul are deja aceasta certificare',16,1);
        return;
    end

    update Instructor_Certificare
    set CertificareId = @CertificareNouaID
    where InstructorId = @InstructorID
      and CertificareId = @CertificareVecheID;

    print 'Legatura actualizata cu succes';
end
go



create or alter procedure Delete_Instructor
    @InstructorID bigint
as
begin
    if not exists (select * from Instructor where InstructorID = @InstructorID)
    begin
        raiserror('Instructor inexistent',16,1);
        return;
    end

    delete from Instructor
    where InstructorID = @InstructorID;

    print 'Instructor sters cu succes'
end
go

create or alter procedure Delete_Certificare
    @CertificareID bigint
as
begin
    if not exists (select * from Certificare where CertificareID = @CertificareID)
    begin
        raiserror('Certificare inexistenta',16,1);
        return;
    end

    delete from Certificare
    where CertificareID = @CertificareID;

    print 'Certificare stearsa cu succes'
end
go

create or alter procedure Delete_InstructorCertificare
    @InstructorID bigint,
    @CertificareID bigint
as
begin
    if not exists (select * from Instructor_Certificare where InstructorID = @InstructorID and CertificareId = @CertificareID)
    begin
        raiserror('Legatura inexistenta',16,1);
        return;
    end

    delete from Instructor_Certificare
    where InstructorID = @InstructorID and CertificareId = @CertificareID;

    print 'Legatura stearsa cu succes'
end
go


create table log_instructor (
    log_id bigint identity(1,1) primary key,
    instructor_id bigint,
    nume varchar(255),
    prenume varchar(255),
    operatie varchar(10),
    data_operatie datetime default getdate(),
    sql_login sysname default suser_sname()
);
go

create table log_certificare (
    log_id bigint identity(1,1) primary key,
    certificare_id bigint,
    nume_certificare varchar(255),
    nivel varchar(255),
    operatie varchar(10),
    data_operatie datetime default getdate(),
    sql_login sysname default suser_sname()
);
go

create table log_instructor_certificare (
    log_id bigint identity(1,1) primary key,
    instructor_id bigint,
    certificare_id bigint,
    operatie varchar(10),
    data_operatie datetime default getdate(),
    sql_login sysname default suser_sname()
);
go

create trigger trg_instructor_update
on Instructor
after update
as
begin
    insert into log_instructor (instructor_id, nume, prenume, operatie)
    select InstructorID, Nume, prenume, 'update'
    from deleted;
end
go

create trigger trg_instructor_delete
on Instructor
after delete
as
begin
    insert into log_instructor (instructor_id, nume, prenume, operatie)
    select InstructorID, Nume, prenume, 'delete'
    from deleted;
end
go

create trigger trg_certificare_update
on Certificare
after update
as
begin
    insert into log_certificare (certificare_id, nume_certificare, nivel, operatie)
    select CertificareID, NumeCertificare, Nivel, 'update'
    from deleted;
end
go

create trigger trg_certificare_delete
on Certificare
after delete
as
begin
    insert into log_certificare (certificare_id, nume_certificare, nivel, operatie)
    select CertificareID, NumeCertificare, Nivel, 'delete'
    from deleted;
end
go

create or alter trigger trg_instructor_certificare_update
on instructor_certificare
after update
as
begin
    insert into log_instructor_certificare (instructor_id, certificare_id, operatie)
    select instructorid, certificareid, 'update'
    from deleted;
end
go

create or alter trigger trg_instructor_certificare_delete
on instructor_certificare
after delete
as
begin
    insert into log_instructor_certificare (instructor_id, certificare_id, operatie)
    select instructorid, certificareid, 'delete'
    from deleted;
end
go

create or alter view vw_instructor_certificari
as
select
    i.InstructorID,
    i.Nume,
    i.Prenume,
    c.CertificareID,
    c.NumeCertificare,
    c.Nivel
from Instructor i
join Instructor_Certificare ic
    on i.InstructorID = ic.InstructorId
join Certificare c
    on ic.CertificareId = c.CertificareID;
go

create index ix_instructor_nume_prenume
on Instructor (Nume, Prenume);
go

create index ix_certificare_nume_nivel
on Certificare (NumeCertificare, Nivel);
go

create index ix_instructor_certificare_id
on Instructor_Certificare(InstructorId, CertificareId)
go

select * from vw_instructor_certificari
where Nume = 'Barbu' and Prenume = 'Mihai'

select * from vw_instructor_certificari
where NumeCertificare = 'Certificare Dresaj 1' and Nivel = 'Incepator'

create or alter view vw_certificari_indexate
as
select
    CertificareID,
    NumeCertificare,
    Nivel
from Certificare;
go

select * from vw_certificari_indexate
where NumeCertificare='Certificare Dresaj 1' and Nivel='Incepator'

exec Create_Instructor 'gigi', 'gigel';

exec Update_Instructor 11, 'barosanu', 'nelson'

exec Read_Instructor 11

exec Delete_Instructor 1

exec Create_Certificare 'certificare1100','avansattt'

exec Update_Certificare 12, 'certificare100000000', 'incepator'

exec Read_Certificare 12

exec Delete_Certificare 10

exec Create_InstructorCertificare 7, 13

exec Create_Instructor 'preda', 'marin';

exec Read_Instructor 12

exec Update_Instructor 12, 'slavici', 'ioan'

exec Delete_Instructor 12

exec Create_Certificare 'certificare_profi', 'expert'

exec Read_Certificare 16

exec Update_Certificare 16, 'certificare_inter', 'intermediar'

exec Delete_Certificare 16

exec Create_InstructorCertificare 9, 4

exec Read_InstructorCertificare 9, 4

exec Update_InstructorCertificare 9, 4, 8

exec Delete_InstructorCertificare 9, 8



