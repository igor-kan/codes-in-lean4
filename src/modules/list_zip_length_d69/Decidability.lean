namespace ZipLenD69.Decidability
def benchLeft : List Nat := [1, 2, 3, 4]
def benchRight : List Nat := [5, 6]
theorem bench_len : (benchLeft.zip benchRight).length = 2 := by decide
theorem bench_head : benchLeft.zip benchRight = [(1, 5), (2, 6)] := rfl
end ZipLenD69.Decidability
