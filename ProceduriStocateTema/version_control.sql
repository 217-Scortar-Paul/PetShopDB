use PetShop;
go

create or alter procedure ChangeVersion @TargetVersion int
as
begin
    declare @CurrentVersion int

    select @CurrentVersion=versiune_curenta from Versiuni
    where cod_v=1

    if @TargetVersion < 0 or @TargetVersion > 5
    begin
        print 'Eroare: Versiune invalida! Alege intre 0 si 5.';
        return;
    end

    if @CurrentVersion=@TargetVersion
    begin
        print 'Baza de date este deja la versiunea ' + cast(@TargetVersion as varchar);
        return;
    end

    print 'Schimbare de la versiunea ' + cast(@CurrentVersion as varchar) +
          ' la versiunea ' + cast(@TargetVersion as varchar)

    while @CurrentVersion < @TargetVersion
    begin
        set @CurrentVersion = @CurrentVersion + 1

        if @CurrentVersion = 1
            exec ModifyAnimalPriceTypeToBigInt
        else if @CurrentVersion = 2
            exec AddDefaultConstraintToTextRecenzie
        else if @CurrentVersion = 3
            exec CreateTableMagazine
        else if @CurrentVersion = 4
            exec AddColumnLocatieToFurnizor
        else if @CurrentVersion = 5
            exec RemoveFKConstraintToTipProdusIdInProdus
    end

    while @CurrentVersion > @TargetVersion
    begin
        if @CurrentVersion = 1
            exec ModifyAnimalPriceTypeToInt
        else if @CurrentVersion = 2
            exec RemoveDefaultConstraintFromTextRecenzie
        else if @CurrentVersion = 3
            exec RemoveTableMagazine
        else if @CurrentVersion = 4
            exec RemoveColumnLocatieFromFurnizor
        else if @CurrentVersion = 5
            exec AddFKConstraintToTipProdusIdInProdus

        set @CurrentVersion = @CurrentVersion - 1
    end



    print 'Baza de date este acum la versiunea ' + cast(@TargetVersion as varchar)
end
go

select * from Versiuni

exec ChangeVersion 0

exec ChangeVersion 1

exec ChangeVersion 2

exec ChangeVersion 3

exec ChangeVersion 4

exec ChangeVersion 5

exec ChangeVersion 6

