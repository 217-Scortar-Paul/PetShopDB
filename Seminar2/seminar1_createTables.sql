-- create database Seminar2;

use Seminar2;

create table CategorieVizitator(
	cod_c int identity(1,1) unique,
	nume varchar(255) not null,
	primary key(cod_c)
);

create table Vizitator(
    cod_v int identity(1,1) unique,
    nume varchar(255) not null,
    email varchar(255) not null,
    cod_c int,
    primary key(cod_v),
    foreign key(cod_c) references CategorieVizitator(cod_c)
);

create table Sectiune(
    cod_s int identity(1,1) unique,
    nume varchar(255) not null,
    descriere varchar(255) not null,
    primary key(cod_s)
)

create table Atractii(
    cod_a int identity(1,1) unique,
    nume varchar(255) not null,
    descriere varchar(255) not null,
    varsta_min int,
    cod_s int,
    primary key (cod_a),
    foreign key (cod_s) references Sectiune(cod_s)
)

create table Nota(
    cod_a int,
    cod_v int,
    nota float not null check(nota>=1 and nota<=10)
    primary key (cod_a,cod_v),
    foreign key (cod_a) references Atractii(cod_a),
    foreign key (cod_v) references Vizitator(cod_v)
)