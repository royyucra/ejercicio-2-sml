fun contains (x : int, xs : int list) =
    if null xs then
        false
    else
        hd(xs) = x orelse contains(x, tl(xs));

fun remove_duplicates (xs : int list) =
    if null xs then
        []
    else if contains(hd(xs), tl(xs)) then
        remove_duplicates(tl(xs))
    else
        hd(xs) :: remove_duplicates(tl(xs));

fun number_in_months_challenge (dates : (int*int*int) list,
                                months : int list) =
    number_in_months(dates, remove_duplicates(months));

fun dates_in_months_challenge (dates : (int*int*int) list,
                               months : int list) =
    dates_in_months(dates, remove_duplicates(months));


number_in_months_challenge(
[(2022,5,10),(2023,5,20),(2024,7,1)],
[5,5,7]);