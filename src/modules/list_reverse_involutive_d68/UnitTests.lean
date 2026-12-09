namespace RevInvD68.UnitTests
theorem rev_ground : ([1, 2, 3] : List Nat).reverse = [3, 2, 1] := rfl
theorem rev_inv_ground : ([1, 2, 3] : List Nat).reverse.reverse = [1, 2, 3] := by
  rw [List.reverse_reverse]
theorem rev_empty : ([] : List Nat).reverse = [] := rfl
end RevInvD68.UnitTests
