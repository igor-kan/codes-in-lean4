namespace EnumIdx.PropTests
structure EnumPlan where
  start : Nat
  count : Nat
def enumerateFrom (start : Nat) : List Nat -> List (Nat × Nat)
  | [] => []
  | x :: xs => (start, x) :: enumerateFrom (start + 1) xs
theorem length_law (start : Nat) (xs : List Nat) :
    (enumerateFrom start xs).length = xs.length := by
  induction xs generalizing start with
  | nil => rfl
  | cons x rest ih => simp [enumerateFrom, ih]
theorem empty_law : enumerateFrom 0 [] = [] := rfl
theorem head_law (start x : Nat) (xs : List Nat) :
    (enumerateFrom start (x :: xs)).map Prod.fst =
      start :: (enumerateFrom (start + 1) xs).map Prod.fst := rfl
end EnumIdx.PropTests
