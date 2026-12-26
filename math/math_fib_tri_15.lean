/-! # math_fib_tri_15
Fibonacci, Lucas, and triangular number identities module #15.
-/
def fib_15 : Nat → Nat
  | 0 => 0
  | 1 => 1
  | n + 2 => fib_15 (n + 1) + fib_15 n

theorem fib_15_zero : fib_15 0 = 0 := rfl
theorem fib_15_one : fib_15 1 = 1 := rfl
theorem fib_15_succ_succ (n : Nat) : fib_15 (n + 2) = fib_15 (n + 1) + fib_15 n := rfl

theorem fib_15_mono_step (n : Nat) : fib_15 (n + 1) ≤ fib_15 (n + 2) := by
  simp [fib_15]
