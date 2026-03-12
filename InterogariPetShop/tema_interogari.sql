use PetShop;


-- Numele clientilor si totalul de bani cheltuiti
select C.Nume, V.Total from Client C
inner join Vanzare V
on C.ClientID=V.ClientID


-- Data vanzarii, denumirea produsului si denumirea tipului de produs
-- a produselor de tip hrana vandute
select V.DataVanzarii,P.Denumire,TP.Denumire from Vanzare V
inner join DetaliiVanzare DV
on V.VanzareID=DV.VanzareID
inner join Produs P
on DV.ProdusID=P.ProdusID
inner join TipProdus TP
on P.TipProdusID=TP.TipProdusID
where TP.Denumire='Hrana'


--numele unui vanzator si numarul de produse vandute
select A.Rol, A.Nume, SUM(DV.Cantitate) cantitate from Angajat A
inner join Vanzare V
on A.AngajatID=V.AngajatID
inner join DetaliiVanzare DV
on V.VanzareID=DV.VanzareID
group by A.Rol, A.Nume
having sum(DV.Cantitate) > 1 and A.Rol='vanzator'


--afiseaza numele furnizorilor care au furnizat mai mult de un produs
-- si numarul de produse distincte furnizate
select F.Nume, COUNT(FP.ProdusID) nr_produse from Furnizor F
inner join Furnizor_Produs FP
on F.FurnizorID=FP.FurnizorID
inner join Produs P
on FP.ProdusID=P.ProdusID
group by F.Nume
having count(FP.ProdusID) > 1


-- toate speciile afisate o singura data care au un animal care costa
-- cel putin 500 si media de pret a fiecarei specii
select distinct S.Nume, AVG(A.Pret) pret_mediu from Animal A
inner join Rasa R
on A.RasaID = R.RasaID
inner join Specie S
on R.SpecieID=S.SpecieID
where A.Pret>=500
group by S.Nume


-- fiecare rol afisat o singura data impreuna cu nr total de vanzari
-- a fiecarui rol
select distinct A.Rol, count(V.AngajatID) nr_vanzari from Angajat A
inner join Vanzare V
on A.AngajatID = V.AngajatID
group by A.Rol


-- numele clientilor care au dat recenzie la jucarie mingiuta si textul recenziei
select C.Nume, P.Denumire, R.TextRecenzie from Recenzie R
inner join Produs P
on R.ProdusID=P.ProdusID
inner join Client C
on R.ClientID=C.ClientID
where P.Denumire='Jucarie mingiuta'


-- toate produsele furnizate de MaxiPet SRL
select F.Nume, P.Denumire from Furnizor F
inner join Furnizor_Produs FP
on F.FurnizorID = FP.FurnizorID
inner join Produs P
on FP.ProdusID = P.ProdusID
where F.Nume='MaxiPet SRL'


-- numele animalului, denumirea rasei si numele si prenumele stapanului fiecarui animal
select A.Nume, R.Denumire, C.Nume, C.Prenume from Animal A
inner join Client C
on A.ClientID=C.ClientID
inner join Rasa R
on A.RasaID=R.RasaID


-- numele si prenumele clientului impreuna cu data de nastere a animalului sau,
-- daca data de nastere a animalului este dupa 1 ianuarie 2023
select C.Nume, C.Prenume, A.DataNasterii from Client C
left join Animal A
on C.ClientID = A.ClientID
where A.DataNasterii>'2023-01-01'
