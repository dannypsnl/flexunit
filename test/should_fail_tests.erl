-module(should_fail_tests).
-include_lib("eunit/include/eunit.hrl").

add_united_with_plain_number_fails_test() ->
    ?assertError(function_clause, flexunit:add({[m], 1}, 2)).
