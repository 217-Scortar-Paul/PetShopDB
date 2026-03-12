create database exemplu_practic4;

use exemplu_practic4;

create table orase(
    oras_id bigint identity(1,1) primary key,
    regiune varchar(255) not null,
    tara varchar(255) not null
);

create table tipuri_competitie(
    tip_id bigint identity(1,1) primary key,
    denumire varchar(255) not null,
    descriere varchar(255) not null
);

create table participanti(
    participant_id bigint identity(1,1) primary key,
    nume varchar(255) not null,
    prenume varchar(255) not null,
    gen varchar(5) not null check (gen='F' or gen='M'),
    data_nastere date not null
)

create table competitii(
    competitie_id bigint identity(1,1) primary key,
    denumire varchar(255) not null,
    data_incepere date not null,
    data_finalizare date not null,
    tip_id bigint references tipuri_competitie(tip_id),
    oras_id bigint references orase(oras_id)
);

create table participant_competitie(
    participant_id bigint references participanti(participant_id),
    competitie_id bigint references competitii(competitie_id),
    taxa int not null,
    loc_obtinut int not null,
    primary key (participant_id,competitie_id)
);

insert into orase (regiune, tara)
values ('moldova','romania'),
       ('california', 'usa');

insert into participanti (nume, prenume, gen, data_nastere)
values ('marius','gigi','M','1996-10-23'),
       ('alexia','georgina','F','2002-12-12');

insert into tipuri_competitie (denumire, descriere)
values ('tip1','asaasas'),
       ('tip2','agagagag');

insert into competitii (denumire, data_incepere, data_finalizare, tip_id, oras_id)
values ('denumire1','2024-01-01','2024-02-10',3,1),
       ('denumire2','2019-01-01','2021-02-02',4,2);

create or alter procedure AdaugaParticipantCompetitie
    @Participant bigint,
    @Competitie bigint,
    @Taxa int,
    @LocObtinut int
as
begin
    if exists(select * from participant_competitie where participant_id=@Participant and competitie_id=@Competitie)
    begin
        update participant_competitie set taxa=@Taxa ,loc_obtinut=@LocObtinut where participant_id=@Participant and competitie_id=@Competitie
        return;
    end

    insert into participant_competitie (participant_id, competitie_id, taxa, loc_obtinut) values (@Participant,@Competitie,@Taxa,@LocObtinut);
end

exec AdaugaParticipantCompetitie 1,2,300,2

create view CompetitiiCuMaxSpectatori
as
select c.denumire
from competitii c
join participant_competitie pc
    on c.competitie_id = pc.competitie_id
group by c.competitie_id, c.denumire
having count(*) >= all (
    select count(*)
    from participant_competitie
    group by competitie_id
);


select * from CompetitiiCuMaxSpectatori;