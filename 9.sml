fun what_month (day : int) =
    let
        val months =
        [31,28,31,30,31,30,
         31,31,30,31,30,31]
    in
        number_before_reaching_sum(day, months) + 1
    end;

what_month(1);
what_month(31);
what_month(32);
what_month(60);
what_month(365);