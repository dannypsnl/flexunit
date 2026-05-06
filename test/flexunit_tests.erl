-module(flexunit_tests).
-include_lib("eunit/include/eunit.hrl").

add_numbers_test() ->
    ?assertEqual({[], 5}, flexunit:add(2, 3)).

add_same_units_test() ->
    ?assertEqual({[m], 5}, flexunit:add({[m], 2}, {[m], 3})).

mul_numbers_test() ->
    ?assertEqual({[], 6}, flexunit:mul(2, 3)).

mul_number_by_atom_test() ->
    ?assertEqual({[m], 5}, flexunit:mul(5, m)).

mul_two_united_numbers_test() ->
    ?assertEqual({[m, m], 15}, flexunit:mul({[m], 5}, {[m], 3})).

mul_two_unit_test() ->
    ?assertEqual({[m, m], 1}, flexunit:mul(m, m)).

mul_a_higher_order_unit_test() ->
    ?assertEqual({[m, m], 2}, flexunit:mul(2, [m, m])).
mul_a_higher_order_unit2_test() ->
    ?assertEqual({[m, m], 3}, flexunit:mul([m, m], 3)).

mul_a_higher_order_unit3_test() ->
    ?assertEqual({[m, m, m], 3}, flexunit:mul([m, m], {m, 3})).

stack_then_eval_test() ->
    T = lists:foldl(
        fun(X, Acc) -> flexunit:add_(Acc, flexunit:lit({[m], X})) end,
        flexunit:lit({[m], 0}),
        [1, 2, 3, 4]
    ),
    ?assertEqual({[m], 10}, flexunit:eval(T)).
