/-! # math_fib_tri_14
Fibonacci, Lucas, and triangular number identities module #14.
-/
def tri_14 : Nat → Nat
  | 0 => 0
  | n + 1 => tri_14 n + (n + 1)

theorem gauss_sum_14 (n : Nat) : 2 * tri_14 n = n * (n + 1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [tri_14, Nat.mul_add, ih]
    simp [Nat.mul_add, Nat.add_mul]
    omega

theorem tri_14_mono_step (n : Nat) : tri_14 n ≤ tri_14 (n + 1) := by
  simp [tri_14]
