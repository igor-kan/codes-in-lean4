/-! # math_fib_tri_08
Fibonacci, Lucas, and triangular number identities module #8.
-/
def tri_8 : Nat → Nat
  | 0 => 0
  | n + 1 => tri_8 n + (n + 1)

theorem gauss_sum_8 (n : Nat) : 2 * tri_8 n = n * (n + 1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [tri_8, Nat.mul_add, ih]
    simp [Nat.mul_add, Nat.add_mul]
    omega

theorem tri_8_mono_step (n : Nat) : tri_8 n ≤ tri_8 (n + 1) := by
  simp [tri_8]
