-module(flexunit).

-export([add/2, mul/2]).

-type united_number() :: {list(atom()), number()} | number() | atom().

-spec add(united_number(), united_number()) -> united_number().
add({Units, A}, {Units, B}) ->
    {Units, A + B};
add(A, B) when is_number(A), is_number(B) ->
    A + B.

-spec mul(united_number(), united_number()) -> united_number().
mul({Units, A}, B) when is_atom(B) ->
    {[B | Units], A};
mul(A, {Units, B}) when is_atom(A) ->
    {[A | Units], B};
mul({Units, A}, {Units2, B}) when is_list(Units), is_list(Units2), is_number(A), is_number(B) ->
    {Units ++ Units2, A * B};
mul({Units, A}, B) when is_number(B) ->
    {Units, A * B};
mul(A, {Units, B}) when is_number(A) ->
    {Units, A * B};
mul(A, B) when is_atom(B), is_number(A) ->
    {[B], A};
mul(A, B) when is_atom(A), is_number(B) ->
    {[A], B};
mul(A, B) when is_number(A), is_number(B) ->
    A * B.
