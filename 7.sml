fun date_to_string (date : int*int*int) =
    let
        val months =
        ["Enero","Febrero","Marzo","Abril",
         "Mayo","Junio","Julio","Agosto",
         "Septiembre","Octubre","Noviembre","Diciembre"]
    in
        Int.toString(#3(date)) ^ ", " ^
        get_nth(months, #2(date)) ^
        " de " ^
        Int.toString(#1(date))
    end;

date_to_string(2026,1,20);
date_to_string(2024,12,25);
