/-! # math_fib_tri_06
Fibonacci, Lucas, and triangular number identities module #6.
-/
def fib_6 : Nat → Nat
  | 0 => 0
  | 1 => 1
  | n + 2 => fib_6 (n + 1) + fib_6 n

theorem fib_6_zero : fib_6 0 = 0 := rfl
theorem fib_6_one : fib_6 1 = 1 := rfl
theorem fib_6_succ_succ (n : Nat) : fib_6 (n + 2) = fib_6 (n + 1) + fib_6 n := rfl

theorem fib_6_mono_step (n : Nat) : fib_6 (n + 1) ≤ fib_6 (n + 2) := by
  simp [fib_6]
