/-! # math_fib_tri_12
Fibonacci, Lucas, and triangular number identities module #12.
-/
def fib_12 : Nat → Nat
  | 0 => 0
  | 1 => 1
  | n + 2 => fib_12 (n + 1) + fib_12 n

theorem fib_12_zero : fib_12 0 = 0 := rfl
theorem fib_12_one : fib_12 1 = 1 := rfl
theorem fib_12_succ_succ (n : Nat) : fib_12 (n + 2) = fib_12 (n + 1) + fib_12 n := rfl

theorem fib_12_mono_step (n : Nat) : fib_12 (n + 1) ≤ fib_12 (n + 2) := by
  simp [fib_12]
