fun dates_in_month (dates : (int*int*int) list,
                    month : int) =
    if null dates then
        []
    else
        if #2(hd(dates)) = month then
            hd(dates) :: dates_in_month(tl(dates), month)
        else
            dates_in_month(tl(dates), month);

dates_in_month(
[(2022,5,10),
 (2023,3,20),
 (2024,5,1),
 (2025,7,8)],
5);