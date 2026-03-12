use Seminar2;
go

create function GetCategoryIDByName(@nume varchar(255))
returns int as
begin
    declare @codCategorie int;
    select @codCategorie=C.cod_c from CategorieVizitator C
    where C.nume = @nume;
    return @codCategorie;
end
go

-- print dbo.GetCategoryIDByName ('categoria 100');

create function GetSectiuni (@litera varchar(1))
returns table as
return
    select * from Sectiune
    where nume like '%' + @litera and nume like '%__%';
go


insert into Sectiune(nume,descriere)
values ('a','asd');

insert into Sectiune(nume,descriere)
values ('ba','asd');

select * from Seminar2.dbo.GetSectiuni ('a');

create view vw_GetCategoriiByName
as
    select * from CategorieVizitator
    where nume='pensionari' or nume='copii';
go

insert into CategorieVizitator (nume)
values ('pensionari');

select * from vw_GetCategoriiByName;

create view vw_GetSectiuniStartingWithC
as
    select * from Sectiune
    where nume like 'C%';
go

select * from vw_GetSectiuniStartingWithC;

create view vw_GetNumeNotaNumeAtractie
as
    select V.nume as NumeVizitator, N.nota as Nota, A.nume as NumeAtractie from Nota N
    inner join Vizitator V
    on N.cod_v=V.cod_v
    inner join Atractii A
    on N.cod_a=A.cod_a
go

select * from vw_GetNumeNotaNumeAtractie;

create trigger EliminareCategorie
on CategorieVizitator
instead of delete
as
begin
    raiserror ('Stergerea categoriilor nu este permisa!',16,1);
end
go

-- delete from CategorieVizitator
-- where nume='pensionari'

use PetShop;

create trigger AdaugareAngajat
on Angajat
instead of insert
as
begin
    raiserror ('Nu se mai pot face angajari!',16,1);
end
go

insert into Angajat (Nume, Prenume, Rol)
values ('as','asd','asffg');





