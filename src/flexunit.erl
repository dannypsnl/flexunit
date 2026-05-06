-module(flexunit).

-export([add/2, mul/2]).

-type unit() :: list(atom()).
-type united_number() :: {unit(), number()} | number() | unit() | atom().

-spec add(united_number(), united_number()) -> united_number().
add({Units, A}, {Units, B}) ->
    {Units, A + B};
add(A, B) when is_number(A), is_number(B) ->
    A + B.

mul_unit(A, B) when is_atom(A), is_atom(B) ->
    lists:sort([A, B]);
mul_unit(A, B) when is_atom(A), is_list(B) ->
    lists:sort([A | B]);
mul_unit(A, B) when is_list(A), is_atom(B) ->
    lists:sort([B | A]);
mul_unit(A, B) when is_list(A), is_list(B) ->
    lists:sort(A ++ B).

-spec mul(united_number(), united_number()) -> united_number().
mul({Units, A}, B) when is_atom(B) ->
    {mul_unit(B, Units), A};
mul(A, {Units, B}) when is_atom(A) ->
    {mul_unit(A, Units), B};
mul({Units, A}, {Units2, B}) when is_list(Units), is_list(Units2), is_number(A), is_number(B) ->
    {mul_unit(Units, Units2), A * B};
mul({Units, A}, B) when is_number(B) ->
    {Units, A * B};
mul(A, {Units, B}) when is_number(A) ->
    {Units, A * B};
mul(A, B) when is_atom(A), is_atom(B) ->
    mul_unit(A, B);
mul(A, B) when is_atom(B), is_number(A) ->
    {[B], A};
mul(A, B) when is_atom(A), is_number(B) ->
    {[A], B};
mul(A, B) when is_list(B), is_number(A) ->
    {B, A};
mul(A, B) when is_list(A), is_number(B) ->
    {A, B};
mul(A, B) when is_number(A), is_number(B) ->
    A * B.
