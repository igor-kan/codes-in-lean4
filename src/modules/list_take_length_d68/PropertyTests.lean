namespace TakeLenD68.PropTests
def takeN : Nat -> List Nat -> List Nat
  | 0, _ => []
  | _, [] => []
  | n + 1, x :: xs => x :: takeN n xs
theorem length_law (n : Nat) (xs : List Nat) : (takeN n xs).length = min n xs.length := by
  induction n generalizing xs with
  | zero => simp [takeN]
  | succ n ih =>
      cases xs with
      | nil => simp [takeN]
      | cons x xs => simp [takeN, ih]; omega
theorem length_bound (n : Nat) (xs : List Nat) : (takeN n xs).length <= xs.length := by
  rw [length_law]
  omega
end TakeLenD68.PropTests
