/-! # math_fib_tri_03
Fibonacci, Lucas, and triangular number identities module #3.
-/
def fib_3 : Nat → Nat
  | 0 => 0
  | 1 => 1
  | n + 2 => fib_3 (n + 1) + fib_3 n

theorem fib_3_zero : fib_3 0 = 0 := rfl
theorem fib_3_one : fib_3 1 = 1 := rfl
theorem fib_3_succ_succ (n : Nat) : fib_3 (n + 2) = fib_3 (n + 1) + fib_3 n := rfl

theorem fib_3_mono_step (n : Nat) : fib_3 (n + 1) ≤ fib_3 (n + 2) := by
  simp [fib_3]
