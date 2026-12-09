namespace MapLenD68.PropTests
theorem length_law (xs : List Nat) (f : Nat -> Nat) : (xs.map f).length = xs.length := by
  simp
theorem compose_law (xs : List Nat) (f g : Nat -> Nat) :
    (xs.map f).map g = xs.map (fun x => g (f x)) := by
  simp
theorem nil_law (f : Nat -> Nat) : ([] : List Nat).map f = [] := rfl
end MapLenD68.PropTests
