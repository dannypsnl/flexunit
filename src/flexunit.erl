-module(flexunit).

-export([add/2, mul/2, add_/2, mul_/2, eval/1, lit/1]).

-type unit() :: [atom()].
-type normal_form() :: {unit(), number()}.
-type term_() ::
    {lit, unit(), number()}
    | {add, unit(), term_(), term_()}
    | {mul, unit(), term_(), term_()}.
-type input() ::
    term_()
    | number()
    | atom()
    | [atom()]
    | {atom() | [atom()], number()}.

-export_type([unit/0, normal_form/0, term_/0, input/0]).

-spec lit(input()) -> term_().
lit({lit, _, _} = T) -> T;
lit({add, _, _, _} = T) -> T;
lit({mul, _, _, _} = T) -> T;
lit({U, V}) when is_atom(U), is_number(V) -> {lit, [U], V};
lit({Us, V}) when is_list(Us), is_number(V) -> {lit, sort_unit(Us), V};
lit(N) when is_number(N) -> {lit, [], N};
lit(A) when is_atom(A) -> {lit, [A], 1};
lit(L) when is_list(L) -> {lit, sort_unit(L), 1}.

-spec units(term_()) -> unit().
units({lit, U, _}) -> U;
units({add, U, _, _}) -> U;
units({mul, U, _, _}) -> U.

-spec add_(term_(), term_()) -> term_().
add_(A, B) ->
    UA = units(A),
    UB = units(B),
    case UA =:= UB of
        true -> {add, UA, A, B};
        false -> error({unit_mismatch, UA, UB})
    end.

-spec mul_(term_(), term_()) -> term_().
mul_(A, B) ->
    U = sort_unit(units(A) ++ units(B)),
    {mul, U, A, B}.

-spec add(input(), input()) -> normal_form().
add(A, B) -> eval(add_(lit(A), lit(B))).

-spec mul(input(), input()) -> normal_form().
mul(A, B) -> eval(mul_(lit(A), lit(B))).

-spec eval(term_()) -> normal_form().
eval({lit, U, V}) ->
    {U, V};
eval({add, U, A, B}) ->
    {_, X} = eval(A),
    {_, Y} = eval(B),
    {U, X + Y};
eval({mul, U, A, B}) ->
    {_, X} = eval(A),
    {_, Y} = eval(B),
    {U, X * Y}.

%%%%%%%%%%%%%%%%%%%%%%%%%
% Internal functions    %
%%%%%%%%%%%%%%%%%%%%%%%%%
-spec sort_unit(unit()) -> unit().
sort_unit(U) -> lists:sort(U).
