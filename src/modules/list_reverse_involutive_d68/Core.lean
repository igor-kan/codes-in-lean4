namespace RevInvD68.Core
structure RevPlan where
  len : Nat
  first : Nat
theorem rev_involutive (xs : List Nat) : xs.reverse.reverse = xs := List.reverse_reverse xs
theorem rev_nil_law : ([] : List Nat).reverse = [] := rfl
theorem rev_single_law (x : Nat) : (x :: []).reverse = [x] := rfl
end RevInvD68.Core
