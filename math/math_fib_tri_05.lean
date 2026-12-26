/-! # math_fib_tri_05
Fibonacci, Lucas, and triangular number identities module #5.
-/
def tri_5 : Nat → Nat
  | 0 => 0
  | n + 1 => tri_5 n + (n + 1)

theorem gauss_sum_5 (n : Nat) : 2 * tri_5 n = n * (n + 1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [tri_5, Nat.mul_add, ih]
    simp [Nat.mul_add, Nat.add_mul]
    omega

theorem tri_5_mono_step (n : Nat) : tri_5 n ≤ tri_5 (n + 1) := by
  simp [tri_5]
