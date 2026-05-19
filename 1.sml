fun is_older (d1 : int*int*int, d2 : int*int*int) =
    if #1(d1) < #1(d2) then
        true
    else if #1(d1) > #1(d2) then
        false
    else
        if #2(d1) < #2(d2) then
            true
        else if #2(d1) > #2(d2) then
            false
        else
            #3(d1) < #3(d2);

is_older((2022,5,10), (2022,5,20));
is_older((2022,5,20), (2022,5,20));