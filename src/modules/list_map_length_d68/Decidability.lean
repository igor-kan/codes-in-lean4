namespace MapLenD68.Decidability
def inc (x : Nat) : Nat := x + 1
def benchInput : List Nat := [0, 1, 2, 3]
theorem bench_len : (benchInput.map inc).length = 4 := rfl
theorem bench_values : benchInput.map inc = [1, 2, 3, 4] := rfl
end MapLenD68.Decidability
