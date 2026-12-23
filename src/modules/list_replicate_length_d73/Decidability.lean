namespace RepListD73.Decidability
def buildList (v : Nat) : Nat -> List Nat
  | 0 => []
  | n + 1 => v :: buildList v n
theorem bench_len : (buildList 3 4).length = 4 := by decide
theorem bench_values : buildList 2 4 = [2, 2, 2, 2] := rfl
end RepListD73.Decidability
