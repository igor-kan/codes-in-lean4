/-! # math_fib_tri_13
Fibonacci, Lucas, and triangular number identities module #13.
-/
def lucas_13 : Nat → Nat
  | 0 => 2
  | 1 => 1
  | n + 2 => lucas_13 (n + 1) + lucas_13 n

theorem lucas_13_zero : lucas_13 0 = 2 := rfl
theorem lucas_13_one : lucas_13 1 = 1 := rfl
theorem lucas_13_pos (n : Nat) : lucas_13 n > 0 := by
  induction n with
  | zero => decide
  | succ n ih =>
    cases n with
    | zero => decide
    | succ m =>
      simp [lucas_13]
      omega
