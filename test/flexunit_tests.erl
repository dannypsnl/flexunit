-module(flexunit_tests).
-include_lib("eunit/include/eunit.hrl").

add_numbers_test() ->
    ?assertEqual(5, flexunit:add(2, 3)).

add_same_units_test() ->
    ?assertEqual({[m], 5}, flexunit:add({[m], 2}, {[m], 3})).

mul_numbers_test() ->
    ?assertEqual(6, flexunit:mul(2, 3)).

mul_number_by_atom_test() ->
    ?assertEqual({[m], 5}, flexunit:mul(5, m)).

mul_two_united_numbers_test() ->
    ?assertEqual({[m, m], 15}, flexunit:mul({[m], 5}, {[m], 3})).
