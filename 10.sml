fun month_range (day1 : int, day2 : int) =
    if day1 > day2 then
        []
    else
        what_month(day1) ::
        month_range(day1 + 1, day2);

month_range(31,34);
month_range(58,62);
month_range(365,365);
month_range(10,5);