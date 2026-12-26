/-! # math_fib_tri_07
Fibonacci, Lucas, and triangular number identities module #7.
-/
def lucas_7 : Nat → Nat
  | 0 => 2
  | 1 => 1
  | n + 2 => lucas_7 (n + 1) + lucas_7 n

theorem lucas_7_zero : lucas_7 0 = 2 := rfl
theorem lucas_7_one : lucas_7 1 = 1 := rfl
theorem lucas_7_pos (n : Nat) : lucas_7 n > 0 := by
  induction n with
  | zero => decide
  | succ n ih =>
    cases n with
    | zero => decide
    | succ m =>
      simp [lucas_7]
      omega
