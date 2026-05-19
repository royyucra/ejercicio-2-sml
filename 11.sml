fun oldest (xs : (int*int*int) list) =
    if null xs then
        NONE
    else if null(tl(xs)) then
        SOME(hd(xs))
    else
        let
            val oldest_rest = oldest(tl(xs))
        in
            if is_older(hd(xs), valOf(oldest_rest)) then
                SOME(hd(xs))
            else
                oldest_rest
        end;

oldest([]);

oldest([(2022,5,10)]);

oldest([(2022,5,10),
        (2020,3,1),
        (2024,1,20)]);