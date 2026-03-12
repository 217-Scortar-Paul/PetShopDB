use Seminar2
go

create or alter procedure InsertSectiune @nume varchar(255), @descriere varchar(255)
as
begin
    insert into Sectiune(nume, descriere)
    values (@nume,@descriere)
end
go

exec InsertSectiune 'sectiune_test','alabala'

-- select * from Sectiune

create or alter procedure UpdateVizitator @cod_v int, @email_nou varchar(255)
as
begin
    update Vizitator
    set email=@email_nou
    where cod_v=@cod_v
end
go

exec UpdateVizitator 1,'emailnou@email.com'

-- select * from Vizitator;

create or alter procedure VizitatoriCuNote
as
begin
    select V.nume, V.email, COUNT(N.cod_a) nr_note from Vizitator V
    inner join Nota N
    on V.cod_v=N.cod_v
    group by V.nume, V.email
    having count(N.cod_a) > 0
end
go

exec VizitatoriCuNote

create or alter procedure InsertCategorie @nume varchar(255)
as
begin
    if exists(select 1 from CategorieVizitator where nume=@nume)
    begin
        raiserror ('Categoria %s deja exista',16,1,@nume)
    end
    else
    begin
        insert into CategorieVizitator (nume) values (@nume)
    end
end
go

exec InsertCategorie 'categoria 100'

-- select * from CategorieVizitator

create or alter procedure InsertAtractie @nume varchar(255), @descriere varchar(255), @varsta_min int, @nume_sectiune varchar(255)
as
begin
    if not exists(select S.nume from Atractii A inner join Sectiune S on A.cod_s=S.cod_s where S.nume=@nume_sectiune)
    begin
        insert into Sectiune (nume, descriere) values (@nume_sectiune,'descriere implcita');
    end
    declare @cod_sectiune int
    select @cod_sectiune=cod_s from Sectiune where @nume_sectiune=nume;
    insert into Atractii (nume, descriere, varsta_min, cod_s) values (@nume,@descriere,@varsta_min,@cod_sectiune)
end
go

exec InsertAtractie 'atractie 1', 'jhdsbfksdhfjh', 15, 'shdbfshdfkjdshfkjsndf'
exec InsertAtractie 'atractie 100', 'asaa', 15, 'Copii'


-- select *
-- from Sectiune;

-- select *
-- from Atractii;

