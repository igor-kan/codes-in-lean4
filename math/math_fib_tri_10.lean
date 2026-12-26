/-! # math_fib_tri_10
Fibonacci, Lucas, and triangular number identities module #10.
-/
def lucas_10 : Nat → Nat
  | 0 => 2
  | 1 => 1
  | n + 2 => lucas_10 (n + 1) + lucas_10 n

theorem lucas_10_zero : lucas_10 0 = 2 := rfl
theorem lucas_10_one : lucas_10 1 = 1 := rfl
theorem lucas_10_pos (n : Nat) : lucas_10 n > 0 := by
  induction n with
  | zero => decide
  | succ n ih =>
    cases n with
    | zero => decide
    | succ m =>
      simp [lucas_10]
      omega
