fun get_nth (xs : string list, n : int) =
    if n = 1 then
        hd(xs)
    else
        get_nth(tl(xs), n-1);

get_nth(["hola","adios","sml"],1);
get_nth(["hola","adios","sml"],2);
get_nth(["hola","adios","sml"],3);