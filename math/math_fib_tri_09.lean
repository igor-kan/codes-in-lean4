/-! # math_fib_tri_09
Fibonacci, Lucas, and triangular number identities module #9.
-/
def fib_9 : Nat → Nat
  | 0 => 0
  | 1 => 1
  | n + 2 => fib_9 (n + 1) + fib_9 n

theorem fib_9_zero : fib_9 0 = 0 := rfl
theorem fib_9_one : fib_9 1 = 1 := rfl
theorem fib_9_succ_succ (n : Nat) : fib_9 (n + 2) = fib_9 (n + 1) + fib_9 n := rfl

theorem fib_9_mono_step (n : Nat) : fib_9 (n + 1) ≤ fib_9 (n + 2) := by
  simp [fib_9]
