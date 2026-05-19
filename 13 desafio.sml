fun get_nth_int (xs : int list, n : int) =
    if n = 1 then
        hd(xs)
    else
        get_nth_int(tl(xs), n-1);
fun is_leap_year (year : int) =
    (year mod 400 = 0) orelse
    ((year mod 4 = 0) andalso (year mod 100 <> 0));

fun reasonable_date (date : int*int*int) =
    let
        val year = #1(date)
        val month = #2(date)
        val day = #3(date)

        val days_in_month =
            if is_leap_year(year) then
                [31,29,31,30,31,30,31,31,30,31,30,31]
            else
                [31,28,31,30,31,30,31,31,30,31,30,31]
    in
        year > 0 andalso
        month >= 1 andalso month <= 12 andalso
        day >= 1 andalso
        day <= get_nth_int(days_in_month, month)
    end;



reasonable_date(2024,2,29);  
reasonable_date(2023,2,29); 
reasonable_date(1900,2,29);     
reasonable_date(2000,2,29);
reasonable_date(2026,4,31);  