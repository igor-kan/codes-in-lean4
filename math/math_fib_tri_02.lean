/-! # math_fib_tri_02
Fibonacci, Lucas, and triangular number identities module #2.
-/
def tri_2 : Nat → Nat
  | 0 => 0
  | n + 1 => tri_2 n + (n + 1)

theorem gauss_sum_2 (n : Nat) : 2 * tri_2 n = n * (n + 1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [tri_2, Nat.mul_add, ih]
    simp [Nat.mul_add, Nat.add_mul]
    omega

theorem tri_2_mono_step (n : Nat) : tri_2 n ≤ tri_2 (n + 1) := by
  simp [tri_2]
