fun number_before_reaching_sum (sum : int,
                                xs : int list) =
    if hd(xs) >= sum then
        0
    else
        1 + number_before_reaching_sum(sum - hd(xs),
                                       tl(xs));

number_before_reaching_sum(10,[1,2,3,4,5]);
number_before_reaching_sum(8,[1,2,3,4]);
number_before_reaching_sum(5,[2,1,1,4]);