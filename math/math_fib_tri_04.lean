/-! # math_fib_tri_04
Fibonacci, Lucas, and triangular number identities module #4.
-/
def lucas_4 : Nat → Nat
  | 0 => 2
  | 1 => 1
  | n + 2 => lucas_4 (n + 1) + lucas_4 n

theorem lucas_4_zero : lucas_4 0 = 2 := rfl
theorem lucas_4_one : lucas_4 1 = 1 := rfl
theorem lucas_4_pos (n : Nat) : lucas_4 n > 0 := by
  induction n with
  | zero => decide
  | succ n ih =>
    cases n with
    | zero => decide
    | succ m =>
      simp [lucas_4]
      omega
