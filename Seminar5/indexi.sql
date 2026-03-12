use Seminar2
go

create index IX_CategorieVizitator_nume_asc on CategorieVizitator
(nume asc);

select * from CategorieVizitator
where nume='pensionari' or nume='copii'

create index IX_Sectiune_nume_asc_descriere_asc on Sectiune
(nume asc, descriere asc);

select * from Sectiune
where nume like '[C]%'

insert into Sectiune (nume, descriere)
values ('asdn','asdasdasdasd');

select * from Sectiune
where nume like '%_n'
