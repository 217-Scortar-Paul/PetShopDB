create database practic;

use practic;

create table persoane(
    persoana_id bigint identity(1,1) primary key,
    nume varchar(255) not null,
    prenume varchar(255) not null,
    data_nasterii date not null,
    email varchar(255) not null,
    tara varchar(255) not null
);

create table sali_sport(
    sala_id bigint identity(1,1) primary key,
    nume varchar(255) not null,
    descriere varchar(255) not null,
    adresa varchar(255) not null,
    nr_tel varchar(20) not null unique,
    website varchar(255) not null unique,
    dimensiune varchar(255) not null check (dimensiune='mica' or dimensiune='medie' or dimensiune='mare')
);

create table evaluari(
    persoana_id bigint references persoane(persoana_id),
    sala_id bigint references sali_sport(sala_id),
    nota float check (nota>=1 and nota<=5),
    comentariu varchar(255) not null,
    primary key(persoana_id,sala_id)
);

create table activitati_sportive(
    activitate_id bigint identity(1,1) primary key,
    nume varchar(255) not null unique,
    descriere varchar(255) not null
);

create table sala_activitate(
    sala_id bigint references sali_sport(sala_id),
    activitate_id bigint references activitati_sportive(activitate_id),
    primary key(sala_id, activitate_id)
);

insert into persoane (nume, prenume, data_nasterii, email, tara)
values ('nume1','prenume1','2000-01-10','nume1@email.com','Pakistan'),
       ('nume2','prenume2','2003-02-12','nume2@email.com','Romania'),
       ('nume3','prenume3','1996-10-09','nume3@email.com','Germania');

insert into sali_sport (nume, descriere, adresa, nr_tel, website, dimensiune)
values ('nume1','sala de sport smechera', 'strada unirii 21','0788765283','www.sala_smechera.ro','mare'),
       ('nume2','sala de sport mai putin smechera', 'strada bobalnei 1','0712365283','www.sala.ro','mica'),
       ('nume3','sala de sport', 'strada arges 21','0788765098','www.sala_medie.ro','medie');

insert into evaluari (persoana_id, sala_id, nota, comentariu)
values (1,3,3.2,'murdara'),
       (1,1,5,'wow'),
       (2,2,4.3,'ok'),
       (3,1,4.6,'fain');

insert into activitati_sportive (nume, descriere)
values ('tenis de camp','descriere1'),
       ('darts','descriere2'),
        ('volei','descriere3');

insert into sala_activitate (sala_id, activitate_id)
values (1,1),
       (2,3),
       (3,2);

create or alter procedure AdaugaEvaluare
    @PersoanaID bigint,
    @SalaID bigint,
    @Comentariu varchar(255),
    @Nota float
as
begin
    if exists(select * from evaluari where sala_id=@SalaID and persoana_id=@PersoanaID)
    begin
        update evaluari set comentariu=@Comentariu, nota=@Nota where sala_id=@SalaID and persoana_id=@PersoanaID
        return;
    end

    insert into evaluari (persoana_id, sala_id, nota, comentariu)
    values (@PersoanaID,@SalaID,@Nota,@Comentariu);
end

exec AdaugaEvaluare 1,1,'aaaaaa',3

exec AdaugaEvaluare 3,3,'meh',2

exec AdaugaEvaluare 2,5,'meh',2

select * from evaluari;

exec AdaugaEvaluare 3, 2, 'bbbbbbbbbbbb', 1.2

create or alter view vw_primele_3_sali
as
select top 3
    s.nume,
    s.adresa,
    count(sa.sala_id) as nr_activitati
from sali_sport s
inner join sala_activitate sa
on s.sala_id = sa.sala_id
inner join activitati_sportive a
on sa.activitate_id = a.activitate_id
group by s.nume, s.adresa
having count(sa.sala_id)>=1
order by count(sa.sala_id) desc

insert into sala_activitate (sala_id, activitate_id)
values (1,2);

insert into sali_sport (nume, descriere, adresa, nr_tel, website, dimensiune)
values ('nume4','sala de sporttt', 'strada pitesti 21','0712765098','www.salaaaa.ro','mica');

insert into sali_sport (nume, descriere, adresa, nr_tel, website, dimensiune)
values ('nume5','sala de sporttt555', 'strada bucuresti 12','0712765099','www.salaaaa55555.ro','mare');

insert into sala_activitate (sala_id, activitate_id)
values (4,1),
       (4,2),
       (4,3);

insert into sala_activitate (sala_id, activitate_id)
values (3,1);

insert into activitati_sportive (nume, descriere)
values ('fotbal','asdasdad'),
       ('bowling','lklklklk');

insert into sala_activitate (sala_id, activitate_id)
values (1,5),
       (3,4);

select *
from dbo.vw_primele_3_sali;