namespace RevInvD68.Decidability
def benchInput : List Nat := [5, 6, 7, 8]
theorem bench_rev : benchInput.reverse = [8, 7, 6, 5] := rfl
theorem bench_inv : benchInput.reverse.reverse = benchInput := List.reverse_reverse benchInput
end RevInvD68.Decidability
