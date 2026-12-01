namespace FlAtN.Decidability
structure FlattenPlan where
  outer : Nat
  inner : Nat
def flatten : List (List Nat) -> List Nat
  | [] => []
  | xs :: xss => xs ++ flatten xss
def benchInput : List (List Nat) := [[1, 2], [3, 4], [5, 6]]
theorem bench_length : (flatten benchInput).length = 6 := rfl
theorem bench_layout : flatten benchInput = [1, 2, 3, 4, 5, 6] := rfl
end FlAtN.Decidability
