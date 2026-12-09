namespace TakeLenD68.Core
structure TakePlan where
  n : Nat
  taken : Nat
def takeN : Nat -> List Nat -> List Nat
  | 0, _ => []
  | _, [] => []
  | n + 1, x :: xs => x :: takeN n xs
theorem takeN_length (n : Nat) (xs : List Nat) : (takeN n xs).length = min n xs.length := by
  induction n generalizing xs with
  | zero => simp [takeN]
  | succ n ih =>
      cases xs with
      | nil => simp [takeN]
      | cons x xs => simp [takeN, ih]; omega
theorem takeN_zero (xs : List Nat) : takeN 0 xs = [] := by simp [takeN]
end TakeLenD68.Core
