create database exemplu_practic3;

use exemplu_practic3;

create table tari(
    tara_id bigint identity(1,1) primary key,
    nume varchar(255) not null
);

create table soiuri(
    soi_id bigint identity(1,1) primary key,
    nume varchar(255) not null,
    calitate varchar(255) not null check (calitate='superioara' or calitate='inferioara' or calitate='medie')
);

create table vinuri(
    vin_id bigint identity(1,1) primary key,
    denumire varchar(255) not null,
    descriere varchar(255) not null,
    an int,
    tara_id bigint references tari(tara_id),
    soi_id bigint references soiuri(soi_id)
);

create table somelieri(
    somelier_id bigint identity(1,1) primary key,
    nume varchar(255) not null,
    nr_tel varchar(255) unique not null,
    email varchar(255) unique not null
);

create table somelier_vin(
    somelier_id bigint references somelieri(somelier_id),
    vin_id bigint references vinuri(vin_id),
    comentariu varchar(255) not null,
    primary key (somelier_id,vin_id)
)

insert into tari (nume) values
('Romania'),
('Franta'),
('Italia'),
('Spania');

insert into soiuri (nume, calitate) values
('Cabernet Sauvignon', 'superioara'),
('Merlot', 'medie'),
('Chardonnay', 'superioara'),
('Sauvignon Blanc', 'medie'),
('Feteasca Neagra', 'superioara');

insert into vinuri (denumire, descriere, an, tara_id, soi_id) values
('Vin Rosu Sec', 'Vin rosu cu aroma intensa', 2018, 1, 1),
('Vin Alb Demisec', 'Vin alb fructat', 2020, 2, 3),
('Vin Rose', 'Vin proaspat si usor', 2019, 3, 2),
('Vin Alb Sec', 'Vin alb cu aciditate ridicata', 2021, 4, 4),
('Vin Traditional', 'Vin romanesc autentic', 2017, 1, 5);

insert into somelieri (nume, nr_tel, email) values
('Popescu Andrei', '0723123456', 'andrei.popescu@email.com'),
('Ionescu Maria', '0734567890', 'maria.ionescu@email.com'),
('Georgescu Mihai', '0745678901', 'mihai.georgescu@email.com');

insert into somelier_vin (somelier_id, vin_id, comentariu) values
(1, 1, 'Vin echilibrat, potrivit pentru carne rosie'),
(1, 3, 'Foarte bun pentru mese usoare'),
(2, 2, 'Arome fine, bine structurat'),
(2, 4, 'Proaspat si racoritor'),
(3, 5, 'Excelent, specific traditiei romanesti');

create or alter procedure AdaugaComentariu
    @Vin bigint,
    @Somelier bigint,
    @Comentariu varchar(255)
as
begin
    if exists(select * from somelier_vin where vin_id=@Vin and somelier_id=@Somelier)
    begin
        update somelier_vin set comentariu=@Comentariu where vin_id=@Vin and somelier_id=@Somelier
        return;
    end

    insert into somelier_vin (somelier_id, vin_id, comentariu)
    values (@Somelier, @Vin,@Comentariu);
end

exec AdaugaComentariu 2,2,'mediocru'

create function NrComentariiDiferitDe2()
returns table
as
return
(
    select v.denumire, count(sv.comentariu) as nr_comentarii
    from vinuri v
    left join somelier_vin sv
    on v.vin_id = sv.vin_id
    group by v.denumire
    having count(sv.comentariu) <> 2
)

select * from dbo.NrComentariiDiferitDe2()

insert into somelier_vin (somelier_id, vin_id, comentariu)
values (1,2,'meh');