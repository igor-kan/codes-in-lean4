/-! # math_fib_tri_01
Fibonacci, Lucas, and triangular number identities module #1.
-/
def lucas_1 : Nat → Nat
  | 0 => 2
  | 1 => 1
  | n + 2 => lucas_1 (n + 1) + lucas_1 n

theorem lucas_1_zero : lucas_1 0 = 2 := rfl
theorem lucas_1_one : lucas_1 1 = 1 := rfl
theorem lucas_1_pos (n : Nat) : lucas_1 n > 0 := by
  induction n with
  | zero => decide
  | succ n ih =>
    cases n with
    | zero => decide
    | succ m =>
      simp [lucas_1]
      omega
