use Seminar2

insert into Sectiune (nume, descriere)
values ('Sectiune de groaza','te sperii de te c*ci pe tine'),
       ('Sectiune de copii','potrivit pentru copii sub 12 ani'),
       ('Sectiune3','descriere sectiune3'),
       ('Sectiune4','descriere sectiune4'),
       ('Sectiune5','descriere sectiune5'),
       ('Sectiune6','descriere sectiune6'),
       ('Sectiune7','descriere sectiune7');

INSERT INTO CategorieVizitator (nume)
VALUES ('categoria 1'),
       ('categoria 2'),
       ('categoria 3'),
       ('categoria 4'),
       ('categoria 5'),
       ('categoria 6'),
       ('categoria 7');


INSERT INTO Vizitator (nume, email, cod_c)
VALUES ('Denisa', 'denisa@gmail.com', 1),
       ('Raul', 'raul@gmail.com', 2),
       ('Alexia', 'alexia@gmail.com', 3),
       ('David', 'david@gmail.com', 4),
       ('Paul', 'paul@gmail.com', 1),
       ('Tatiana', 'tatiana@gmail.com', 7),
       ('Vasile', 'vasile@gmail.com',5);

INSERT INTO Atractii(nume, descriere, varsta_min, cod_s)
VALUES ('Carousel','descriere 1', 8, 2),
       ('Casa Groazei', 'descriere 2', 12, 1),
       ('Roaler Coaster', 'descriere 3', 16,3),
       ('Space Ship', 'descriere 4', 12, 4),
       ('Pirate Ship', 'descriere 5', 12, 5),
       ('OZN', 'descriere 6', 16, 4),
       ('The Drop', 'descriere 7',16,7);

INSERT INTO Nota(cod_a,cod_v,nota)
VALUES
(1,1,8.0),
(2,1,8.8),
(3,2,9.2),
(4,5,8.6),
(5,7,6.7),
(6,3,7.8),
(7,4,8.9);


