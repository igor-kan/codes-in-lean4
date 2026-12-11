namespace ZipLenD69.UnitTests
theorem zip_ground : ([1, 2, 3] : List Nat).zip [10, 20] = [(1, 10), (2, 20)] := rfl
theorem zip_len_ground : (([1, 2, 3] : List Nat).zip [10, 20]).length = 2 := by decide
theorem zip_empty_ground : ([1, 2] : List Nat).zip ([] : List Nat) = [] := rfl
end ZipLenD69.UnitTests
