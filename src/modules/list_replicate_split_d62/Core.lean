namespace RepSplit.Core
structure RepSpec where
  count : Nat
  value : Nat
def repN (n : Nat) (x : Nat) : List Nat :=
  match n with
  | 0 => []
  | k + 1 => x :: repN k x
theorem repN_length (n x : Nat) : (repN n x).length = n := by
  induction n with
  | zero => rfl
  | succ k ih => simp [repN, ih]
theorem repN_add (m n x : Nat) : repN (m + n) x = repN m x ++ repN n x := by
  induction m with
  | zero => simp [repN]
  | succ k ih => simp [repN, ih, Nat.succ_add]
theorem repN_zero (x : Nat) : repN 0 x = [] := rfl
example : repN 3 7 = [7, 7, 7] := rfl
example : (repN 4 2).length = 4 := rfl
end RepSplit.Core
