fun dates_in_months (dates : (int*int*int) list,
                     months : int list) =
    if null months then
        []
    else
        dates_in_month(dates, hd(months)) @
        dates_in_months(dates, tl(months));

dates_in_months(
[(2022,5,10),
 (2023,3,20),
 (2024,5,1),
 (2025,7,8)],
[5,7]);