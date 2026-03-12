create database exemplu_practic2;

use exemplu_practic2;

create table producatori(
    producator_id bigint identity(1,1) primary key,
    nume varchar(255) not null,
    site varchar(255) not null
);

create table tipuri_desert(
    tip_id bigint identity(1,1) primary key,
    nume varchar(255) not null
);

create table deserturi(
    desert_id bigint identity(1,1) primary key,
    nume varchar(255) not null,
    mod_preparare varchar(255) not null,
    pret float,
    nr_calorii bigint,
    producator_id bigint references producatori(producator_id),
    tip_id bigint references tipuri_desert(tip_id)
);

create table clienti(
    client_id bigint identity(1,1) primary key,
    nume varchar(255) not null,
    email varchar(255) not null,
    data_nasterii date not null
);

create table client_desert(
    client_id bigint references clienti(client_id),
    desert_id bigint references deserturi(desert_id),
    cantitate int,
    primary key (client_id,desert_id)
);

insert into producatori (nume, site) values
('Sweet Factory', 'https://sweetfactory.ro'),
('Dessert Art', 'https://dessertart.com'),
('Cake House', 'https://cakehouse.ro');

insert into tipuri_desert (nume) values
('Tort'),
('Prajitura'),
('Inghetata'),
('Desert vegan');

insert into deserturi (nume, mod_preparare, pret, nr_calorii, producator_id, tip_id) values
('Tort de ciocolata', 'Coacere la cuptor', 25.5, 450, 1, 1),
('Cheesecake', 'Racire', 18.0, 380, 2, 2),
('Inghetata vanilie', 'Congelare', 10.0, 200, 3, 3),
('Brownie vegan', 'Coacere', 15.75, 300, 1, 4);

insert into clienti (nume, email, data_nasterii) values
('Popescu Ana', 'ana.popescu@gmail.com', '1998-05-12'),
('Ionescu Mihai', 'mihai.ionescu@yahoo.com', '1995-11-23'),
('Georgescu Maria', 'maria.georgescu@outlook.com', '2000-02-08');

insert into clienti (nume, email, data_nasterii)
values ('Andrei Mihai','andrei@email.com', '2005-12-12');

insert into client_desert (client_id, desert_id, cantitate)
values (4,2,7);

insert into client_desert (client_id, desert_id, cantitate) values
(1, 1, 2),  -- Ana cumpără 2 torturi de ciocolată
(1, 3, 1),  -- Ana cumpără 1 înghețată
(2, 2, 3),  -- Mihai cumpără 3 cheesecake-uri
(3, 1, 1),  -- Maria cumpără 1 tort de ciocolată
(3, 4, 2);  -- Maria cumpără 2 brownie vegane

create or alter procedure AdaugaDesertLaClient
    @DesertID bigint,
    @ClientID bigint,
    @Cantitate int
as
begin
    if exists(select * from client_desert where client_id=@ClientID and desert_id=@DesertID)
    begin
        update client_desert set cantitate=@Cantitate where desert_id=@DesertID and client_id=@ClientID
        return;
    end

    insert into client_desert (client_id, desert_id, cantitate)
    values (@ClientID, @DesertID, @Cantitate);
end
go;

create or alter function AfisareClientiCuA()
returns table
as
return
(
    select
        p.nume   as nume_producator,
        d.nume   as nume_desert,
        d.nr_calorii,
        cd.cantitate,
        c.nume   as nume_client
    from clienti c
    inner join client_desert cd on c.client_id = cd.client_id
    inner join deserturi d on cd.desert_id = d.desert_id
    inner join producatori p on d.producator_id = p.producator_id
    where c.nume like 'A%'
);

exec AdaugaDesertLaClient 1, 1, 6;

select * from dbo.AfisareClientiCuA();
