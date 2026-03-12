create database Seminar6_V1
go

use Seminar6_V1
go

create table TipTren(
    tip_id bigint identity(1,1) primary key,
    descriere varchar(255) not null
);

create table Tren(
    tren_id bigint identity(1,1) primary key,
    nume varchar(255) not null,
    tip_id bigint not null,
    foreign key (tip_id) references TipTren(tip_id)
);

create table Statie(
    statie_id bigint identity(1,1) primary key,
    nume varchar(255) not null
);

create table Ruta(
    ruta_id bigint identity(1,1) primary key,
    nume varchar(255) not null,
    tren_id bigint not null,
    foreign key (tren_id) references Tren(tren_id)
);

create table Ruta_Statie(
    ruta_id bigint not null,
    statie_id bigint not null,
    ora_plecare time not null,
    ora_sosire time not null,
    primary key (ruta_id,statie_id),
    foreign key (ruta_id) references Ruta(ruta_id),
    foreign key (statie_id) references Statie(statie_id)
);

insert into TipTren(descriere)
values ('tren rapid'),
       ('tren lent'),
       ('tren fulger')

insert into Tren (nume, tip_id)
values ('cfr 1907',2),
       ('mocanita', 2),
       ('thomas', 1),
       ('japonezu', 3);

insert into Statie (nume)
values ('cluj-napoca'),
       ('dej'),
       ('huedin'),
       ('oradea'),
       ('bistrita');

insert into Ruta (nume, tren_id)
values ('ruta1', 4),
       ('ruta2', 2),
       ('ruta3', 1),
       ('ruta4', 3);

alter table Ruta add constraint UQ_Ruta_Nume UNIQUE (nume)

insert into Ruta_Statie(ruta_id, statie_id, ora_plecare, ora_sosire)
values (1, 6, '03:51','03:11'),
       (1, 7, '07:00', '6:21'),
       (2, 6, '12:26', '12:00'),
       (2, 8, '15:45', '16:24'),
       (2, 9, '12:11', '11:27'),
       (3, 10, '10:00', '9:20'),
       (4, 7, '12:23', '10:29');

create or alter procedure AdaugareStatie
    @ruta_id bigint,
    @statie_id bigint,
    @ora_sosirii time,
    @ora_plecarii time
as
begin
    if exists(select * from Ruta_Statie where ruta_id = @ruta_id and statie_id = @statie_id)
    begin
        update Ruta_Statie
        set ora_sosire = @ora_sosirii, ora_plecare = @ora_plecarii
        where ruta_id = @ruta_id and statie_id = @statie_id
        return;
    end

    insert into Ruta_Statie (ruta_id, statie_id, ora_plecare, ora_sosire)
    values (@ruta_id, @statie_id, @ora_plecarii, @ora_sosirii);

end

exec AdaugareStatie 1,6,'3:21','3:41'

exec AdaugareStatie 1,10,'3:21','3:41'