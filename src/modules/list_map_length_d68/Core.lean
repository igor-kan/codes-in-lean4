namespace MapLenD68.Core
structure MapPlan where
  len : Nat
  mapped : Nat
theorem map_length (xs : List Nat) (f : Nat -> Nat) : (xs.map f).length = xs.length := by
  simp
theorem map_map_law (xs : List Nat) (f g : Nat -> Nat) :
    (xs.map f).map g = xs.map (fun x => g (f x)) := by
  simp
theorem map_nil_law (f : Nat -> Nat) : ([] : List Nat).map f = [] := rfl
end MapLenD68.Core
